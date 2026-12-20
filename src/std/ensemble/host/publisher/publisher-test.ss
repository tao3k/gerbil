;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public actor interactions, ownership, and storage failure regressions
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          (only-in :std/io/interface Closer)
          :std/actor
          :std/sync/channel
          :std/sync/threads
          :std/time/time
          :std/net/address/types
          :std/ensemble/address
          :std/ensemble/host/addrbook
          :std/ensemble/host/addrbook/codec
          ../resolver/interface
          ../resolver/proto
          ../resolver/test-support
          ./interface
          ./publisher)
  (export publisher-test)

  (def local-did (normalize-host-did "did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLA"))
  (def registry-did (normalize-host-did "did:key:z6MkhaXgBZDvotDkL5257faiztiGiC2QtKLGpbnnEGta2doK"))
  (def other-did (normalize-host-did "did:key:z6MkiTBz6QnqP7QV7xZ2d4VgU3RzQmBzPbLRP7oUqVfYJwG3"))
  (def registry (Handle registry-did actor:/ensemble/resolver))
  (def announced-address (ScopedAddress "vpn.example" (DNSAddress "announced.example" 443)))
  (def wire-config (ResolverConfig))

  ;; A send boundary, not a replacement publisher: the real actor RPC runs in
  ;; its real worker, and replies are delivered to that worker's LocalActor.
  (defclass publication-host
    ((base          : ActorHost)
     (requests      : Channel := (make-channel 128))
     (reply-refused : Channel := (make-channel 8))
     (failure       : :t := #f))
    final: #t)

  (implement ActorHost publication-host
    (name (lambda (self) (self.base.name)))
    (register! (lambda (self . names) (apply ActorHost-register! self.base names)))
    (lookup (lambda (self name) (self.base.lookup name)))
    (actors (lambda (self) (self.base.actors)))
    (send!
     (lambda (self (envelope : Envelope))
       (when self.failure (raise self.failure))
       (if (!RegisterHost? envelope.message)
         (channel-put self.requests envelope)
         (begin
           (channel-put self.reply-refused envelope)
           (raise-io-closed publication-host "reply route closed"))))))

  ;; Gate the real book's write boundary without copying or rewriting production
  ;; source. Faults are consumed once; teardown releases gates before joining.
  (defclass publication-book
    ((base    : AddressBook)
     (gate?   : :boolean := #f)
     (entered : Channel := (make-channel 8))
     (release : Channel := (make-channel 8))
     (failure : :t := #f))
    final: #t)

  (implement
   (Closer
    (publication-book
     (close (lambda (self) (self.base.close)))))
   (AddressBook
    (publication-book
     (host-addresses (lambda (self host) (self.base.host-addresses host)))
     (name-hosts
      (lambda (self alias limit: limit
                          dynamic-only: dynamic?
                          effective: effective?)
        (self.base.name-hosts alias limit: limit dynamic-only: dynamic? effective: effective?)))
     (update-host-registration!
      (lambda (self record)
        (when self.gate?
          (set! self.gate? #f)
          (channel-put self.entered record)
          (channel-get self.release))
        (when self.failure
          (let (failure self.failure)
            (set! self.failure #f)
            (raise failure)))
        (self.base.update-host-registration! record)))
     (set-static-host-registration! (lambda (self host record) (self.base.set-static-host-registration! host record)))
     (limits (lambda (self) (self.base.limits))))))

  ;; Channel timed waits are unavailable in this checkout. Bound observations
  ;; without interrupting actors or changing their clocks and RPC deadlines.
  (def (observe (channel : Channel))
    => :t
    (let (deadline (+ (##current-time-point) 5))
      (let loop ()
        (or (channel-try-get channel #f)
            (if (> (##current-time-point) deadline)
              (error "publisher observation timed out")
              (begin (thread-sleep! .01) (loop)))))))

  (defcall-actor (publisher-rpc (publisher : Publisher)
                               (message : :t))
    (->> (publisher.peer) message proto:/ensemble/publisher/control timeout: 2))

  (def (publisher-fence (publisher : Publisher))
    => :void
    (publisher-rpc publisher (!GetPublication))
    (publisher-rpc publisher (!GetPublication))
    (void))

  (def (with-publisher (thunk : :procedure)
                       config: (config : PublisherConfig := (PublisherConfig rpc-timeout: 1
                                                                            retry-delay-initial: .05))
                       gated: (gated? : :boolean := #f)
                       failure: (failure : :t := #f)
                       send-failure: (send-failure : :t := #f))
    => :void
    (thread-join!/error
     (spawn/name 'publisher-test
       (lambda ()
         (using ((book (publication-book base: (new-address-book ":memory:")
                                        gate?: gated? failure: failure) :- publication-book)
                 (host (publication-host base: (ActorHost (new-recording-actor-host local-did))
                                         failure: send-failure) :- publication-host))
           (let (publisher #f)
             (unwind-protect
               (begin
                 (book.base.set-static-host-registration!
                  registry-did
                  (HostRegistration host: registry-did addresses: [(DNSAddress "registry.example" 443)]
                                    aliases: ["bootstrap-registry"]))
                 (parameterize ((current-actor-host (ActorHost host)))
                   (set! publisher (new-publisher (AddressBook book) config
                                                 [announced-address] ["service"] [registry]))
                   (thunk publisher book host)))
               (begin
                 (channel-close book.release)
                 (unwind-protect!
                   (when publisher
                     ;; Tests injecting an owner failure check its exact value.
                     (if (or failure send-failure)
                       (with-catch void (lambda () (Publisher-close publisher)))
                       (Publisher-close publisher)))
                   (book.base.close)))))))))
    (void))

  (def (submitted-record (envelope : Envelope))
    => HostRegistration
    (wire->host-registration (!RegisterHost-registration envelope.message) wire-config))

  (def (receipt! (request : Envelope)
                 (message : :t)
                 source: (source : Handle := registry))
    => :void
    (send-message!
     (Envelope source: source dest: request.source message: message
               protocol: (Continue-protocol request.continue) expire: request.expire)))

  (def (accept! (request : Envelope))
    => :void
    (receipt! request (!OK (!RegisterResult status: resolver-registration-accepted
                                           registration: (!RegisterHost-registration request.message)))))

  (def (complete! (publisher : Publisher)
                  (request : Envelope))
    => :void
    (thread-join!/error (LocalActor-thread request.source) 3)
    ;; Worker sends completion before exiting; this fences the owner's reaction.
    (publisher-fence publisher))

  (def publisher-test
    (test-suite "Host publisher"
      (test-case "Timing defaults and cross-field validation"
        (let (config (normalize-publisher-config (PublisherConfig) (AddressBookLimits)))
          (check (PublisherConfig-publication-interval config) => 600)
          (check (PublisherConfig-registration-ttl config) => 3600)
          (check (PublisherConfig-publication-jitter config) => .1))
        (for-each
         (lambda (config)
           (check-exception (normalize-publisher-config config (AddressBookLimits)) ContractViolation?))
         [(PublisherConfig publication-interval: 0)
          (PublisherConfig publication-jitter: 1)
          (PublisherConfig registration-ttl: 660)
          (PublisherConfig registration-ttl: 3601)
          (PublisherConfig retry-delay-initial: 61)
          (PublisherConfig maximum-registries: 0)]))

      (test-case "Startup persists snapshot; accepted receipt stops retries"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (check (eq? (interface-instance-object (Closer publisher))
                       (interface-instance-object publisher)) => #t)
           (using (request (observe host.requests) :- Envelope)
             (let (record (submitted-record request))
               (check (HostRegistration-aliases record) => ["service"])
               (check (HostRegistration-addresses record) => [announced-address])
               (check (- (HostRegistration-expire record) (HostRegistration-issued-at record)) => 3600)
               (check (host-registration-semantic=? record (car (book.base.host-addresses local-did))) => #t))
             (check (eq? (LocalActor-thread request.source) (LocalActor-thread (publisher.peer))) => #f)
             (accept! request)
             (complete! publisher request)
             (thread-sleep! .15)
             (check (channel-try-get host.requests #f) => #f)))))

      (test-case "a second registry receives the announcement while the first receipt is pending"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (first (observe host.requests) :- Envelope)
             (let (other (Handle other-did actor:/ensemble/resolver))
               (book.base.set-static-host-registration!
                other-did (HostRegistration host: other-did addresses: [announced-address]))
               (publisher-rpc publisher (!SetRegistries registries: [registry other]))
               (using (second (observe host.requests) :- Envelope)
                 (check second.dest => other)
                 (check (eq? first.message second.message) => #t)
                 (receipt! second (!OK (!RegisterResult status: resolver-registration-accepted
                                                        registration: (!RegisterHost-registration second.message)))
                           source: other)
                 (complete! publisher second)
                 (accept! first)
                 (complete! publisher first)))))
         config: (PublisherConfig rpc-timeout: 5)))

      (test-case "RPC timeout retries the same encoded snapshot and finite lease"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using ((first (observe host.requests) :- Envelope)
                   (next (observe host.requests) :- Envelope))
             (check (thread-dead? (LocalActor-thread first.source)) => #t)
             (check (eq? first.message next.message) => #t)
             (check (host-registration-semantic=? (submitted-record first) (submitted-record next)) => #t)
             (accept! next)
             (complete! publisher next)))))

      (test-case "Wrong registry and malformed accepted receipts cannot settle publication"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (first (observe host.requests) :- Envelope)
             (receipt! first (!OK (!RegisterResult status: resolver-registration-accepted
                                                   registration: (!RegisterHost-registration first.message)))
                       source: (Handle other-did "/response"))
             (using (second (observe host.requests) :- Envelope)
               (receipt! second (!OK 'invalid-registration))
               (using (third (observe host.requests) :- Envelope)
                 (check (eq? first.message third.message) => #t)
                 (accept! third)
                 (complete! publisher third)))))))

      (test-case "Registry addresses update while a worker waits; aliases survive and routes clear"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (request (observe host.requests) :- Envelope)
             (let* ((blob (encode-host-address (DNSAddress "replacement.example" 8443)))
                    (reply (publisher-rpc publisher (!SetRegistryAddresses registry: registry addresses: [blob]))))
               (check (!RegistryAddressesResult-addresses reply) => [blob])
               (check (HostRegistration-aliases (car (book.base.host-addresses registry-did))) => ["bootstrap-registry"])
               (check (!RegistryAddressesResult-addresses
                       (publisher-rpc publisher (!GetRegistryAddresses registry: registry))) => [blob])
               (publisher-rpc publisher (!SetRegistryAddresses registry: registry addresses: []))
               (check (book.base.host-addresses registry-did) => []))
             (accept! request)
             (complete! publisher request)))))

      (test-case "Replacement announcement ignores an old attempt result; disable sends no withdrawal"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (old (observe host.requests) :- Envelope)
             (publisher-rpc publisher
                            (!SetAnnouncement addresses: [(encode-host-address announced-address)] aliases: ["replacement"]))
             (accept! old)
             (using (next (observe host.requests) :- Envelope)
               (check (HostRegistration-aliases (submitted-record next)) => ["replacement"])
               (check (> (HostRegistration-issued-at (submitted-record next))
                         (HostRegistration-issued-at (submitted-record old))) => #t)
               (publisher-rpc publisher (!SetAnnouncement addresses: []))
               (accept! next)
               (complete! publisher next)
               (thread-sleep! .15)
               (check (channel-try-get host.requests #f) => #f))))))

      (test-case "Remove and re-add retains worker ownership and rejects old membership result"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (old (observe host.requests) :- Envelope)
             (publisher-rpc publisher (!SetRegistries registries: []))
             (publisher-rpc publisher (!SetRegistries registries: [registry]))
             (publisher-fence publisher)
             (check (channel-try-get host.requests #f) => #f)
             (accept! old)
             (using (next (observe host.requests) :- Envelope)
               (check (thread-dead? (LocalActor-thread old.source)) => #t)
               (accept! next)
               (complete! publisher next))))))

      (test-case "Retired attempts count against worker capacity during membership churn"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (old (observe host.requests) :- Envelope)
             (let (replacement (Handle registry-did "/other-registry"))
               (publisher-rpc publisher (!SetRegistries registries: [replacement]))
               (publisher-fence publisher)
               (check (channel-try-get host.requests #f) => #f)
               (accept! old)
               (using (next (observe host.requests) :- Envelope)
                 (check next.dest => replacement)
                 (accept! next)
                 (complete! publisher next)))))
         config: (PublisherConfig maximum-registries: 1 rpc-timeout: 2)))

      (test-case "Stale receipt is an ordering hint, not cached data or future issuance"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (old (observe host.requests) :- Envelope)
             (let* ((issued (+ (current-time-seconds) 2))
                    (hint (HostRegistration host: local-did addresses: [announced-address]
                                            aliases: ["other-instance"] issued-at: issued expire: (+ issued 3600))))
               (receipt! old (!OK (!RegisterResult status: resolver-registration-stale
                                                   registration: (host-registration->wire hint wire-config))))
               (complete! publisher old)
               (check (HostRegistration-aliases (car (book.base.host-addresses local-did))) => ["service"])
               (check (channel-try-get host.requests #f) => #f)
               (using (next (observe host.requests) :- Envelope)
                 (check (> (HostRegistration-issued-at (submitted-record next)) issued) => #t)
                 (check (<= (HostRegistration-issued-at (submitted-record next)) (current-time-seconds)) => #t)
                 (accept! next)
                 (complete! publisher next)))))))

      (test-case "Refresh produces a newer registration without extending the prior lease"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (old (observe host.requests) :- Envelope)
             (accept! old)
             (complete! publisher old)
             (using (next (observe host.requests) :- Envelope)
               (check (> (HostRegistration-issued-at (submitted-record next))
                         (HostRegistration-issued-at (submitted-record old))) => #t)
               (accept! next)
               (complete! publisher next))))
         config: (PublisherConfig publication-interval: 1 publication-jitter: 0 rpc-timeout: .1)))

      (test-case "Storage delay cannot consume a newly started RPC deadline"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (observe book.entered)
           (thread-sleep! 1.2)
           (channel-put book.release #t)
           (using (request (observe host.requests) :- Envelope)
             (check (> request.expire (##current-time-point)) => #t)
             (accept! request)
             (complete! publisher request)))
         gated: #t config: (PublisherConfig rpc-timeout: .1)))

      (test-case "Storage timeout backoff starts after the failed operation finishes"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (observe book.entered)
           (thread-sleep! 1.2)
           (let (released (##current-time-point))
             (channel-put book.release #t)
             (using (request (observe host.requests) :- Envelope)
               ;; Retry jitter is in [base/2, base]. The stalled write must not
               ;; consume that backoff and trigger an immediate retry.
               (check (>= (- (##current-time-point) released) .2) => #t)
               (accept! request)
               (complete! publisher request)
               (publisher.close))))
         gated: #t failure: (Timeout "storage timeout")
         config: (PublisherConfig rpc-timeout: 1 retry-delay-initial: .4)))

      (test-case "Unexpected subactor failure propagates through owner close"
        (let (failure (Error "unexpected send failure"))
          (with-publisher
           (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
             (thread-join!/error (LocalActor-thread (publisher.peer)) 3)
             (check-eq? (with-catch identity (lambda () (publisher.close) 'unexpected)) failure))
           send-failure: failure)))

      (test-case "Permanent storage failure is retained for close"
        (let (failure (Closed "retired book"))
          (with-publisher
           (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
             (thread-join!/error (LocalActor-thread (publisher.peer)) 3)
             (check-eq? (with-catch identity (lambda () (publisher.close) 'unexpected)) failure)
             (check (channel-try-get host.requests #f) => #f))
           failure: failure)))

      (test-case "Standard shutdown acknowledges promptly and joins pending subactors"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (request (observe host.requests) :- Envelope)
             (shutdown-actor (publisher.peer))
             (check (thread-dead? (LocalActor-thread (publisher.peer))) => #f)
             (accept! request)
             (publisher.close)
             (check (thread-dead? (LocalActor-thread request.source)) => #t)
             (check (thread-dead? (LocalActor-thread (publisher.peer))) => #t)
             (check (pair? (book.base.host-addresses local-did)) => #t)))
         config: (PublisherConfig rpc-timeout: 3)))

      (test-case "Failed control acknowledgement cannot prevent shutdown"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (request (observe host.requests) :- Envelope)
             (send-message!
              (Envelope source: registry dest: (publisher.peer) message: (!Shutdown)
                        protocol: proto:/actor/control continue: (Continue protocol: "/test/reply")))
             (observe host.reply-refused)
             (accept! request)
             (publisher.close)
             (check (thread-dead? (LocalActor-thread request.source)) => #t)))))

      (test-case "Failed configuration reply leaves the actor available"
        (with-publisher
         (lambda ((publisher : Publisher) (book : publication-book) (host : publication-host))
           (using (request (observe host.requests) :- Envelope)
             (send-message!
              (Envelope source: registry dest: (publisher.peer) message: (!GetPublication)
                        protocol: proto:/ensemble/publisher/control continue: (Continue protocol: "/test/reply")))
             (observe host.reply-refused)
             (check (!PublicationState? (publisher-rpc publisher (!GetPublication))) => #t)
             (accept! request)
             (complete! publisher request))))))))
 (else))
