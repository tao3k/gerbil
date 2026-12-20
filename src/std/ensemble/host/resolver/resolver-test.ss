;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Actor resolver core integration tests
(import :std/build-config)
(cond-expand
  (config-have-sqlite
   (import (for-syntax (only-in :gerbil/expander core-resolve-path))
           :std/test
           :std/error
           :std/interface
           (only-in :std/io/interface Closer)
           :std/io/tempfile
           :std/time/time
           :std/sync/threads
           :std/sync/channel
           :std/actor
           :std/net/address/types
           :std/ensemble/host/addrbook/interface
           :std/ensemble/host/addrbook/codec
           (only-in :std/ensemble/host/addrbook new-address-book)
           :std/ensemble/host/resolver
           ./util
           (only-in ./resolver resolver-test-snapshot))
   (export resolver-test)

   ;; Gate after the actual handler thunk returns, without changing production
   ;; bindings. Count the source anchor so this cannot silently stop instrumenting.
   (defsyntax (resolver-test-module stx)
     (syntax-case stx ()
       ((_ name)
        (let (probes 0)
          (def (instrument form)
            (cond
             ((equal? form '(thunk))
              (set! probes (1+ probes))
              '(begin (thunk) ((current-response-finish-hook))))
             ((and (pair? form) (eq? (car form) 'export)) '(begin))
             ((pair? form) (cons (instrument (car form)) (instrument (cdr form))))
             (else form)))
          (let (forms
                (call-with-input-file (core-resolve-path "resolver.ss" (stx-source stx))
                  (lambda (port)
                    (let loop ((result []))
                      (let (form (read port))
                        (if (eof-object? form) (reverse result)
                            (loop (cons (instrument form) result))))))))
            (unless (= probes 1) (error "Resolver handler boundary changed" probes))
            (datum->syntax #'name
              `(module ,(stx-e #'name)
                 (export new-resolver current-response-finish-hook)
                 (def current-response-finish-hook (make-parameter void))
                 ,@forms)))))))
   (resolver-test-module instrumented)
   (import (prefix-in instrumented fixture/))

   (def local-did
     (normalize-host-did
      "did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLA"))
   (def peer-did
     (normalize-host-did
      "did:key:z6MkhaXgBZDvotDkL5257faiztiGiC2QtKLGpbnnEGta2doK"))
   (def third-did
     (normalize-host-did
      "did:key:z6MkiTBz6QnqP7QV7xZ2d4VgU3RzQmBzPbLRP7oUqVfYJwG3"))

   (def limits
     (AddressBookLimits maximum-lifetime: 120 default-name-limit: 2
                        maximum-name-limit: 8 maximum-registration-bytes: 32768))

   (def config
     (ResolverConfig address-book-limits: limits rpc-timeout: 1
                     static-answer-lifetime: 60
                     maximum-query-duration: 4))

   (defcall-actor (resolver-rpc (peer     : Peer)
                                (request  : :t)
                                (protocol : :string))
     (->> peer request protocol timeout: 1))

   (def (dynamic-record (host    : :string)
                        (alias   : :string)
                        issued: (issued :? :integer := #f))
     => HostRegistration
     (let (issued (or issued (current-time-seconds)))
       (HostRegistration host: host
                         addresses: [(DNSAddress "resolver.example" 443)]
                         aliases: [alias]
                         issued-at: issued
                         expire: (+ issued 60))))

   (def (static-record (host : :string)
                       (alias : :string := "static"))
     => HostRegistration
     (HostRegistration host: host addresses: [(DNSAddress "static.example" 8443)]
                       aliases: [alias]))

   (def (handle-values (handles : :list))
     => :list
     (map (lambda ((handle :- Handle)) [handle.host handle.actor]) handles))

   (defclass routing-actor-host
     ((name       : :string)
      (registry   : :list)
      (sent       : :list)
      (registered : :list)
      (threads    : :list)
      (mutex      : :mutex)
      (closed?    : :boolean))
     final: #t)

   ;; Synchronous test hook, including deliberately stalled/failing sends. A
   ;; production Host must not block like this; the gate tests worker ownership.
   (def current-routing-send-hook (make-parameter #f))

   (def (new-routing-host (host-did : :string))
     => routing-actor-host
     (routing-actor-host name: (normalize-host-did host-did) registry: [] sent: []
                         registered: [] threads: [] mutex: (make-mutex 'routing-host)
                         closed?: #f))

   (defrule (with-routing-host self body ...)
     (using (host self :- routing-actor-host)
       (do-with-lock host.mutex
         (when host.closed?
           (raise-io-closed routing-actor-host "routing host is closed"))
         body ...)))

   (def (routing-name (self : routing-actor-host))
     => :string
     self.name)

   (def (routing-register! (self : routing-actor-host) . names)
     => Handle
     (with-routing-host self
       (for-each
        (lambda ((name : :string))
          (cond
           ((assoc name self.registry)
            => (lambda (entry)
                 (let (thread (LocalActor-thread (cdr entry)))
                   (unless (or (eq? thread (current-thread)) (thread-dead? thread))
                     (raise-bad-argument routing-register! "actor name already registered" name)))))))
        names)
       (let (canonical (actor-local-name))
         (for-each
          (lambda ((name :- :string))
            (set! self.registry
              (cons (cons name (actor-local-peer))
                    (filter (lambda (entry) (not (string=? (car entry) name)))
                            self.registry))))
          (cons canonical names))
         (set! self.registered (append (reverse names) self.registered))
         (set! self.threads (cons (current-thread) self.threads))
         (Handle self.name canonical))))

   (def (routing-lookup (self  : routing-actor-host)
                        (actor : :string))
     => (Maybe Peer)
     (with-routing-host self
                        (cond ((assoc actor self.registry) => cdr) (else #f))))

   (def (routing-actors (self : routing-actor-host))
     => :list
     (with-routing-host self
                        (map cdr (reverse self.registry))))

   (def (routing-send! (self     : routing-actor-host)
                       (envelope : Envelope))
     => :void
     (cond ((current-routing-send-hook) => (lambda (hook) (hook envelope))))
     (with-routing-host self
                        (set! self.sent (cons envelope self.sent))
                        (cond
                         ((Handle? envelope.dest)
                          (using (dest envelope.dest :- Handle)
                            (cond
                             ((and (string=? dest.host self.name)
                                   (assoc dest.actor self.registry))
                              => (lambda (entry)
                                   (using (peer (cdr entry) :- LocalActor)
                                     (thread-send peer.thread envelope))))
                             (else
                              (raise-bad-argument routing-send! "known local Handle destination"
                                                  envelope.dest)))))
                         ((LocalActor? envelope.dest)
                          (using (dest envelope.dest :- LocalActor)
                            (thread-send dest.thread envelope)))
                         (else
                          (raise-bad-argument routing-send! "routable destination" envelope.dest)))))

   (implement ActorHost routing-actor-host
     (name routing-name)
     (register! routing-register!)
     (lookup routing-lookup)
     (actors routing-actors)
     (send! routing-send!))

   (def (routing-registered (self : routing-actor-host))
     => :list
     (do-with-lock self.mutex (reverse self.registered)))

   (def (routing-registration-threads (self : routing-actor-host))
     => :list
     (do-with-lock self.mutex (reverse self.threads)))

   (def (routing-sent (self : routing-actor-host))
     => :list
     (do-with-lock self.mutex (reverse self.sent)))

   ;; Reply receipt and owner ping are not handler-completion barriers.
   (def (wait-for-response-count (resolver : Resolver)
                                 (expected : :fixnum))
     => :void
     (let ((raw (interface-instance-object resolver))
           (deadline (+ (current-time-seconds) 3)))
       (let loop ()
         (unless (do-with-lock (slot-ref raw 'mutex)
                   (fx= (length (filter (lambda (worker) (not (thread-dead? worker)))
                                        (slot-ref raw 'workers))) expected))
           (when (>= (current-time-seconds) deadline)
             (error "handler count timeout" expected))
           (thread-sleep! .001)
           (loop)))))

   ;; Gate inside the AddressBook operation, not the reply send, to prove the
   ;; resolver actually executes lookups and registrations in independent actors.
   (defclass gated-address-book
     ((book : AddressBook) (entered : Channel) (release : Channel))
     final: #t)

   (def (gated-book-wait (self : gated-address-book)
                         (operation : :symbol))
     => :void
     (channel-put self.entered [operation (current-thread) (current-actor-host)])
     (unless (eq? (channel-get self.release 5 'gate-timeout) 'release)
       (error "address book gate timeout" operation)))

   (implement
    (Closer
     (gated-address-book
      (close (lambda (self) (AddressBook-close self.book)))))
    (AddressBook
     (gated-address-book
      (limits (lambda (self) (AddressBook-limits self.book)))
      (host-addresses
       (lambda (self host)
         (gated-book-wait self 'lookup)
         (AddressBook-host-addresses self.book host)))
      (name-hosts
       (lambda (self alias limit: limit dynamic-only: dynamic-only? effective: effective?)
         (self.book.name-hosts alias limit: limit dynamic-only: dynamic-only? effective: effective?)))
      (update-host-registration!
       (lambda (self registration)
         (gated-book-wait self 'register)
         (AddressBook-update-host-registration! self.book registration)))
      (set-static-host-registration!
       (lambda (self host registration)
         (AddressBook-set-static-host-registration! self.book host registration))))))

   (def (with-fixture (body : :procedure))
     => :t
     (call-with-temporary-directory "resolver-actor-"
                                    (lambda (dir)
                                      (let* ((book-path (path-expand "book.db" dir))
                                             (book (new-address-book book-path limits cleanup-interval: 1000))
                                             (host (new-routing-host local-did)))
                                        (unwind-protect
                                          (parameterize ((current-actor-host host))
                                            (body book host))
                                          (AddressBook-close book))))))

   (def resolver-test
     (test-suite "resolver actor core"

       (test-case "startup uses ambient Host and registers owner alias"
         (with-fixture
          (lambda (book host)
            (def resolver (new-resolver book config))
            (unwind-protect
              (begin
                (check (Resolver-handle resolver) => (Handle local-did actor:/ensemble/resolver))
                (check (routing-registered host) => [actor:/ensemble/resolver])
                (using (peer (Resolver-peer resolver) :- LocalActor)
                  (check (eq? (car (routing-registration-threads host)) peer.thread)
                         => #t))
                (check (handle-values (Resolver-upstreams resolver)) => []))
              (Resolver-close resolver)))))

       (test-case "startup without Host fails and leaves borrowed book usable"
         (call-with-temporary-directory "resolver-no-host-"
                                        (lambda (dir)
                                          (let ((book (new-address-book (path-expand "book.db" dir) limits
                                                                        cleanup-interval: 1000)))
                                            (unwind-protect
                                              (begin
                                                (check-exception
                                                 (parameterize ((current-actor-host #f))
                                                   (new-resolver book config))
                                                 ContractViolation?)
                                                (check (AddressBook-host-addresses book local-did) => []))
                                              (AddressBook-close book))))))

       (test-case "local dynamic registration and lookup statuses"
         (with-fixture
          (lambda (book host)
            (def resolver (new-resolver book config))
            (unwind-protect
              (begin
                (AddressBook-set-static-host-registration!
                 book local-did (static-record local-did "service"))
                (def before (current-time-seconds))
                (using (hit (Resolver-resolve-host resolver local-did) :- ResolutionResult)
                  (check hit.status => resolver-result-found)
                  (check (length hit.registrations) => 1)
                  (using (record (car hit.registrations) :- HostRegistration)
                    (check record.aliases => ["service"])
                    (check (<= before record.issued-at (current-time-seconds)) => #t)
                    (check (- record.expire record.issued-at)
                           => (ResolverConfig-static-answer-lifetime config))))
                (using (names (Resolver-resolve-name resolver "service") :- ResolutionResult)
                  (check names.status => resolver-result-found))
                (check (map HostRegistration-issued-at (AddressBook-host-addresses book local-did))
                       => [#f])
                (def submitted (dynamic-record local-did "service"))
                (def receipt
                  (resolver-rpc (Resolver-peer resolver)
                                (!RegisterHost registration: (host-registration->wire submitted config))
                                proto:/ensemble/resolver/register))
                (using (receipt :- !RegisterResult)
                  (check receipt.status => resolver-registration-accepted))
                (using (hit (Resolver-resolve-host resolver local-did) :- ResolutionResult)
                  (check hit.status => resolver-result-found)
                  (check (map HostRegistration-host hit.registrations) => [local-did]))
                (using (names (Resolver-resolve-name resolver "service") :- ResolutionResult)
                  (check names.status => resolver-result-found)
                  (check (map HostRegistration-host names.registrations) => [local-did]))
                (using (refresh (Resolver-resolve-host resolver local-did refresh: #t)
                                :- ResolutionResult)
                  (check refresh.status => resolver-result-exhausted)))
              (Resolver-close resolver)))))

       (test-case "name queries limit record count without aggregate byte fitting"
         (with-fixture
          (lambda (book host)
            (def aliases
              (cons "service"
                    (map (lambda (c) (make-string 256 c))
                         (string->list "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_"))))
            (def issued (current-time-seconds))
            (def records
              (map (lambda (did)
                     (HostRegistration host: did
                                       addresses: [(DNSAddress (make-string 1024 #\a) 443)]
                                       aliases: aliases issued-at: issued expire: (+ issued 60)))
                   (list-sort string<? [local-did peer-did third-did])))
            (for-each (lambda (record) (AddressBook-update-host-registration! book record))
                      records)
            ;; Each record meets the domain limit; two exceed the former fixture's
            ;; 32768-byte aggregate cap. All requested records must remain intact.
            (check (> (+ (host-registration-encoded-size (car records) limits)
                         (host-registration-encoded-size (cadr records) limits))
                      32768)
                   => #t)
            (def expected (map (lambda (record) (host-registration->wire record config)) records))
            (def resolver (new-resolver book config))
            (unwind-protect
              (begin
                (for-each
                  (lambda (count)
                    (check (resolver-rpc
                            (Resolver-peer resolver)
                            (!ResolveName query-id: "large" alias: "service" trace: []
                                          hops: 0 budget: 0 limit: count refresh?: #f)
                            proto:/ensemble/resolver)
                           => (!ResolveResult query-id: "large" status: resolver-result-found
                                              registrations: (take expected count))))
                  [1 2 3])
                (using (result (Resolver-resolve-name resolver "service") :- ResolutionResult)
                  (check (length result.registrations) => 2))
                (using (result (Resolver-resolve-host resolver local-did) :- ResolutionResult)
                  (check (map HostRegistration-host result.registrations) => [local-did]))
                (check-exception
                 (Resolver-resolve-name resolver "service" limit: 9)
                 ContractViolation?))
              (Resolver-close resolver)))))

       (test-case "registration enforces self source and conflict/stale distinctions"
         (with-fixture
          (lambda (book host)
            (def resolver (new-resolver book config))
            (unwind-protect
              (begin
                (using (first (dynamic-record local-did "self" issued: (current-time-seconds))
                              :- HostRegistration)
                  (def wrong (dynamic-record peer-did "wrong" issued: first.issued-at))
                  (check-exception
                   (resolver-rpc (Resolver-peer resolver)
                                 (!RegisterHost registration: (host-registration->wire wrong config))
                                 proto:/ensemble/resolver/register)
                   actor-error?)
                  (using (accepted
                          (resolver-rpc (Resolver-peer resolver)
                                        (!RegisterHost registration: (host-registration->wire first config))
                                        proto:/ensemble/resolver/register)
                          :- !RegisterResult)
                    (check accepted.status => resolver-registration-accepted))
                  (using (duplicate
                          (resolver-rpc (Resolver-peer resolver)
                                        (!RegisterHost registration: (host-registration->wire first config))
                                        proto:/ensemble/resolver/register)
                          :- !RegisterResult)
                    (check duplicate.status => resolver-registration-accepted))
                  (def older (dynamic-record local-did "older" issued: (- first.issued-at 1)))
                  (using (stale
                          (resolver-rpc (Resolver-peer resolver)
                                        (!RegisterHost registration: (host-registration->wire older config))
                                        proto:/ensemble/resolver/register)
                          :- !RegisterResult)
                    (check stale.status => resolver-registration-stale))
                  (def conflict (HostRegistration host: local-did
                                                  addresses: [(DNSAddress "other.example" 443)]
                                                  aliases: ["self"]
                                                  issued-at: first.issued-at
                                                  expire: first.expire))
                  (check-exception
                   (resolver-rpc (Resolver-peer resolver)
                                 (!RegisterHost registration: (host-registration->wire conflict config))
                                 proto:/ensemble/resolver/register)
                   actor-error?)))
              (Resolver-close resolver)))))

       (test-case "resolver RPCs use standard actor result envelopes"
         (with-fixture
          (lambda (book host)
            (def resolver (new-resolver book config))
            (unwind-protect
              (begin
                (def reply
                  (->>> (Resolver-peer resolver) (!ListUpstreams)
                        proto:/ensemble/resolver/control timeout: 1))
                (check (equal? (Envelope-protocol reply) proto:/ensemble/resolver/control)
                       => #f)
                (check (Envelope-message reply)
                       => (!OK (!UpstreamResult changed?: #f upstreams: [])))
                (def denied
                  (->> (Resolver-peer resolver)
                       (!RegisterHost registration:
                                      (host-registration->wire (dynamic-record peer-did "denied") config))
                       proto:/ensemble/resolver/register timeout: 1))
                (check denied => (!Error "denied" resolver-error-denied proto:/ensemble/resolver))
                (check (!Error-message denied) ? string?)
                ;; No bootstrap record: the RPC failure must become ActorError,
                ;; not a raised resolver wire value or a nested !Error payload.
                (def failure
                  (with-catch values
                              (lambda ()
                                (Resolver-add-upstream! resolver (Handle peer-did actor:/ensemble/resolver)))))
                (check (actor-error? failure) => #t)
                (check (ActorError-code failure) => resolver-error-invalid-request)
                (check (ActorError-protocol failure) => proto:/ensemble/resolver)
                (check (Resolver-upstreams resolver) => []))
              (Resolver-close resolver)))))

       (test-case "runtime upstream control and epochs"
         (with-fixture
          (lambda (book host)
            (AddressBook-set-static-host-registration!
             book peer-did (static-record peer-did "registry"))
            (def peer (Handle peer-did actor:/ensemble/resolver))
            (def resolver (new-resolver book config upstreams: [peer peer]))
            (unwind-protect
              (begin
                (check (handle-values (Resolver-upstreams resolver)) => (handle-values [peer]))
                (def before (resolver-test-snapshot resolver))
                (check (Resolver-add-upstream! resolver peer) => #f)
                (check (resolver-test-snapshot resolver) => before)
                (check (Resolver-remove-upstream! resolver peer) => #t)
                (def removed (resolver-test-snapshot resolver))
                (check (Resolver-remove-upstream! resolver peer) => #f)
                (check (Resolver-add-upstream! resolver peer) => #t)
                (def readded (resolver-test-snapshot resolver))
                (check (equal? (list-ref before 3) (list-ref readded 3)) => #f)
                (check (> (list-ref readded 4) (list-ref before 4)) => #t)
                (Resolver-close resolver)
                (check-exception
                 (new-resolver book config upstreams: ["invalid" peer])
                 ContractViolation?)
                (AddressBook-set-static-host-registration!
                 book third-did (static-record third-did "other"))
                (def other (Handle third-did actor:/ensemble/resolver))
                (set! resolver (new-resolver book config upstreams: [other]))
                (check (handle-values (Resolver-upstreams resolver)) => (handle-values [other]))
                (Resolver-close resolver)
                (set! resolver (new-resolver book config))
                (check (Resolver-upstreams resolver) => []))
              (Resolver-close resolver)))))

       (test-case "startup and runtime additions require static nonempty bootstrap"
         (with-fixture
          (lambda (book host)
            (def peer (Handle peer-did actor:/ensemble/resolver))
            (check-exception (new-resolver book config upstreams: [peer]) ContractViolation?)
            (AddressBook-update-host-registration! book (dynamic-record peer-did "dynamic"))
            (check-exception (new-resolver book config upstreams: [peer]) ContractViolation?)
            (AddressBook-set-static-host-registration!
             book peer-did (HostRegistration host: peer-did addresses: [] aliases: []))
            (check-exception (new-resolver book config upstreams: [peer]) ContractViolation?)
            (AddressBook-set-static-host-registration!
             book peer-did (static-record peer-did "static"))
            (def resolver (new-resolver book config upstreams: [peer]))
            (unwind-protect
              (begin
                (check (Resolver-upstreams resolver) => [peer])
                (check (Resolver-remove-upstream! resolver peer) => #t)
                (AddressBook-set-static-host-registration! book peer-did #f)
                (def failure
                  (with-catch values
                              (lambda () (Resolver-add-upstream! resolver peer))))
                (check (actor-error? failure) => #t)
                (check (ActorError-code failure) => resolver-error-invalid-request)
                (check (ActorError-protocol failure) => proto:/ensemble/resolver)
                (check (Resolver-upstreams resolver) => []))
              (Resolver-close resolver)))))

       (test-case "upstream membership is not resolver-count-limited"
         (with-fixture
          (lambda (book host)
            (AddressBook-set-static-host-registration!
             book peer-did (static-record peer-did))
            (def upstreams
              (map (lambda (index)
                     (Handle peer-did (string-append "/resolver/" (number->string index))))
                   (iota 40)))
            (def extra (Handle peer-did "/resolver/extra"))
            (def resolver (new-resolver book config upstreams: upstreams))
            (unwind-protect
              (begin
                (check (length (Resolver-upstreams resolver)) => 40)
                (check (Resolver-add-upstream! resolver extra) => #t)
                (check (length (Resolver-upstreams resolver)) => 41)
                (check (length
                        (!UpstreamResult-upstreams
                         (validate-upstream-result
                          (!UpstreamResult changed?: #t upstreams: (Resolver-upstreams resolver))
                          config)))
                       => 41))
              (Resolver-close resolver)))))

       (test-case "protocol reactions, deadlines and unexpected messages"
         (with-fixture
          (lambda (book host)
            (def resolver (new-resolver book config))
            (def peer (Resolver-peer resolver))
            (unwind-protect
              (begin
                (check (ping-actor peer) => 'OK)
                (check (->> peer (!ListUpstreams) proto:/ensemble/resolver timeout: 1)
                       => (!Error "unexpected message" resolver-error-invalid-request proto:/ensemble/resolver))
                (check (->> peer 'unknown "/unknown" timeout: 1)
                       => (!Error "unexpected message" resolver-error-invalid-request proto:/ensemble/resolver))
                (-> peer 'one-way "/unknown")
                (thread-send (LocalActor-thread peer) 'raw-junk)
                (for-each
                  (lambda (expire)
                    (send-message!
                     (Envelope source: (actor-local-peer) dest: peer
                               message: (!ListUpstreams) protocol: proto:/ensemble/resolver/control
                               continue: (Continue protocol: "/test/bad-deadline")
                               expire: expire))
                    (check (<- protocol: "/test/bad-deadline" timeout: 1 (_ @message))
                           => (!Error "invalid request" resolver-error-invalid-request proto:/ensemble/resolver)))
                  [#f (+ (current-time-seconds) 100)])
                ;; Bypass send-side expiry to exercise receive-side discard
                ;; without a timeout-based assertion.
                (thread-send
                 (LocalActor-thread peer)
                 (Envelope source: (actor-local-peer) dest: peer
                           message: (!Shutdown) protocol: proto:/actor/control expire: 0
                           continue: (Continue protocol: "/test/discarded")))
                (check (ping-actor peer) => 'OK)
                (check (<- protocol: "/test/discarded" (_ 'unexpected) (else 'empty))
                       => 'empty)
                (check (Resolver-upstreams resolver) => []))
              (Resolver-close resolver)))))

       (test-case "response counter limits work without delaying shutdown"
         (with-fixture
          (lambda (book host)
            (def parent (current-thread))
            (def worker #f)
            (def resolver #f)
            (def client (ActorHost-register! (ActorHost host) "/test/client"))
            (AddressBook-set-static-host-registration! book peer-did (static-record peer-did))
            (parameterize
                ((current-routing-send-hook
                  (lambda ((envelope : Envelope))
                    (cond
                     ((string=? envelope.protocol "/test/held")
                      (thread-send parent [(current-thread) envelope])
                      (unless (eq? (thread-receive 5 'gate-timeout) 'release)
                        (error "response gate timeout")))
                     ((string=? envelope.protocol "/test/busy-failure")
                      (thread-send parent envelope)
                      (raise #f))))))
              (set! resolver
                (new-resolver book
                              (ResolverConfig address-book-limits: limits
                                              static-answer-lifetime: 60 rpc-timeout: 1
                                              maximum-query-duration: 4 maximum-response-workers: 1)))
              (unwind-protect
                (begin
                  (def peer (Resolver-peer resolver))
                  (def raw (interface-instance-object resolver))
                  (def (response-count)
                    (do-with-lock (slot-ref raw 'mutex)
                      (length (filter (lambda (worker) (not (thread-dead? worker)))
                                      (slot-ref raw 'workers)))))
                  (def (hold-response)
                    (send-message!
                     (Envelope source: client dest: peer message: (!ListUpstreams)
                               protocol: proto:/ensemble/resolver/control
                               expire: (+ (current-time-seconds) 4)
                               continue: (Continue protocol: "/test/held" auth: 'reply-grant)
                               auth: (Auth auth: 'request-proof nonce: #u8(1))))
                    (with ([thread envelope] (thread-receive 2 'gate-timeout))
                      (set! worker thread)
                      (check (Envelope-source envelope) => (LocalActor thread))
                      (check (equal? (Envelope-source envelope) peer) => #f)
                      (check (Envelope-auth envelope) => (Auth auth: 'reply-grant))))
                   (def (check-invalid upstream)
                     (def reply
                       (->>> peer (!AddUpstream upstream: upstream)
                             proto:/ensemble/resolver/control timeout: 1))
                     (check (Envelope-message reply)
                            => (!Error "invalid request" resolver-error-invalid-request proto:/ensemble/resolver))
                     ;; Only handler termination makes the ledger slot reusable.
                     (thread-join!/error (LocalActor-thread (Envelope-source reply)) 2)
                     (check (response-count) => 0))
                   (check-invalid (Handle peer-did ""))
                   (check-invalid (Resolver-handle resolver))
                  (hold-response)
                  (check (response-count) => 1)
                  (check-exception
                   (Resolver-add-upstream! resolver (Handle peer-did actor:/ensemble/resolver))
                   actor-error?)
                  (check (list-ref (resolver-test-snapshot resolver) 2) => [])
                  (send-message!
                   (Envelope source: client dest: peer message: (!ListUpstreams)
                             protocol: proto:/ensemble/resolver/control
                             expire: (+ (current-time-seconds) 4)
                             continue: (Continue protocol: "/test/busy-failure")))
                  (using (busy (thread-receive 2 'busy-timeout) :- Envelope)
                    (check busy.source => peer)
                    (check busy.message => (!Error "busy" resolver-error-busy proto:/ensemble/resolver)))
                  (check (ping-actor peer) => 'OK)
                  (thread-send worker 'release)
                  (thread-join!/error worker 2)
                  (check (response-count) => 0)
                  (check (<- protocol: "/test/held" timeout: 1 (_ @message))
                         => (!OK (!UpstreamResult changed?: #f upstreams: [])))
                   ;; Admission reaps the dead handler before reusing capacity.
                  (hold-response)
                  (check (response-count) => 1)
                  (check (shutdown-actor peer) => 'shutdown)
                  (Resolver-close resolver)
                  (check (thread-dead? (LocalActor-thread peer)) => #t)
                  (check (thread-dead? worker) => #f)
                  (check (response-count) => 1)
                  (check-exception (Resolver-upstreams resolver) Closed?)
                  ;; Detached responses can outlive the borrowed Host. Failure must
                  ;; still release the reservation after the owner has closed.
                  (using (host :- routing-actor-host)
                    (do-with-lock host.mutex (set! host.closed? #t)))
                  (thread-send worker 'release)
                  (thread-join!/error worker 2)
                  (check (thread-dead? worker) => #t)
                  (check (response-count) => 0)
                  (check (<- protocol: "/test/held" (_ 'unexpected) (else 'empty))
                         => 'empty))
                (begin
                  (when worker (thread-send worker 'release))
                  (Resolver-close resolver)
                  (when worker (thread-join!/error worker 2))))))))

        (test-case "finishing handlers stay charged and admission reaps the bounded ledger"
          (with-fixture
           (lambda (book host)
             (def entered (make-channel 1))
             (def release (make-channel 1))
             (parameterize
                 ((fixture/current-response-finish-hook
                   (lambda ()
                     (channel-put entered (current-thread))
                     (unless (eq? (channel-get release 5 'gate-timeout) 'release)
                       (error "finishing handler gate timeout")))))
               (def resolver
                 (fixture/new-resolver
                  book (ResolverConfig address-book-limits: limits
                                       static-answer-lifetime: 60 rpc-timeout: 1
                                       maximum-query-duration: 4 maximum-response-workers: 1)))
               (def peer (Resolver-peer resolver))
               (def raw (interface-instance-object resolver))
               (def (workers)
                 (do-with-lock (slot-ref raw 'mutex) (slot-ref raw 'workers)))
               (unwind-protect
                 ;; Each subsequent admission must reap the previous dead worker,
                 ;; not grow the ledger or release capacity before the worker exits.
                 (for-each
                  (lambda (_)
                    (check (->> peer (!ListUpstreams) proto:/ensemble/resolver/control timeout: 1)
                           => (!OK (!UpstreamResult changed?: #f upstreams: [])))
                    (def worker (channel-get entered 2 'finish-timeout))
                    (check (thread-dead? worker) => #f)
                    (check (workers) => [worker])
                    (def busy
                      (->>> peer (!ListUpstreams) proto:/ensemble/resolver/control timeout: 1))
                    (check (Envelope-source busy) => peer)
                    (check (Envelope-message busy)
                           => (!Error "busy" resolver-error-busy proto:/ensemble/resolver))
                    (check (workers) => [worker])
                    (check (channel-try-get entered 'empty) => 'empty)
                    (channel-put release 'release)
                    (thread-join!/error worker 2)
                    (check (thread-dead? worker) => #t))
                  (iota 4))
                 (begin
                   (channel-close release)
                   (Resolver-close resolver)
                   (for-each (lambda (worker) (thread-join!/error worker 2)) (workers))))))))

        (test-case "response delivery failure does not undo committed topology"
         (with-fixture
          (lambda (book host)
            (def parent (current-thread))
            (def client (ActorHost-register! (ActorHost host) "/test/client"))
            (def upstream (Handle peer-did actor:/ensemble/resolver))
            (AddressBook-set-static-host-registration! book peer-did (static-record peer-did))
            (parameterize
                ((current-routing-send-hook
                  (lambda ((envelope : Envelope))
                    (when (string=? envelope.protocol "/test/send-failure")
                      (thread-send parent envelope)
                      (raise #f)))))
              (def resolver (new-resolver book config))
              (unwind-protect
                (begin
                  (send-message!
                   (Envelope source: client dest: (Resolver-peer resolver)
                             message: (!AddUpstream upstream: upstream)
                             protocol: proto:/ensemble/resolver/control
                             expire: (+ (current-time-seconds) 4)
                             continue: (Continue protocol: "/test/send-failure")))
                  (using (reply (thread-receive 2 'reply-timeout) :- Envelope)
                    (check reply.message => (!OK (!UpstreamResult changed?: #t upstreams: [upstream]))))
                  (check (Resolver-upstreams resolver) => [upstream])
                  ;; Existing membership does not repeat bootstrap admission.
                  (AddressBook-set-static-host-registration! book peer-did #f)
                  (check (Resolver-add-upstream! resolver upstream) => #f)
                  (check (ping-actor (Resolver-peer resolver)) => 'OK))
                (Resolver-close resolver))))))

       (test-case "lookup and registration run concurrently outside the owner"
         (with-fixture
          (lambda (book host)
            (def entered (make-channel 2))
            (def release (make-channel 2))
            (def record (dynamic-record local-did "parallel"))
            (AddressBook-update-host-registration! book record)
            (def resolver
              (new-resolver (AddressBook (gated-address-book book: book entered: entered release: release))
                            (ResolverConfig address-book-limits: limits static-answer-lifetime: 60
                                            rpc-timeout: 4 maximum-query-duration: 4
                                            maximum-response-workers: 2)))
            (def lookup #f)
            (def registration #f)
            (unwind-protect
              (begin
                (set! lookup (spawn! (Resolver-resolve-host resolver local-did)))
                (set! registration
                  (spawn!
                   (->> (Resolver-peer resolver)
                        (!RegisterHost registration: (host-registration->wire record config))
                        proto:/ensemble/resolver/register timeout: 4)))
                (def first (channel-get entered 2 'first-timeout))
                (def second (channel-get entered 2 'second-timeout))
                (check (memq 'lookup [(car first) (car second)]) ? pair?)
                (check (memq 'register [(car first) (car second)]) ? pair?)
                (check (eq? (cadr first) (cadr second)) => #f)
                (for-each
                  (lambda (entry)
                    (check (eq? (cadr entry) (LocalActor-thread (Resolver-peer resolver))) => #f)
                    (check (eq? (caddr entry) host) => #t))
                  [first second])
                (check (ping-actor (Resolver-peer resolver)) => 'OK)
                (check (->> (Resolver-peer resolver) (!ListUpstreams)
                            proto:/ensemble/resolver/control timeout: 1)
                       => (!Error "busy" resolver-error-busy proto:/ensemble/resolver))
                ;; Neither request holds the topology mutex during AddressBook IO.
                (check (shutdown-actor (Resolver-peer resolver)) => 'shutdown)
                (Resolver-close resolver)
                (check (thread-dead? (LocalActor-thread (Resolver-peer resolver))) => #t)
                (check (thread-dead? (cadr first)) => #f)
                (check (thread-dead? (cadr second)) => #f)
                (channel-put release 'release)
                (channel-put release 'release)
                (using (result (thread-join!/error lookup 2) :- ResolutionResult)
                  (check result.status => resolver-result-found))
                (check (thread-join!/error registration 2)
                       => (!OK (!RegisterResult status: resolver-registration-accepted
                                                registration: (host-registration->wire record config))))
                (wait-for-response-count resolver 0))
              (begin
                (channel-close release)
                (Resolver-close resolver)
                (when lookup (thread-join!/error lookup 3))
                (when registration (thread-join!/error registration 3)))))))

       (test-case "concurrent topology controls preserve membership and idempotence"
         (with-fixture
          (lambda (book host)
            (AddressBook-set-static-host-registration! book peer-did (static-record peer-did))
            (def first (Handle peer-did "/first"))
            (def second (Handle peer-did "/second"))
            (def resolver
              (new-resolver book
                            (ResolverConfig address-book-limits: limits static-answer-lifetime: 60
                                            rpc-timeout: 4 maximum-query-duration: 4)))
            (unwind-protect
              (begin
                (def callers
                  (map (lambda (upstream)
                         (spawn! (with-catch values
                                             (lambda () (Resolver-add-upstream! resolver upstream)))))
                       [first first second second]))
                (def results (map (lambda (caller) (thread-join!/error caller 3)) callers))
                (check (length (filter (lambda (x) (eq? x #t)) results)) => 2)
                (check (length (filter (lambda (x) (eq? x #f)) results)) => 2)
                (def upstreams (Resolver-upstreams resolver))
                (check (length upstreams) => 2)
                (check (list-ref (resolver-test-snapshot resolver) 4) => 2)
                (set! callers
                  (apply append
                    (map (lambda (upstream)
                           (map (lambda (_)
                                  (spawn! (with-catch values
                                                      (lambda () (Resolver-remove-upstream! resolver upstream)))))
                                '(1 2)))
                         upstreams)))
                (set! results (map (lambda (caller) (thread-join!/error caller 3)) callers))
                (check (length (filter (lambda (x) (eq? x #t)) results)) => 2)
                (check (length (filter (lambda (x) (eq? x #f)) results)) => 2)
                (check (Resolver-upstreams resolver) => [])
                (check (list-ref (resolver-test-snapshot resolver) 4) => 4)
                (wait-for-response-count resolver 0))
              (Resolver-close resolver)))))

       (test-case "shutdown serializes with admitted topology work"
         (with-fixture
          (lambda (book host)
            (def entered (make-channel 1))
            (def release (make-channel 1))
            (def upstream (Handle peer-did actor:/ensemble/resolver))
            (def other (Handle third-did actor:/ensemble/resolver))
            (AddressBook-set-static-host-registration! book peer-did (static-record peer-did))
            (AddressBook-set-static-host-registration! book third-did (static-record third-did))
            (def resolver
              (new-resolver
               (AddressBook (gated-address-book book: book entered: entered release: release))
               (ResolverConfig address-book-limits: limits static-answer-lifetime: 60
                               rpc-timeout: 4 maximum-query-duration: 4)))
            (def first #f)
            (def waiting #f)
            (unwind-protect
              (begin
                (set! first (spawn! (Resolver-add-upstream! resolver upstream)))
                (def admission (channel-get entered 2 'admission-timeout))
                (check (car admission) => 'lookup)
                (set! waiting
                  (spawn! (with-catch values
                                      (lambda () (Resolver-add-upstream! resolver other)))))
                (wait-for-response-count resolver 2)
                (check (ping-actor (Resolver-peer resolver)) => 'OK)
                (check (shutdown-actor (Resolver-peer resolver)) => 'shutdown)
                (check (thread-dead? (LocalActor-thread (Resolver-peer resolver))) => #f)
                (channel-put release 'release)
                (check (thread-join!/error first 2) => #t)
                (check (thread-join!/error waiting 2) ? actor-error?)
                (Resolver-close resolver)
                (check (list-ref (resolver-test-snapshot resolver) 2) => [upstream])
                (wait-for-response-count resolver 0)
                (check (channel-try-get entered 'empty) => 'empty))
              (begin
                (channel-try-put release 'release)
                (Resolver-close resolver)
                (when first (thread-join!/error first 3))
                (when waiting (thread-join!/error waiting 3)))))))

       (test-case "close is idempotent and leaves borrowed resources usable"
         (with-fixture
          (lambda (book host)
            (def resolver (new-resolver book config))
            (Resolver-close resolver)
            (Resolver-close resolver)
            (check-exception (Resolver-upstreams resolver) Closed?)
            (check (AddressBook-host-addresses book local-did) => [])
            (check (ActorHost-lookup (ActorHost host) actor:/ensemble/resolver)
                   ? LocalActor?)))))))
  (else
   (import :std/test)
   (export resolver-test)
   (def resolver-test
     (test-suite "resolver actor core"))))
