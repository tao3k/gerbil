;;; -*- Gerbil -*-
;;; © vyzo
;;; tests for std/actor/proto

(import :std/test
        :std/error
        :std/interface
        ./api
        ./message)
(export proto-test)

;; Model only the host send boundary, without generating authorization tokens.
(defstruct ControlTestHost
  ((handle                                  : Handle) (sent                  : :list) (decoys : :list))
  final: #t)

(implement ActorHost ControlTestHost
  (name (lambda (self) "remote"))
  (register! (lambda (self . names) (error "unexpected registration" names)))
  (lookup (lambda (self name)
            (and (equal? name (Handle-actor self.handle)) self.handle)))
  (actors (lambda (self) [self.handle]))
  (send!
   (lambda (self (e : Envelope))
     (set! self.sent (cons e self.sent))
     (def result
       (match e.message
         ((!Ping) 'OK)
         ((!Shutdown) 'shutdown)
         (else (error "unexpected control request" e))))
     (def decoy
       (Envelope source: e.dest dest: e.source message: (!OK 'wrong-protocol)
                 protocol: proto:/actor/control expire: e.expire))
     (set! self.decoys (cons decoy self.decoys))
     (send-message! decoy)
     (send-message!
      (Envelope source: e.dest dest: e.source message: (!OK result)
                protocol: (Continue-protocol e.continue) expire: e.expire)))))

(def proto-test
  (test-suite "test :std/actor/proto"

    (test-case "optional error codes and positional patterns"
      (check (!Error-code (!Error "unspecified")) => #f)
      (check (!Error-protocol (!Error "unspecified")) => #f)
      (for-each
       (lambda (protocol)
         (check (!Error-code (!Error "authorization required" actor-error-auth-required protocol))
                => actor-error-auth-required))
       [#f "/test" "/another"])
      (check (!Error-protocol (!Error "coded" 7)) => #f)
      (check (!Error-protocol (!Error "coded" 7 "/test")) => "/test")
      (check (!Error-code (make-!Error "coded" 0)) => 0)
      (check (match (!Error "coded" 7) ((!Error message) message)) => "coded")
      (check (match (!Error "coded" 7) ((!Error message code) [message code]))
             => ["coded" 7])
      (check-exception (!Error "invalid" 'busy) ContractViolation?)
      (check-exception (!Error "invalid" 7 'protocol) ContractViolation?)
      (check (match (!Error "coded" 7 "/test") ((!Error message code) [message code]))
             => ["coded" 7])
      (check (with-result (!Error "coded" 7 "/test") list) => ["coded" 7 "/test"])
      (check (with-result (!Error "coded" 7) list) => ["coded" 7 #f])
      (check (with-result (!Error "unspecified") list) => ["unspecified" #f #f])
      (check (with-result (!OK 42) list) => 42))

    (test-case "actor exceptions preserve error codes and context"
      (defcall-actor (coded-call reply)
        reply error: "request failed" 'request)
      (for-each
       (lambda (code)
         (def exn (with-catch values (lambda () (coded-call (!Error "remote failure" code "/test")))))
         (check (ActorError? exn) => #t)
         (check (ActorError-code exn) => code)
         (check (ActorError-protocol exn) => "/test")
         (check (Error-message exn) => "request failed: remote failure")
         (check (Error-irritants exn) => ['coded-call 'request "remote failure"])
         (check (string? (Error-where exn)) => #t))
       [#f 0 7 actor-error-auth-required])
      (check (coded-call (!OK 42)) => 42)
      (defcall-actor (default-call reply) reply)
      (def default-error
        (with-catch values (lambda () (default-call (!Error "remote failure" 7)))))
      (check (Error-message default-error) => "actor error: remote failure")
      (check (ActorError-code default-error) => 7)
      (check (ActorError-protocol default-error) => #f)
      (def plain (with-catch values
                   (lambda () (raise-actor-error plain-call "failure" 'detail))))
      (check (ActorError-code plain) => #f)
      (check (ActorError-protocol plain) => #f)
      (check (Error-irritants plain) => ['plain-call 'detail])
      (check (ActorError-code (ActorError "plain")) => #f))

    (test-case "test defcall-actor, ping-actor, shutdown-actor"
      (let (thread
            (spawn/name 'test-proto-actor
              (lambda ()
                (with-catch (lambda (e) ['error e])
                            (lambda ()
                              (def requests [])
                              (let/cc return
                                (while #t
                                  ;; Observe the boundary, then use the standard reactions.
                                  (<< timeout: 2
                                      ((and envelope (Envelope protocol: protocol continue: continuation))
                                       (set! requests
                                         (cons [protocol (Continue-protocol continuation)] requests))
                                       (thread-send (current-thread) envelope)
                                       (<- protocol: proto:/actor/control timeout: 2
                                           ,(@ping)
                                           ,(@shutdown (return (reverse requests)))))))))))))
        (def dest (LocalActor thread))
        (check (ping-actor dest) => 'OK)
        (check (shutdown-actor dest) => 'shutdown)
        (def requests (thread-join! thread 3 'join-timeout))
        (for-each
          (lambda (request)
            (with ([operation reply] request)
              (check operation => proto:/actor/control)
              (check (string? reply) => #t)
              (check (equal? operation reply) => #f)))
          requests)
        (check (length requests) => 2)
        (check (equal? (cadar requests) (cadadr requests)) => #f)
        (check (thread-dead? thread) => #t)))

    (test-case "spliced unexpected reaction logs and conditionally replies"
      (def parent (current-thread))
      (def source (actor-local-peer))
      (def worker
        (spawn/name 'unexpected-reaction
          (lambda ()
            (with-catch
             (lambda (e) ['error e])
             (lambda ()
               (def entries [])
               (def (log-unexpected text source: source message: message protocol: protocol)
                 (set! entries (cons [text source message protocol] entries)))
               (def idle
                 (<- ,@(@unexpected log-unexpected) (else 'idle)))
               (thread-send parent ['ready idle])
               (let/cc return
                 (while #t
                   (<- protocol: proto:/actor/control timeout: 2
                       ,(@ping)
                       ,(@shutdown (return (reverse entries)))
                       ,@(@unexpected log-unexpected)))))))))
      (check (thread-receive 2 'ready-timeout) => ['ready 'idle])
      (def peer (LocalActor worker))
      (-> peer 'notice "/notice")
      (def reply (->>> peer (!Ping) "/wrong-control" timeout: 1))
      (check (Envelope-message reply) => (!Error "unexpected message"))
      (check (equal? (Envelope-protocol reply) "/wrong-control") => #f)
      (check (ping-actor peer) => 'OK)
      (check (shutdown-actor peer) => 'shutdown)
      (check (thread-join! worker 3 'join-timeout)
             => [["unexpected message" source 'notice "/notice"]
                 ["unexpected message" source (!Ping) "/wrong-control"]]))

    (test-case "remote control replies use only the caller's ephemeral protocol"
      (def handle (Handle "remote" "control"))
      (def host (ControlTestHost handle [] []))
      (def worker
        (spawn/name 'remote-control-client
          (lambda ()
            (with-catch (lambda (e) ['error e])
                        (lambda ()
                          (parameterize ((current-actor-host host))
                            (def ping (ping-actor handle))
                            (def shutdown (shutdown-actor handle))
                            (def pending
                              [(<- protocol: proto:/actor/control timeout: 1 (_ @envelope))
                               (<- protocol: proto:/actor/control timeout: 1 (_ @envelope))])
                            [ping shutdown pending (actor-local-peer) (actor-local-name)
                                  (mailbox-next)]))))))
      (def result (thread-join! worker 14 'join-timeout))
      (with ([ping shutdown pending peer name empty] result)
        (check ping => 'OK)
        (check shutdown => 'shutdown)
        (check empty => mailbox-empty)
        (for-each
          (lambda (actual expected) (check (eq? actual expected) => #t))
          pending (reverse (ControlTestHost-decoys host)))
        (def requests (reverse (ControlTestHost-sent host)))
        (check (length requests) => 2)
        (for-each
          (lambda ((request : Envelope) seqno)
            (check (eq? request.source peer) => #t)
            (check request.dest => handle)
            (check request.protocol => proto:/actor/control)
            (check (Continue-protocol request.continue)
                   => (string-append "/interaction/" name "/" (number->string seqno)))
            (check (Continue-auth request.continue) => #f)
            (check (integer? request.expire) => #t)
            (check request.auth => #f))
          requests [0 1])
        (check (!Ping? (Envelope-message (car requests))) => #t)
        (check (!Shutdown? (Envelope-message (cadr requests))) => #t)))))
