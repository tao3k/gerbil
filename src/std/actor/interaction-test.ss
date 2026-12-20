;;; -*- Gerbil -*-
;;; © vyzo
;;; tests for std/actor/interaction

(import :std/test
        :std/error
        :std/interface
        :std/string/uuid
        :std/time/time
        ./api)
(export interaction-test)

(def proto:/test "/test/v0")

(defstruct RecordingActorHost
  ((local                                                            : LocalActor) (handle                                      : Handle) (registered                : :list) (sent : :list))
  final: #t)

(implement ActorHost RecordingActorHost
  (name (lambda (self) "test"))
  (register! (lambda (self . names)
               (for-each (lambda ((name : :string)) (void)) names)
               (when (member "rejected" names)
                 (raise #f))
               (set! self.registered (append (reverse names) self.registered))
               (Handle "test" (actor-local-name))))
  (lookup
   (lambda (self name)
     (cond ((equal? name "local") self.local)
           ((equal? name (Handle-actor self.handle)) self.handle)
           (else #f))))
  (actors (lambda (self) [self.local self.handle]))
  (send! (lambda (self e) (set! self.sent (cons e self.sent)))))

;; Worker failures are data, never asynchronous test assertions.
(defrule (observed body ...)
  (with-catch (lambda (e) ['error e]) (lambda () body ...)))

(def interaction-test
  (test-suite "test :std/actor/interaction"

    (test-case "host registration, peer lookup/listing and unified send boundary"
      (def peer (LocalActor (current-thread)))
      (def handle (Handle "test" "present"))
      (def raw (RecordingActorHost peer handle [] []))
      (def host (ActorHost raw))
      (check (ActorHost-lookup host "missing") => #f)
      (check (ActorHost-lookup host "present") => handle)
      (check (ActorHost-lookup host "local") => peer)
      (check (ActorHost-actors host) => [peer handle])
      (def group (ActorGroup "group"))
      (def envelopes
        (map (lambda (dest)
               (Envelope source: peer dest: dest message: "send" protocol: proto:/test))
             [peer handle group]))
      (def worker
        (spawn/name 'host-client
          (lambda ()
            (observed
             (parameterize ((current-actor-host raw))
               (def name (actor-local-name))
               (def identity (actor-local-peer))
               (def nullable (actor-local-host?))
               (def canonical (register-actor!))
               (def alias (register-actor! "alias"))
               (def batch (register-actor! "second" "third"))
               (for-each send-message! envelopes)
               [(ActorHost? nullable) (ActorHost-name nullable)
                (equal? canonical (Handle "test" name))
                (equal? alias canonical) (equal? batch canonical)
                (equal? name (actor-local-name))
                (eq? identity (actor-local-peer))
                (ActorHost? (actor-local-host))
                (ActorHost? (actor-local-host?))])))))
      (check (thread-join! worker 3 'join-timeout)
             => [#t "test" #t #t #t #t #t #t #t])
      (check (RecordingActorHost-registered raw) => ["third" "second" "alias"])
      (check (RecordingActorHost-sent raw) => (reverse (cdr envelopes)))
      (check (eq? (<- protocol: proto:/test timeout: 1 (_ @envelope))
                  (car envelopes))
             => #t))

    (test-case "registration follows optional host discovery and preserves host failures"
      (def peer (LocalActor (current-thread)))
      (def first (RecordingActorHost peer (Handle "test" "first") [] []))
      (def second (RecordingActorHost peer (Handle "test" "second") [] []))
      (def worker
        (spawn-thread
         (lambda ()
           (observed
            (parameterize ((current-actor-host first))
              (register-actor! "first-alias")
              (parameterize ((current-actor-host second))
                (register-actor! "uncached-alias"))
              (def cached (actor-local-host))
              (parameterize ((current-actor-host second))
                (register-actor! "cached-alias")
                [(eq? cached (actor-local-host?))
                 (parameterize ((current-actor-host #f)) (eq? cached (actor-local-host?)))
                 (observed (register-actor! "uncommitted" "rejected"))]))))))
      (check (thread-join! worker 3 'join-timeout) => [#t #t ['error #f]])
      (check (RecordingActorHost-registered first) => ["cached-alias" "first-alias"])
      (check (RecordingActorHost-registered second) => ["uncached-alias"]))

    (test-case "no-host ordinary and actor threads have independent UUID state"
      (def (snapshot)
        (observed
         (parameterize ((current-actor-host #f))
           (def name (actor-local-name))
           [name (actor-local-name) (register-actor!) (register-actor! "alias" "other") (actor-local-host?)
                 (actor-next-seqno!) (actor-next-interaction-protocol!)
                 (actor-next-interaction-protocol!)])))
      (def workers [(spawn-thread snapshot 'same-name)
                    (spawn/name 'same-name snapshot) (spawn/name 'same-name snapshot)])
      (def results (map (lambda (worker) (thread-join! worker 3 'join-timeout)) workers))
      (for-each
        (lambda (result)
          (with ((cons name rest) result)
            (check (string? name) => #t)
            (check (uuid->string (string->uuid name)) => name)
            (check rest => [name #f #f #f 0
                                 (string-append "/interaction/" name "/1")
                                 (string-append "/interaction/" name "/2")])))
        results)
      (check (equal? (caar results) (caadr results)) => #f)
      (check (equal? (caar results) (caaddr results)) => #f)
      (check (equal? (caadr results) (caaddr results)) => #f))

    (test-case "test -> and <- send/receive"
      (let (thread
            (spawn/name 'test-actor
              (lambda ()
                (observed
                 (parameterize ((current-actor-host #f))
                   (<- protocol: proto:/test timeout: 2
                       ((equal? "ping")
                        (--> "pong")
                        [@protocol (Continue-protocol @continue)])))))))
        (def dest (LocalActor thread))
        (def reply (parameterize ((current-actor-host #f))
                     (->>> dest "ping" proto:/test timeout: 1)))
        (check (Envelope-message reply) => "pong")
        (check (equal? (Envelope-protocol reply) proto:/test) => #f)
        (check (thread-join! thread 3 'join-timeout)
               => [proto:/test (Envelope-protocol reply)])
        ;; actor exits after first message; second send should timeout
        (check-exception
         (->> dest "ping" proto:/test timeout: 1)
         Timeout?)
        ;; Fractional timeouts should not be rounded to Unix-second boundaries.
        (let (started (##current-time-point))
          (for-each
            (lambda (_)
              (check-exception (->> dest "ping" proto:/test timeout: 0.2) Timeout?))
            [1 2 3])
          (let (elapsed (- (##current-time-point) started))
            (check (>= elapsed 0.5) => #t)
            (check (< elapsed 1.5) => #t)))))

    (test-case "test direct numeric receive timeouts"
      (check-exception
       (<- protocol: proto:/test timeout: 0.01
           (_ (void)))
       Timeout?)
      (check-exception
       (<< timeout: 0.01
           (_ (void)))
       Timeout?))

    (test-case "test envelope continuation without expiration"
      (def peer (LocalActor (current-thread)))
      (def envelope
        (Envelope source: peer dest: peer message: "message" protocol: proto:/test
                  continue: (Continue protocol: "/interaction/no-expiry/0")))
      (check (envelope-expired? envelope) => #f))

    (test-case "test expired replies are removed"
      (def receiver (current-thread))
      (def peer (LocalActor receiver))
      (def protocol "/interaction/expired/42")
      (check-exception
       (<- protocol: protocol
           timeout: (seconds->time 0)
           (_ (void)))
       Timeout?)
      ;; Simulate a reply arriving after its receive timed out.
      (thread-send
       receiver
       (Envelope source: peer dest: peer message: "late reply"
                 protocol: protocol expire: 0))
      (thread-send
       receiver
       (Envelope source: peer dest: peer message: "current reply" protocol: protocol))
      (check
       (<- protocol: protocol
           ((equal? "current reply") @message)
           (else 'empty))
       => "current reply")
      (check (mailbox-next) => mailbox-empty))

    (test-case "auth-only replies and nested continuations forward grants, not proofs"
      (def peer (LocalActor (current-thread)))
      (def handle (Handle "test" "present"))
      (def raw (RecordingActorHost peer handle [] []))
      (def grant ["opaque reply grant"])
      (def next-grant ["opaque nested grant"])
      (def next-no-hint (Continue protocol: "/interaction/nested/0" auth: next-grant))
      (def next-nested (Continue protocol: "/interaction/nested/0" auth: next-grant))
      (def expire (+ (current-time-seconds) 10))
      (def worker
        (spawn/name 'auth-client
          (lambda ()
            (observed
             (parameterize ((current-actor-host raw))
               (for-each
                 (lambda (hint continuation)
                   (send-reply!
                    "reply"
                    (Envelope source: handle dest: (actor-local-peer)
                              message: "request" protocol: proto:/test
                              continue: (Continue protocol: "/interaction/reply/0" auth: hint)
                              expire: (and continuation expire)
                              auth: (Auth auth: ["request grant"]
                                          nonce: #u8(1)))
                    continue: continuation))
                  [#f grant grant] [next-no-hint #f next-nested])
               (send-reply! "forward" (car (RecordingActorHost-sent raw)))
               (<- protocol: "/interaction/nested/0" timeout: 2 (_ @envelope)))))))
      (def forwarded (thread-join! worker 3 'join-timeout))
      (with ([nested auth-only no-hint] (RecordingActorHost-sent raw))
        (for-each
          (lambda ((e : Envelope))
            (check e.dest => handle)
            (check e.protocol => "/interaction/reply/0")
            (check (eq? (Auth-auth e.auth) grant) => #t)
            (check (Auth-nonce e.auth) => #f))
          [auth-only nested])
        (check (Envelope-continue auth-only) => #f)
        (check (Envelope-expire auth-only) => #f)
        (check (Envelope-expire nested) => expire)
        (check (eq? (Envelope-continue nested) next-nested) => #t)
        (check (Envelope-auth no-hint) => #f)
        (check (Envelope-protocol no-hint) => "/interaction/reply/0")
        (check (Envelope-expire no-hint) => expire)
        (check (eq? (Envelope-continue no-hint) next-no-hint) => #t)
        (check (eq? (Envelope-continue nested) (Envelope-continue no-hint)) => #f)
        (for-each
         (lambda (continuation)
           (check (Continue-protocol continuation) => "/interaction/nested/0")
           (check (eq? (Continue-auth continuation) next-grant) => #t))
         [(Envelope-continue nested) (Envelope-continue no-hint)]))
      (check (Envelope-expire forwarded) => expire)
      (check (Envelope-continue forwarded) => #f)
      (check (eq? (Auth-auth (Envelope-auth forwarded)) next-grant) => #t)
      (check (Auth-nonce (Envelope-auth forwarded)) => #f))

    (test-case "nested A -> B -> C restores reaction context and preserves wrong protocol"
      (def c
        (spawn/name 'C
          (lambda ()
            (observed
             (<- protocol: "/child" timeout: 2
                 (_ (-> @source "child" "/child")
                    (--> "child") 'child-finished))))))
      (def b
        (spawn/name 'B
          (lambda ()
            (observed
             (<- protocol: proto:/test timeout: 2
                 (_ (def outer @envelope)
                    (def inner
                      (---> (LocalActor c) "request" "/child"
                            ((equal? "child") [@protocol @continue])))
                    (def restored
                      [(eq? @envelope outer) (eq? @source (Envelope-source outer))
                       @message @protocol (eq? @continue (Envelope-continue outer))])
                    (def pending
                      (<- protocol: "/child" timeout: 1 (_ @message)))
                    (--> [inner restored pending])
                    'parent-finished))))))
      (def a
        (spawn/name 'A
          (lambda ()
            (observed
             (---> (LocalActor b) "outer" proto:/test
                   (_ [@protocol @message]))))))
      (def result (thread-join! a 7 'join-timeout))
      (check (thread-join! b 7 'join-timeout) => 'parent-finished)
      (check (thread-join! c 3 'join-timeout) => 'child-finished)
      (with ([reply-proto [[child-proto continuation] restored pending]] result)
        (check (equal? reply-proto proto:/test) => #f)
        (check (equal? child-proto "/child") => #f)
        (check (equal? child-proto reply-proto) => #f)
        (check continuation => #f)
        (check restored => [#t #t "outer" proto:/test #t])
        (check pending => "child")))

    (test-case "nested protocol expressions use the caller context exactly once"
      (def worker
        (spawn/name 'protocol-context
          (lambda ()
            (observed
             (def peer (actor-local-peer))
             (def evaluations 0)
             (-> peer 'outer "/outer")
             (<- protocol: "/outer" timeout: 1
                 (_ (-> peer 'wrong "/other")
                    (-> peer 'right "/outer")
                    (def result
                      (<- protocol: (begin (set! evaluations (1+ evaluations)) @protocol)
                          timeout: 1
                          (_ @message)))
                    [result evaluations (Envelope-message (mailbox-next)) @protocol]))))))
      (check (thread-join! worker 3 'join-timeout) => ['right 1 'wrong "/outer"]))

    (test-case "protocol wildcards preserve exact matches and directive scope"
      (def worker
        (spawn!
         (observed
          (def peer (actor-local-peer))
          (def evaluations 0)
          (def (receive-next)
            (<- protocol: (begin (set! evaluations (1+ evaluations)) "/exact")
                timeout: 1
                (_ ['exact @protocol @message])
                protocol: "_"
                (_ ['literal @protocol @message])
                protocol: _
                ((equal? 'wild) ['wildcard @protocol @message])
                protocol: "/later"
                (_ ['later @protocol @message])))
          (-> peer 'first "/exact")
          (-> peer 'second "_")
          (-> peer 'wild "/other")
          (-> peer 'last "/later")
          (def results
            [(receive-next) (receive-next) (receive-next) (receive-next)])
          (def bound-protocol
            (let ((_ "/bound"))
              (-> peer 'bound "/bound")
              (<- protocol: _ timeout: 1 (_ [@protocol @message]))))
          [results evaluations bound-protocol])))
      (check (thread-join! worker 3 'join-timeout)
             => [[['exact "/exact" 'first]
                  ['literal "_" 'second]
                  ['wildcard "/other" 'wild]
                  ['later "/later" 'last]]
                 4 ["/bound" 'bound]]))

    (test-case "wildcard receive preserves else, expiration and raw messages"
      (def worker
        (spawn!
         (observed
          (def peer (actor-local-peer))
          (thread-send (current-thread) 'raw)
          (thread-send (current-thread)
                       (Envelope source: peer dest: peer message: 'expired
                                 protocol: "/expired" expire: 0))
          (def idle
            (<- protocol: _ (_ 'unexpected) (else 'idle)))
          (-> peer 'live "/live")
          (def received
            (<- protocol: _ timeout: 1 (_ [@protocol @message])))
          [idle received (<< timeout: 1 (value value))
                (<- protocol: _ (_ 'unexpected) (else 'empty))])))
      (check (thread-join! worker 3 'join-timeout)
             => ['idle ["/live" 'live] 'raw 'empty]))

    (test-case "spawned reaction replies inherit Host but have fresh actor state"
      (def caller (actor-local-peer))
      (def raw (RecordingActorHost caller (Handle "test" "present") [] []))
      (def worker
        (spawn/name 'parent-reaction
          (lambda ()
            (observed
             (parameterize ((current-actor-host raw))
               (def peer (actor-local-peer))
               (def name (actor-local-name))
               (def seqno (actor-next-seqno!))
               (<- protocol: proto:/test timeout: 2
                   (_ (def request @envelope)
                      (def child
                        (spawn!
                         (observed
                          (def child-peer (actor-local-peer))
                          (def child-name (actor-local-name))
                          (def child-seqno (actor-next-seqno!))
                          (--> (!OK 'reply))
                          [child-peer child-name child-seqno
                                      (eq? (current-actor-host) raw)
                                      (ActorHost-name (actor-local-host))
                                      (eq? @envelope request)])))
                      [peer name seqno (thread-join! child 2 'child-timeout)
                            (actor-next-seqno!)])))))))
      (def expire (+ (current-time-seconds) 5))
      (send-message!
       (Envelope source: caller dest: (LocalActor worker) message: 'request
                 protocol: proto:/test expire: expire
                 continue: (Continue protocol: "/test/child-reply" auth: 'reply-grant)
                 auth: (Auth auth: 'request-proof nonce: #u8(1))))
      (def reply
        (<- protocol: "/test/child-reply" timeout: 2 (_ @envelope)))
      (with ([peer name seqno [child-peer child-name child-seqno inherited? host same-request?]
                   next-seqno]
             (thread-join! worker 3 'join-timeout))
        (check (equal? child-peer peer) => #f)
        (check (equal? child-name name) => #f)
        (check [seqno child-seqno next-seqno] => [0 0 1])
        (check [inherited? host same-request?] => [#t "test" #t])
        (using (reply :- Envelope)
          (check reply.source => child-peer)
          (check reply.dest => caller)
          (check reply.message => (!OK 'reply))
          (check reply.expire => expire)
          (check (Auth-auth reply.auth) => 'reply-grant)
          (check (Auth-nonce reply.auth) => #f))))

    (test-case "envelope receive leaves raw mailbox messages for raw receive"
      (def worker
        (spawn-thread
         (lambda ()
           (observed
            (thread-send (current-thread) 'raw)
            (-> (actor-local-peer) 'wrapped proto:/test)
            [(<- protocol: proto:/test timeout: 1 (_ @message))
             (<< timeout: 1 (value value))]))))
      (check (thread-join! worker 3 'join-timeout) => ['wrapped 'raw]))

    (test-case "test mailbox extraction continues traversal"
      (def receiver (current-thread))
      (thread-send receiver 'first)
      (thread-send receiver 'discard)
      (thread-send receiver 'next)
      (check (thread-mailbox-next 1 'mailbox-timeout) => 'first)
      (check (thread-mailbox-next 1 'mailbox-timeout) => 'discard)
      (check (mailbox-extract-and-next) => 'next)
      (check (mailbox-next) => mailbox-empty)
      (thread-mailbox-rewind)
      (check (thread-receive 1 'receive-timeout) => 'first)
      (check (thread-receive 1 'receive-timeout) => 'next)
      (check (mailbox-next) => mailbox-empty)
      (thread-mailbox-rewind)
      (thread-send receiver 'first)
      (thread-send receiver 'discard)
      (check (thread-mailbox-next 1 'mailbox-timeout) => 'first)
      (check (thread-mailbox-next 1 'mailbox-timeout) => 'discard)
      (check (mailbox-extract-and-next) => mailbox-empty)
      (thread-send receiver 'next)
      (check (thread-mailbox-next 1 'mailbox-timeout) => 'next)
      (thread-mailbox-rewind)
      (check (thread-receive 1 'receive-timeout) => 'first)
      (check (thread-receive 1 'receive-timeout) => 'next)
      (check (mailbox-next) => mailbox-empty)
      (thread-mailbox-rewind))

    (test-case "test actor loop with exit"
      (let (thread
            (spawn/name 'test-loop-actor
              (lambda ()
                (observed
                 (let loop ()
                   (<- protocol: proto:/test timeout: 2
                       ((equal? "exit") 'exited)
                       ((equal? "ping") (--> "pong") (loop))))))))
        (def dest (LocalActor thread))
        (check (->> dest "ping" proto:/test) => "pong")
        (check (->> dest "ping" proto:/test) => "pong")
        (check (->> dest "ping" proto:/test) => "pong")
        ;; send exit and verify the thread terminates
        (-> dest "exit" proto:/test)
        (check (thread-join! thread 3 'join-timeout) => 'exited)
        (check (thread-dead? thread) => #t)))

    (test-case "test reply continuation with --->"
      (let (thread
            (spawn/name 'test-continuation-actor
              (lambda ()
                (observed
                 (<- protocol: proto:/test timeout: 2
                     ((equal? "ping")
                      (def outer @envelope)
                      (def result
                        (-->> "pong"
                              ((equal? "finish")
                               [@protocol (Envelope-expire @envelope) @continue])))
                      [(Envelope-expire outer) result]))))))
        (def dest (LocalActor thread))
        (def result
          (---> dest "ping" proto:/test
                ((equal? "pong")
                 (--> "finish")
                 [@protocol (Continue-protocol @continue) (Envelope-expire @envelope)])))
        (with ([reply-proto finish-proto expire] result)
          (check (equal? reply-proto proto:/test) => #f)
          (check (equal? finish-proto proto:/test) => #f)
          (check (equal? reply-proto finish-proto) => #f)
          (check (integer? expire) => #t)
          (check (thread-join! thread 7 'join-timeout)
                 => [expire [finish-proto expire #f]]))))

    (test-case "reply continuation inherits absent expiration"
      (def worker
        (spawn/name 'no-expiry
          (lambda ()
            (observed
             (<- protocol: proto:/test timeout: 2
                 (_ (-->> "pong"
                          ((equal? "finish")
                           [@protocol (Envelope-expire @envelope) @continue])
                          ;; A separate cleanup reaction releases the unbounded wait.
                          protocol: "/test/cleanup" (_ 'stopped))))))))
      (def dest (LocalActor worker))
      (def protocol (actor-next-interaction-protocol!))
      (unwind-protect
        (begin
          (send-message!
           (Envelope source: (actor-local-peer) dest: dest
                     message: "ping" protocol: proto:/test
                     continue: (Continue protocol: protocol)))
          (def reply (<- protocol: protocol timeout: 2 (_ @envelope)))
          (def finish-protocol (Continue-protocol (Envelope-continue reply)))
          (check (Envelope-message reply) => "pong")
          (check (Envelope-expire reply) => #f)
          (check (equal? finish-protocol protocol) => #f)
          (check (equal? finish-protocol proto:/test) => #f)
          (send-reply! "finish" reply)
          (check (thread-join! worker 3 'join-timeout) => [finish-protocol #f #f]))
        (begin
          (-> dest 'stop "/test/cleanup")
          (thread-join! worker 3 'join-timeout))))))
