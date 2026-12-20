;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Bounded downstream resolver queries and delegated reply fixtures
(import :std/build-config)
(cond-expand
  (config-have-sqlite
   (import :std/test
           :std/error
           :std/interface
           (only-in :std/io/interface Closer)
           :std/log
           (only-in :std/log/system system-log-lovel)
           (only-in :std/list/walist walist->list)
           :std/time/time
           :std/time/precise
           :std/sync/channel
           :std/sync/threads
           :std/actor
           :std/net/address/types
           :std/ensemble/host/addrbook/interface
           :std/ensemble/host/addrbook/codec
           (only-in :std/ensemble/host/addrbook/db
                    new-address-book address-book-db address-book-db-cleanup-at!)
           ./interface
           ./proto
           ./resolver)
   (export lookup-test)

   (def caller-did
     (normalize-host-did "did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLA"))
   (def registry-did
     (normalize-host-did "did:key:z6MkhaXgBZDvotDkL5257faiztiGiC2QtKLGpbnnEGta2doK"))
   (def delegate-did
     (normalize-host-did "did:key:z6MkiTBz6QnqP7QV7xZ2d4VgU3RzQmBzPbLRP7oUqVfYJwG3"))
   (def secondary-did
     (normalize-host-did "did:key:z6MkhaXgBZDvotDkL5257faiztiGiC2QtKLGpbnnEGta2doJ"))
   (def lookup-limits
     (AddressBookLimits maximum-lifetime: 120 default-name-limit: 2 maximum-name-limit: 4))

   (defclass (lookup-log-sink BasicLogger) ((records : Channel)) final: #t)
   (defmethod {log lookup-log-sink}
     (lambda ((self : lookup-log-sink) (entry : Record))
       (when (string=? entry.source "/ensemble/host/resolver")
         (channel-try-put self.records entry))
       (void))
     interface: Logger)
   (defmethod {start! lookup-log-sink} void interface: LogSink)
   (defmethod {stop! lookup-log-sink} void interface: LogSink)
   (@implement Logger lookup-log-sink)
   (@implement LogSink lookup-log-sink)

   ;; The logging API retains sinks; keep this bounded sink silent between runs.
   (def lookup-log-capture
     (lookup-log-sink name: "/ensemble/host/resolver/lookup-test"
                      level: (fx1- CRITICAL) records: (make-channel 32)))

   ;; Trusted-local authorization model, NOT UCAN verification. Grants bind the
   ;; continuation and recipient; delegation adds a presenter, not a forged source.
   (defclass lookup-grant
     ((protocol : :string) (target : Handle) (expire : :integer) (holders : :list))
     final: #t)
   (defclass lookup-network
     ((mutex : :mutex) (routes : :list) (grants : :list)
      (queries : Channel) (replies : Channel)
      (hold-queries? : :boolean) (send-failure : :symbol)
      (failure-dest :? Handle))
     final: #t)
   (defclass lookup-host
     ((network : lookup-network) (name : :string))
     final: #t)

   (def (lookup-route! (network : lookup-network)
                       (envelope : Envelope))
     => :void
     ;; Caller holds network.mutex. Delivery never waits on a test gate.
     (let (entry (assoc envelope.dest network.routes))
       (unless entry (raise-io-error lookup-route! "unknown destination" envelope.dest))
       (using (peer (cdr entry) :- LocalActor)
         (thread-send peer.thread envelope))))

   (def (lookup-register! (self : lookup-host) . names)
     => Handle
     (using (network self.network :- lookup-network)
       (do-with-lock network.mutex
         (for-each
          (lambda ((name : :string))
            (cond
             ((assoc (Handle self.name name) network.routes)
              => (lambda (entry)
                   (let (thread (LocalActor-thread (cdr entry)))
                     (unless (or (eq? thread (current-thread)) (thread-dead? thread))
                       (raise-bad-argument lookup-register! "actor name already registered" name)))))))
          names)
         (let (canonical (actor-local-name))
           (for-each
            (lambda ((name :- :string))
              (let (handle (Handle self.name name))
                (set! network.routes
                  (cons (cons handle (actor-local-peer))
                        (filter (lambda (entry) (not (equal? (car entry) handle)))
                                network.routes)))))
            (cons canonical names))
           (Handle self.name canonical)))))

   (def (lookup-send! (self : lookup-host)
                      (envelope : Envelope))
     => :void
     (using (network self.network :- lookup-network)
       (do-with-lock network.mutex
         (let* ((source (Handle self.name (actor-local-name)))
                (query? (string=? envelope.protocol proto:/ensemble/resolver)))
           (when (and query?
                      (or (not network.failure-dest)
                          (equal? envelope.dest network.failure-dest)))
             (case network.send-failure
               ((io) (raise-io-error lookup-send! "admission refused"))
               ((closed) (raise-io-closed lookup-send! "transport closed"))
               ((timeout) (raise-timeout lookup-send! "admission timeout"))
               ((false) (raise #f))))
           (unless (assoc source network.routes)
             (when (fx>= (length network.routes) 128)
               (raise-io-error lookup-send! "route capacity"))
             (set! network.routes (cons (cons source (actor-local-peer)) network.routes)))
           (let (continuation envelope.continue)
             (if query?
               (using ((dest envelope.dest : Handle)
                       (reply envelope.continue : Continue))
                 (when (fx>= (length network.grants) 128)
                   (raise-io-error lookup-send! "grant capacity"))
                 (let (grant (lookup-grant protocol: reply.protocol target: source
                                           expire: envelope.expire holders: [dest.host]))
                   (set! network.grants (cons grant network.grants))
                   (set! continuation (Continue protocol: reply.protocol auth: grant))))
               (using (auth envelope.auth : Auth)
                 (using (grant auth.auth : lookup-grant)
                   (unless (and (memq grant network.grants)
                                (member self.name grant.holders)
                                (string=? envelope.protocol grant.protocol)
                                (equal? envelope.dest grant.target)
                                (> grant.expire (current-time-seconds))
                                envelope.expire (<= envelope.expire grant.expire))
                     (raise-bad-argument lookup-send! "interaction reply authority")))))
             (let (wire (Envelope source: source dest: envelope.dest message: envelope.message
                                  protocol: envelope.protocol continue: continuation
                                  expire: envelope.expire auth: envelope.auth))
               (unless (channel-try-put (if query? network.queries network.replies) wire)
                 (raise-io-error lookup-send! "observation capacity"))
               (unless (and query? network.hold-queries?)
                 (lookup-route! network wire))))))))

   (implement ActorHost lookup-host
     (name (lambda (self) self.name))
     (register! lookup-register!)
     (lookup
      (lambda (self name)
        (using (network self.network :- lookup-network)
          (do-with-lock network.mutex
            (let (entry (assoc (Handle self.name name) network.routes))
              (and entry (cdr entry)))))))
     (actors
      (lambda (self)
        (using (network self.network :- lookup-network)
          (do-with-lock network.mutex : :list (map cdr network.routes)))))
     (send! lookup-send!))

   (def (lookup-delegate! (network : lookup-network)
                          (grant : lookup-grant)
                          (from : :string)
                          (to : :string))
     => :void
     (do-with-lock network.mutex
       (unless (and (memq grant network.grants) (member from grant.holders))
         (raise-bad-argument lookup-delegate! "holder of registered reply grant"))
       (set! grant.holders (cons to grant.holders))))

   ;; Book faults/gates occur inside acceptance, never inside Host.send!.
   (defclass lookup-book
     ((book : AddressBook) (mutex : :mutex) (updates : :fixnum)
      (gate-at : :fixnum) (fail-at : :fixnum) (failure : :symbol)
      (gate-host :? :string) (advertise-host :? :string)
      (advertise-record :? HostRegistration)
      (entered : Channel) (release : Channel))
     final: #t)

   (def (lookup-book-update! (self : lookup-book)
                             (record : HostRegistration))
     => HostRegistration
     (let (count (do-with-lock self.mutex
                   (set! self.updates (fx+ self.updates 1))
                   self.updates))
       (when (fx= count self.gate-at)
         (unless (channel-try-put self.entered record)
           (error "book gate observation full"))
         (unless (eq? (channel-get self.release 5 'timeout) 'release)
           (error "book gate timed out")))
       (when (fx= count self.fail-at)
         (case self.failure
           ((io) (raise-io-error lookup-book-update! "injected write failure"))
           ((closed) (raise-io-closed lookup-book-update! "injected closure"))
           ((false) (raise #f))))
       (AddressBook-update-host-registration! self.book record)))

   (implement
    (Closer
     (lookup-book
      (close (lambda (self) (AddressBook-close self.book)))))
    (AddressBook
     (lookup-book
      (limits (lambda (self) (AddressBook-limits self.book)))
      (host-addresses
       (lambda (self host)
         (let ((records (AddressBook-host-addresses self.book host))
               (gate? #f)
               (advertise #f))
           (do-with-lock self.mutex
             (when (and self.gate-host (string=? self.gate-host host))
               (set! self.gate-host #f)
               (set! gate? #t))
             (when (and self.advertise-host self.advertise-record
                        (string=? self.advertise-host host))
               (set! advertise self.advertise-record)
               (set! self.advertise-host #f)
               (set! self.advertise-record #f)))
           (when gate?
             (unless (channel-try-put self.entered host) (error "read gate observation full"))
             (unless (eq? (channel-get self.release 5 'timeout) 'release)
               (error "read gate timed out")))
           (if advertise [advertise] records))))
      (name-hosts
       (lambda (self alias limit: limit dynamic-only: dynamic-only? effective: effective?)
         (self.book.name-hosts alias limit: limit dynamic-only: dynamic-only? effective: effective?)))
      (update-host-registration! lookup-book-update!)
      (set-static-host-registration!
       (lambda (self host record) (AddressBook-set-static-host-registration! self.book host record))))))

   (defclass lookup-fixture
     ((network : lookup-network) (host : lookup-host) (remote-host : lookup-host)
      (secondary-host : lookup-host) (delegate-host : lookup-host) (book : lookup-book)
      (remote-book : AddressBook) (secondary-book : AddressBook)
      (resolver :? Resolver) (remote :? Resolver) (secondary :? Resolver)
      (callers : :list) (config : ResolverConfig))
     final: #t)

   (def (lookup-record (host : :string)
                       (aliases : :list := ["service"])
                       (issued : :integer := (current-time-seconds)))
     => HostRegistration
     (HostRegistration host: host addresses: [(DNSAddress "service.example" 443)]
                       aliases: aliases issued-at: issued expire: (+ issued 60)))

   (def (lookup-wait-responses! (resolver : Resolver)
                                (expected : :fixnum := 0))
     => :void
     (let ((raw (interface-instance-object resolver))
           (deadline (+ (##current-time-point) 5)))
       (let loop ()
         (unless (do-with-lock (slot-ref raw 'mutex)
                   (fx= (length (filter (lambda (worker) (not (thread-dead? worker)))
                                        (slot-ref raw 'workers))) expected))
           (when (>= (##current-time-point) deadline) (error "lookup response count timeout" expected))
           (thread-sleep! .001)
           (loop)))))

   (def (lookup-cleanup! (fixture : lookup-fixture))
     => :void
     (let ((failed? #f) (failure #f))
       (for-each
         (lambda (cleanup)
           (with-catch
            (lambda (e) (unless failed? (set! failed? #t) (set! failure e)))
            cleanup))
         [(lambda () (channel-try-put fixture.book.release 'release))
          (lambda () (when fixture.resolver (Resolver-close fixture.resolver)))
          (lambda () (when fixture.remote (Resolver-close fixture.remote)))
          (lambda () (when fixture.secondary (Resolver-close fixture.secondary)))
          (lambda ()
            (for-each (lambda (thread) (ignore-errors (thread-join!/error thread 5)))
                      fixture.callers))
          (lambda () (when fixture.resolver (lookup-wait-responses! fixture.resolver)))
          (lambda () (when fixture.remote (lookup-wait-responses! fixture.remote)))
          (lambda () (when fixture.secondary (lookup-wait-responses! fixture.secondary)))
          (lambda () (AddressBook-close fixture.remote-book))
          (lambda () (AddressBook-close fixture.secondary-book))])
       (when failed? (raise failure))))

   (def (with-lookup-fixture (body : :procedure)
                             rpc-timeout: (rpc-timeout : :real := .5)
                             maximum-query-duration: (maximum-query-duration : :real := 6)
                             capacity: (capacity : :fixnum := 8))
     => :t
     (let* ((network (lookup-network mutex: (make-mutex 'lookup-network) routes: [] grants: []
                                     queries: (make-channel 128) replies: (make-channel 128)
                                     hold-queries?: #f send-failure: 'none failure-dest: #f))
            (book (new-address-book ":memory:" lookup-limits cleanup-interval: 1000)))
       (unwind-protect
         (let* ((remote-book (new-address-book ":memory:" lookup-limits cleanup-interval: 1000))
                (secondary-book (new-address-book ":memory:" lookup-limits cleanup-interval: 1000))
                (controlled (lookup-book book: book mutex: (make-mutex 'lookup-book) updates: 0
                                         gate-at: 0 gate-host: #f fail-at: 0 failure: 'none
                                         advertise-host: #f advertise-record: #f
                                         entered: (make-channel 1) release: (make-channel 1)))
                (config (ResolverConfig address-book-limits: lookup-limits
                                        static-answer-lifetime: 60 rpc-timeout: rpc-timeout
                                        maximum-query-duration: maximum-query-duration
                                        maximum-response-workers: capacity))
                (fixture (lookup-fixture network: network book: controlled remote-book: remote-book
                                         secondary-book: secondary-book
                                         host: (lookup-host network: network name: caller-did)
                                         remote-host: (lookup-host network: network name: registry-did)
                                         secondary-host: (lookup-host network: network name: secondary-did)
                                         delegate-host: (lookup-host network: network name: delegate-did)
                                         resolver: #f remote: #f secondary: #f
                                         callers: [] config: config)))
           (using ((fixture :- lookup-fixture) (controlled :- lookup-book))
             (unwind-protect
               (begin
                 (AddressBook-set-static-host-registration!
                  book registry-did
                  (HostRegistration host: registry-did addresses: [(DNSAddress "registry.example" 443)]))
                 (AddressBook-set-static-host-registration!
                  book secondary-did
                  (HostRegistration host: secondary-did
                                    addresses: [(DNSAddress "secondary.example" 443)]))
                 (set! fixture.remote
                   (parameterize ((current-actor-host fixture.remote-host))
                     ;; Different lease lengths make accidental cache renewal
                     ;; detectable without sleeping for an issuance tick.
                     (new-resolver remote-book
                                   (ResolverConfig address-book-limits: lookup-limits
                                                   static-answer-lifetime: 30 rpc-timeout: rpc-timeout
                                                   maximum-query-duration: 6
                                                   maximum-response-workers: capacity))))
                 (set! fixture.secondary
                   (parameterize ((current-actor-host fixture.secondary-host))
                     (new-resolver secondary-book
                                   (ResolverConfig address-book-limits: lookup-limits
                                                   static-answer-lifetime: 30
                                                   rpc-timeout: rpc-timeout
                                                   maximum-query-duration: 6
                                                   maximum-response-workers: capacity))))
                 (set! fixture.resolver
                   (parameterize ((current-actor-host fixture.host))
                     (new-resolver (AddressBook controlled) config
                                   upstreams: [(Resolver-handle fixture.remote)])))
                 (body fixture))
               (lookup-cleanup! fixture))))
         (AddressBook-close book))))

   (def (lookup-query (host? : :boolean := #t)
                      query-id: (query-id : :string := "lookup")
                      refresh: (refresh? : :boolean := #f)
                      hops: (hops : :fixnum := 4)
                      budget: (budget : :fixnum := 8)
                      trace: (trace : :list := [])
                      limit: (limit : :fixnum := 2))
     => :t
     (if host?
       (!ResolveHost query-id: query-id host: delegate-did trace: trace hops: hops
                     budget: budget limit: 1 refresh?: refresh?)
       (!ResolveName query-id: query-id alias: "service" trace: trace hops: hops
                     budget: budget limit: limit refresh?: refresh?)))

   (def (lookup-spawn! (fixture : lookup-fixture)
                       (body : :procedure))
     => :thread
     (let (thread
           (parameterize ((current-actor-host fixture.host))
             (spawn/name 'lookup-caller body)))
       (set! fixture.callers (cons thread fixture.callers))
       thread))

   (def (lookup-start! (fixture : lookup-fixture)
                       (request : :t)
                       (expire :? :integer := #f))
     => :thread
     (lookup-spawn! fixture
                    (lambda ()
                      (->> (Resolver-peer fixture.resolver) request proto:/ensemble/resolver
                           timeout: 4 expire: expire))))

   (def (lookup-start-remote! (fixture : lookup-fixture)
                              (host    : lookup-host)
                              (request : :t)
                              (expire  : :integer))
     => :thread
     (let (thread
           (parameterize ((current-actor-host host))
             (spawn/name 'lookup-remote-caller
               (lambda ()
                 (->> (Resolver-handle fixture.resolver) request proto:/ensemble/resolver
                      timeout: 4 expire: expire)))))
       (set! fixture.callers (cons thread fixture.callers))
       thread))

   (def (lookup-next-query (fixture : lookup-fixture))
     => Envelope
     (using (network fixture.network :- lookup-network)
       (let (query (channel-get network.queries 2 'timeout))
         (unless (Envelope? query) (error "expected downstream query" query))
         query)))

   (def (lookup-answer (fixture : lookup-fixture)
                       (records : :list)
                       (status : :fixnum := resolver-result-found)
                       (query-id : :string := "lookup"))
     => !OK
     (!OK (!ResolveResult query-id: query-id status: status
                          registrations: (map (lambda (record)
                                                (host-registration->wire record fixture.config))
                                              records))))

   (def (lookup-reply! (host : lookup-host)
                       (query : Envelope)
                       (message : :t))
     => :void
     (using (reply query.continue : Continue)
       (lookup-send! host
                     (Envelope source: (actor-local-peer) dest: query.source message: message
                               protocol: reply.protocol expire: query.expire
                               auth: (Auth auth: reply.auth)))))

   (def (lookup-status (result : !OK))
     => :fixnum
     (using (value result.value : !ResolveResult) value.status))

   ;; Deliberate trusted-process mailbox injection for receive-loop tests. This
   ;; bypasses the fixture ingress gate and is not evidence of remote authority.
   (def (lookup-inject! (f : lookup-fixture)
                        (query : Envelope)
                        (message : :t)
                        (protocol : :string))
     => :void
     (using (network f.network :- lookup-network)
       (do-with-lock network.mutex
         (lookup-route!
          network (Envelope source: (actor-local-peer) dest: query.source message: message
                            protocol: protocol expire: (+ (current-time-seconds) 4))))))

   (def lookup-test
     (test-suite "resolver downstream lookup"
       (test-case "query diagnostics identify host and name hotspots without answer payloads"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (AddressBook-update-host-registration! f.book.book (lookup-record delegate-did))
            (using (sink lookup-log-capture :- lookup-log-sink)
              (let ((system-level (system-log-lovel))
                    (source-level (Logger-level (get-logger "/ensemble/host/resolver" DEBUG))))
                (add-system-sink! (LogSink sink))
                (unwind-protect
                  (begin
                    (while (channel-try-get sink.records) (void))
                    (set-system-log-level! DEBUG)
                    (set-source-log-level! "/ensemble/host/resolver" DEBUG)
                    (set-sink-log-level! sink.name DEBUG)
                    (for-each
                      (lambda (host?)
                        (check (lookup-status
                                (thread-join!/error (lookup-start! f (lookup-query host?)) 3))
                               => resolver-result-found)
                        (def worker #f)
                        (for-each
                          (lambda (message)
                            (using (entry (channel-get sink.records 3 'timeout) : Record)
                              (def fields (walist->list entry.data))
                              (check entry.msg => message)
                              (check entry.level => DEBUG)
                              (check (cdr (assq query-id: fields)) => "lookup")
                              (check (cdr (assq host: fields)) => (and host? delegate-did))
                              (check (cdr (assq name: fields)) => (and (not host?) "service"))
                              (if worker
                                (check (cdr (assq worker: fields)) => worker)
                                (set! worker (cdr (assq worker: fields))))
                              (for-each (lambda (key) (check (assq key fields) => #f))
                                        [auth: continue: registrations: addresses:])
                              (when (string=? message "resolver query completed")
                                (check (cdr (assq status: fields)) => resolver-result-found)
                                (check (cdr (assq records: fields)) => 1))))
                          ["resolver query started" "resolver query lookup"
                           "resolver query completed"]))
                      '(#t #f)))
                  (begin
                    (set-sink-log-level! sink.name (fx1- CRITICAL))
                    (set-source-log-level! "/ensemble/host/resolver" source-level)
                    (set-system-log-level! system-level))))))))

       (test-case "remote subactor answers, caches timestamps, and normal hits do not forward"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (def record (lookup-record delegate-did))
            (AddressBook-update-host-registration! f.remote-book record)
            (check (thread-join!/error (lookup-start! f (lookup-query)) 3)
                   => (lookup-answer f [record]))
            (using ((query (lookup-next-query f) :- Envelope)
                    (reply (channel-get f.network.replies 2) : Envelope))
              (check (equal? reply.source (Resolver-handle f.remote)) => #f)
              (check (Handle-host reply.source) => registry-did)
              (check reply.protocol => (Continue-protocol query.continue)))
            (check (map (lambda (r) (host-registration->wire r f.config))
                        (AddressBook-host-addresses f.book.book delegate-did))
                   => [(host-registration->wire record f.config)])
            (check (thread-join!/error (lookup-start! f (lookup-query)) 3)
                   => (lookup-answer f [record]))
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "same-key roots remain independent and retain caller work bounds"
         (for-each
           (lambda (host?)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (set! f.network.hold-queries? #t)
                (def expire (+ (current-time-seconds) 4))
                (def first
                  (lookup-start! f (lookup-query host? query-id: "first" refresh: #t
                                                 hops: 2 budget: 3 limit: 1) expire))
                (using (query1 (lookup-next-query f) :- Envelope)
                  (def second
                    (lookup-start! f (lookup-query host? query-id: "second" refresh: #t
                                                   hops: 3 budget: 5 limit: 2)
                                   (+ expire 1)))
                  (using (query2 (lookup-next-query f) :- Envelope)
                    (check (equal? query1.source query2.source) => #f)
                    (for-each
                      (lambda ((query :- Envelope) id hops budget limit bound)
                        (match query.message
                          ((or (!ResolveHost query-id: actual trace: trace hops: h budget: b limit: n)
                               (!ResolveName query-id: actual trace: trace hops: h budget: b limit: n))
                           (check actual => id)
                           (check trace => [(Resolver-handle f.resolver)])
                           (check h => hops)
                           (check b => budget)
                           (check n => limit)))
                        (check (<= query.expire bound) => #t)
                        (lookup-reply! f.remote-host query
                                       (lookup-answer f [] resolver-result-not-found id)))
                      [query1 query2] ["first" "second"] [1 2] [2 4]
                      [1 (if host? 1 2)] [expire (+ expire 1)]))
                  (check (lookup-status (thread-join!/error first 3)) => resolver-result-not-found)
                  (check (lookup-status (thread-join!/error second 3)) => resolver-result-not-found))
                (lookup-wait-responses! f.resolver))))
           '(#t #f)))

       (test-case "remote callers keep independent searches reply routes and grants"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def expire (+ (current-time-seconds) 5))
            (def first
              (lookup-start-remote! f f.delegate-host
                                    (lookup-query query-id: "remote-1" refresh: #t)
                                    expire))
            (using (root1 (lookup-next-query f) :- Envelope)
              (do-with-lock f.network.mutex (lookup-route! f.network root1))
              (using (downstream (lookup-next-query f) :- Envelope)
                (def second
                  (lookup-start-remote! f f.delegate-host
                                        (lookup-query query-id: "remote-2" refresh: #t)
                                        expire))
                (using (root2 (lookup-next-query f) :- Envelope)
                  (do-with-lock f.network.mutex (lookup-route! f.network root2))
                  (def downstream2 (lookup-next-query f))
                  (def record (lookup-record delegate-did))
                  (lookup-reply! f.remote-host downstream
                                 (lookup-answer f [record] resolver-result-found "remote-1"))
                  (lookup-reply! f.remote-host downstream2
                                 (lookup-answer f [record] resolver-result-found "remote-2"))
                  (check (thread-join!/error first 3)
                         => (lookup-answer f [record] resolver-result-found "remote-1"))
                  (check (thread-join!/error second 3)
                         => (lookup-answer f [record] resolver-result-found "remote-2"))
                  (def observed
                    [(channel-get f.network.replies 2)
                     (channel-get f.network.replies 2)
                     (channel-get f.network.replies 2)
                     (channel-get f.network.replies 2)])
                  (def finals
                    (filter (lambda ((reply :- Envelope))
                              (or (equal? reply.dest root1.source)
                                  (equal? reply.dest root2.source)))
                            observed))
                  (check (length finals) => 2)
                  (using ((reply1 (car (filter (lambda ((reply :- Envelope))
                                                 (equal? reply.dest root1.source))
                                               finals)) :- Envelope)
                          (reply2 (car (filter (lambda ((reply :- Envelope))
                                                 (equal? reply.dest root2.source))
                                               finals)) :- Envelope))
                    (check (!ResolveResult-query-id (!OK-value reply1.message)) => "remote-1")
                    (check (!ResolveResult-query-id (!OK-value reply2.message)) => "remote-2")
                    (check (Auth-auth reply1.auth) => (Continue-auth root1.continue))
                    (check (Auth-auth reply2.auth) => (Continue-auth root2.continue))
                    (check (equal? reply1.source reply2.source) => #f)))))
            (lookup-wait-responses! f.resolver))))

       (test-case "equal forwarded queries remain independent"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def expire (+ (current-time-seconds) 4))
            (def trace [(Handle delegate-did "/visited")])
            (def first
              (lookup-start! f (lookup-query query-id: "forwarded" refresh: #t trace: trace)
                             expire))
            (def second
              (lookup-start! f (lookup-query query-id: "forwarded" refresh: #t trace: trace)
                             expire))
            (using ((query1 (lookup-next-query f) :- Envelope)
                    (query2 (lookup-next-query f) :- Envelope))
              (for-each
                (lambda ((query :- Envelope))
                  (lookup-reply! f.remote-host query
                                 (lookup-answer f [] resolver-result-exhausted "forwarded")))
                [query1 query2]))
            (check (lookup-status (thread-join!/error first 3)) => resolver-result-exhausted)
            (check (lookup-status (thread-join!/error second 3)) => resolver-result-exhausted)
            (lookup-wait-responses! f.resolver))))

       (test-case "local selection remains per caller"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (def record (lookup-record delegate-did))
            (AddressBook-update-host-registration! f.book.book record)
            (set! f.book.gate-host delegate-did)
            (def expire (+ (current-time-seconds) 4))
            (def leader
              (lookup-start! f (lookup-query query-id: "local-1") expire))
            (check (channel-get f.book.entered 2) => delegate-did)
            (def follower
              (lookup-start! f (lookup-query query-id: "local-2") expire))
            (check (thread-join!/error follower 3)
                   => (lookup-answer f [record] resolver-result-found "local-2"))
            (channel-try-put f.book.release 'release)
            (check (thread-join!/error leader 3)
                   => (lookup-answer f [record] resolver-result-found "local-1"))
            (lookup-wait-responses! f.resolver)
            (check (channel-try-get f.network.queries) => #f)
            (check f.book.updates => 0))))

       (test-case "refresh reaches the remote book and name limits retain complete records"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (def records [(lookup-record caller-did) (lookup-record delegate-did)])
            (for-each (lambda (r) (AddressBook-update-host-registration! f.remote-book r)) records)
            (check (lookup-status
                    (thread-join!/error (lookup-start! f (lookup-query #f limit: 1)) 3))
                   => resolver-result-found)
            (lookup-next-query f)
            (using (result (thread-join!/error
                            (lookup-start! f (lookup-query #f refresh: #t limit: 2)) 3) : !OK)
              (check (length (!ResolveResult-registrations result.value)) => 2))
            (using (query (lookup-next-query f) :- Envelope)
              (check (!ResolveName-refresh? query.message) => #f)
              (check (!ResolveName-limit query.message) => 2))
            (check (length (AddressBook-name-hosts f.book.book "service" dynamic-only: #t)) => 2)
            (AddressBook-set-static-host-registration!
             f.remote-book registry-did
             (HostRegistration host: registry-did addresses: [(DNSAddress "static.example" 443)]
                               aliases: ["static-only"]))
            (check (lookup-status
                    (thread-join!/error
                     (lookup-start! f (!ResolveName query-id: "lookup" alias: "static-only"
                                                    trace: [] hops: 4 budget: 8 limit: 2 refresh?: #f)) 3))
                   => resolver-result-found))))

       (test-case "local static host and alias answers have leases without changing the book"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (def template
              (HostRegistration host: delegate-did addresses: [(DNSAddress "static.example" 443)]
                                aliases: ["service"]))
            (f.book.book.set-static-host-registration! delegate-did template)
            (def before (current-time-seconds))
            (for-each
              (lambda (request)
                (using (reply (thread-join!/error (lookup-start! f request) 3) : !OK)
                  (using (result reply.value : !ResolveResult)
                    (check result.status => resolver-result-found)
                    (check (length result.registrations) => 1)
                    (using (wire (car result.registrations) :- WireHostRegistration)
                      (check wire.host => delegate-did)
                      (check wire.aliases => ["service"])
                      (check (<= before wire.issued-at (current-time-seconds)) => #t)
                      (check (- wire.expire wire.issued-at) => f.config.static-answer-lifetime)))))
              [(lookup-query hops: 0 budget: 0) (lookup-query #f hops: 0 budget: 0)])
            (check f.book.updates => 0)
            (check (channel-try-get f.network.queries) => #f)
            (using (stored (car (f.book.book.host-addresses delegate-did)) :- HostRegistration)
              (check stored.issued-at => #f)
              (check stored.expire => #f)
              (check stored.aliases => ["service"])
              (check (map encode-host-address stored.addresses)
                     => [(encode-host-address (DNSAddress "static.example" 443))]))
            ;; Refresh bypasses static answers and zero budget prevents forwarding.
            (check (lookup-status
                    (thread-join!/error (lookup-start! f (lookup-query refresh: #t budget: 0)) 3))
                   => resolver-result-exhausted)
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "a static entry too large for timestamps is retained and not truncated"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (def addresses (make-list 16 (DNSAddress (make-string 1024 #\h) 443)))
            (def aliases (map (lambda (c) (make-string 256 c))
                              (string->list "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789")))
            (def partial (HostRegistration host: delegate-did addresses: addresses aliases: aliases))
            (def remaining (- f.config.address-book-limits.maximum-registration-bytes
                              (host-registration-encoded-size partial lookup-limits) 4))
            (def template (HostRegistration host: delegate-did addresses: addresses
                                            aliases: (cons (make-string remaining #\!) aliases)))
            (check (host-registration-encoded-size template lookup-limits)
                   => f.config.address-book-limits.maximum-registration-bytes)
            (f.book.book.set-static-host-registration! delegate-did template)
            (for-each
              (lambda (request)
                (check (thread-join!/error (lookup-start! f request) 3)
                       => (!Error "registration cannot be advertised" resolver-error-unadvertisable proto:/ensemble/resolver)))
              [(lookup-query)
               (!ResolveName query-id: "lookup" alias: (car (HostRegistration-aliases template))
                             trace: [] hops: 0 budget: 0 limit: 2 refresh?: #f)])
            (using (stored (car (f.book.book.host-addresses delegate-did)) :- HostRegistration)
              (check stored.issued-at => #f)
              (check stored.expire => #f)
              (check (host-registration-encoded-size stored lookup-limits)
                     => f.config.address-book-limits.maximum-registration-bytes)
              (check stored.aliases => (list-sort string<? (HostRegistration-aliases template))))
            (check f.book.updates => 0)
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "a returned learned advertisement error is terminal before another peer"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (def addresses (make-list 16 (DNSAddress (make-string 1024 #\h) 443)))
            (def aliases (map (lambda (c) (make-string 256 c))
                              (string->list "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789")))
            (def partial (HostRegistration host: delegate-did addresses: addresses aliases: aliases))
            (def remaining (- f.config.address-book-limits.maximum-registration-bytes
                              (host-registration-encoded-size partial lookup-limits) 4))
            (def now (current-time-seconds))
            (def unadvertisable
              (HostRegistration host: delegate-did addresses: addresses
                                aliases: (cons (make-string remaining #\!) aliases)
                                issued-at: now expire: (+ now 60)))
            (def caller (lookup-start! f (lookup-query refresh: #t budget: 8)))
            (using (query (lookup-next-query f) :- Envelope)
              (set! f.book.advertise-host delegate-did)
              (set! f.book.advertise-record unadvertisable)
              (lookup-reply! (if (equal? query.dest (Resolver-handle f.remote))
                               f.remote-host
                               f.secondary-host)
                             query (lookup-answer f [(lookup-record delegate-did)])))
            (check (thread-join!/error caller 3)
                   => (!Error "registration cannot be advertised" resolver-error-unadvertisable proto:/ensemble/resolver))
            (check f.book.updates => 1)
            (check (map HostRegistration-host
                        (AddressBook-host-addresses f.book.book delegate-did))
                   => [delegate-did])
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "live dynamic shadows static without deleting it and expiry restores fallback"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (def template
              (HostRegistration host: delegate-did addresses: [(DNSAddress "static.example" 443)]
                                aliases: ["service" "static-only"]))
            (def dynamic (lookup-record delegate-did ["dynamic-only"] (- (current-time-seconds) 10)))
            (f.book.book.set-static-host-registration! delegate-did template)
            (f.book.book.update-host-registration! dynamic)
            (check (thread-join!/error (lookup-start! f (lookup-query hops: 0 budget: 0)) 3)
                   => (lookup-answer f [dynamic]))
            (check (lookup-status
                    (thread-join!/error
                     (lookup-start! f
                                    (lookup-query #f hops: 0 budget: 0
                                                  trace: [(Handle caller-did "/visited")])) 3))
                   => resolver-result-exhausted)
            (check (map HostRegistration-issued-at (f.book.book.host-addresses delegate-did))
                   => [(HostRegistration-issued-at dynamic) #f])
            ;; Advance effective time deterministically; the dynamic record may
            ;; remain retained for ordering, but no longer shadows static config.
            (address-book-db-cleanup-at! (interface-instance-object f.book.book)
                                         (HostRegistration-expire dynamic))
            (for-each
              (lambda (request)
                (using (reply (thread-join!/error (lookup-start! f request) 3) : !OK)
                  (using (wire (car (!ResolveResult-registrations reply.value)) :- WireHostRegistration)
                    (check wire.aliases => ["service" "static-only"])
                    (check wire.addresses => [(encode-host-address (DNSAddress "static.example" 443))])
                    (check (- wire.expire wire.issued-at) => f.config.static-answer-lifetime))))
              [(lookup-query hops: 0 budget: 0) (lookup-query #f hops: 0 budget: 0)])
            (check (map HostRegistration-issued-at (f.book.book.host-addresses delegate-did)) => [#f])
            (check (map HostRegistration-aliases (f.book.book.host-addresses delegate-did))
                   => [["service" "static-only"]])
            (check f.book.updates => 0))))

       (test-case "remote static-derived leases are cached and forwarded without renewal"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (f.remote-book.set-static-host-registration!
             delegate-did
             (HostRegistration host: delegate-did addresses: [(DNSAddress "registry-static.example" 443)]
                               aliases: ["service"]))
            (def answer (thread-join!/error (lookup-start! f (lookup-query)) 3))
            (lookup-next-query f)
            (using (remote-reply (channel-get f.network.replies 2) : Envelope)
              (check answer => remote-reply.message))
            (using (wire (car (!ResolveResult-registrations (!OK-value answer))) :- WireHostRegistration)
              (check (- wire.expire wire.issued-at) => 30)
              (check f.config.static-answer-lifetime => 60))
            (check (map HostRegistration-issued-at (f.remote-book.host-addresses delegate-did)) => [#f])
            (check f.book.updates => 1)
            ;; Editing the issuer does not revoke the already cached lease.
            (f.remote-book.set-static-host-registration! delegate-did #f)
            (check (thread-join!/error (lookup-start! f (lookup-query)) 3) => answer)
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "reply authority allows cross-host delegation but not unrelated grants"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def caller (lookup-start! f (lookup-query)))
            (using (query (lookup-next-query f) :- Envelope)
              (def answer (lookup-answer f [(lookup-record delegate-did)]))
              (check-exception (lookup-reply! f.delegate-host query answer) ContractViolation?)
              (using (grant (Continue-auth query.continue) : lookup-grant)
                (def unrelated
                  (Envelope source: (actor-local-peer) dest: query.source message: answer
                            protocol: grant.protocol expire: query.expire
                            auth: (Auth auth: (lookup-grant protocol: grant.protocol target: grant.target
                                                            expire: grant.expire holders: [registry-did]))))
                (check-exception (lookup-send! f.remote-host unrelated) ContractViolation?)
                (lookup-delegate! f.network grant registry-did delegate-did))
              (lookup-reply! f.delegate-host query answer)
              (check (thread-join!/error caller 3) => answer)))))

       (test-case "real host and alias fallback preserve sibling fields and cache the winner"
         (for-each
           (lambda (host?)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
                ;; The first complete miss advances the two-peer cursor. The next
                ;; search starts at the original remote, then falls back to secondary.
                (check (lookup-status
                        (thread-join!/error (lookup-start! f (lookup-query host? refresh: #t)) 3))
                       => resolver-result-not-found)
                (lookup-next-query f)
                (lookup-next-query f)
                (def record (lookup-record delegate-did))
                (AddressBook-update-host-registration! f.secondary-book record)
                (def expire (+ (current-time-seconds) 3))
                (def request (lookup-query host? refresh: #t hops: 3 budget: 8 limit: 2))
                (check (thread-join!/error (lookup-start! f request expire) 3)
                       => (lookup-answer f [record]))
                (using ((first (lookup-next-query f) :- Envelope)
                        (second (lookup-next-query f) :- Envelope))
                  (check first.dest => (Resolver-handle f.remote))
                  (check second.dest => (Resolver-handle f.secondary))
                  (for-each
                    (lambda ((query :- Envelope))
                      (match query.message
                        ((or (!ResolveHost query-id: query-id trace: trace hops: hops
                                           budget: budget limit: limit refresh?: refresh?)
                             (!ResolveName query-id: query-id trace: trace hops: hops
                                           budget: budget limit: limit refresh?: refresh?))
                         (check query-id => "lookup")
                         (check trace => [(Resolver-handle f.resolver)])
                         (check hops => 2)
                         (check budget => 3)
                         (check limit => (if host? 1 2))
                         (check refresh? => #f))))
                    [first second])
                  (check (match first.message
                           ((or (!ResolveHost query-id: query-id)
                                (!ResolveName query-id: query-id)) query-id))
                         => (match second.message
                              ((or (!ResolveHost query-id: query-id)
                                   (!ResolveName query-id: query-id)) query-id)))
                  (check second.source => first.source)
                  (check (equal? (Continue-protocol first.continue)
                                 (Continue-protocol second.continue)) => #f)
                  (check (<= first.expire expire) => #t)
                  (check (<= second.expire expire) => #t))
                (check (map HostRegistration-host
                            (AddressBook-host-addresses f.book.book delegate-did))
                       => [delegate-did])
                (check (thread-join!/error (lookup-start! f (lookup-query host?)) 3)
                       => (lookup-answer f [record]))
                (check (channel-try-get f.network.queries) => #f))))
           '(#t #f)))

       (test-case "failed or unavailable first peer spends its share before fallback"
         (for-each
           (lambda (failure)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
                (def record (lookup-record delegate-did))
                (AddressBook-update-host-registration! f.remote-book record)
                (case failure
                  ((missing-bootstrap)
                   (AddressBook-set-static-host-registration! f.book.book secondary-did #f))
                  (else
                   (set! f.network.send-failure failure)
                   (set! f.network.failure-dest (Resolver-handle f.secondary))))
                (check (thread-join!/error
                        (lookup-start! f
                                       (lookup-query refresh: #t budget: 8
                                                     trace: [(Handle caller-did "/visited")])) 3)
                       => (lookup-answer f [record]))
                (using (query (lookup-next-query f) :- Envelope)
                  (check query.dest => (Resolver-handle f.remote))
                  (using (request query.message : !ResolveHost)
                    (check request.budget => 3)))
                (check (channel-try-get f.network.queries) => #f))))
           '(io closed timeout missing-bootstrap)))

       (test-case "receive timeout, remote error, and exhausted result fall back to a found peer"
         (for-each
           (lambda (first-outcome)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (set! f.network.hold-queries? #t)
                (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
                (def expire (+ (current-time-seconds) 3))
                (def record (lookup-record delegate-did))
                (def caller
                  (lookup-start! f (lookup-query refresh: #t budget: 8) expire))
                (using (first (lookup-next-query f) :- Envelope)
                  (case first-outcome
                    ((error)
                     (lookup-reply! f.secondary-host first (!Error "opaque upstream failure")))
                    ((exhausted)
                     (lookup-reply! f.secondary-host first
                                    (lookup-answer f [] resolver-result-exhausted))))
                  (using (second (lookup-next-query f) :- Envelope)
                    (check (equal? first.dest second.dest) => #f)
                    (check second.source => first.source)
                    (lookup-reply! f.remote-host second (lookup-answer f [record]))))
                (check (thread-join!/error caller 3) => (lookup-answer f [record]))
                (check f.book.updates => 1)
                (check (channel-try-get f.network.queries) => #f))
              rpc-timeout: .2))
           '(timeout error exhausted)))

       (test-case "the first accepted name answer stops before another capable peer"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (def first-record (lookup-record delegate-did))
            (def later-record (lookup-record caller-did))
            (AddressBook-update-host-registration! f.remote-book later-record)
            (AddressBook-update-host-registration! f.secondary-book later-record)
            (def caller (lookup-start! f (lookup-query #f refresh: #t limit: 2)))
            (using (query (lookup-next-query f) :- Envelope)
              (lookup-reply! (if (equal? query.dest (Resolver-handle f.remote))
                               f.remote-host
                               f.secondary-host)
                             query (lookup-answer f [first-record])))
            (check (thread-join!/error caller 3) => (lookup-answer f [first-record]))
            (check (map HostRegistration-host
                        (AddressBook-name-hosts f.book.book "service" dynamic-only: #t))
                   => [delegate-did])
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "all accepted negatives complete but any failed peer makes exhaustion sticky"
         (for-each
           (lambda (failure?)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
                (when failure?
                  (set! f.network.send-failure 'io)
                  (set! f.network.failure-dest (Resolver-handle f.secondary)))
                (check (lookup-status
                        (thread-join!/error
                         (lookup-start! f
                                        (lookup-query refresh: #t budget: 8
                                                      trace: [(Handle caller-did "/visited")])) 3))
                       => (if failure? resolver-result-exhausted resolver-result-not-found))
                (if failure?
                  (lookup-next-query f)
                  (begin (lookup-next-query f) (lookup-next-query f)))
                (check f.book.updates => 0))))
           '(#f #t)))

       (test-case "three-peer budget shares and rotation advance once per forwarding search"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (def unavailable (Handle registry-did "/z-unavailable"))
            (Resolver-add-upstream! f.resolver unavailable)
            (def topology (Resolver-upstreams f.resolver))
            (def revision (list-ref (resolver-test-snapshot f.resolver) 4))
            (check (lookup-status
                    (thread-join!/error
                     (lookup-start! f
                                    (lookup-query refresh: #t budget: 8
                                                  trace: [(Handle caller-did "/visited")])) 3))
                   => resolver-result-exhausted)
            (def attempts [(lookup-next-query f) (lookup-next-query f) (lookup-next-query f)])
            (check (map Envelope-dest attempts)
                   => [(Resolver-handle f.secondary) (Resolver-handle f.remote) unavailable])
            (check (map (lambda ((query :- Envelope))
                          (!ResolveHost-budget query.message))
                        attempts)
                   => [1 2 2])
            ;; Local dynamic/static hits and zero-bound refusals do not reserve.
            (def template (HostRegistration host: delegate-did
                                            addresses: [(DNSAddress "local.example" 443)]
                                            aliases: ["service"]))
            (AddressBook-set-static-host-registration! f.book.book delegate-did template)
            (check (lookup-status
                    (thread-join!/error (lookup-start! f (lookup-query budget: 0)) 3))
                   => resolver-result-found)
            (AddressBook-set-static-host-registration! f.book.book delegate-did #f)
            (def dynamic (lookup-record delegate-did))
            (AddressBook-update-host-registration! f.book.book dynamic)
            (check (thread-join!/error (lookup-start! f (lookup-query budget: 0)) 3)
                   => (lookup-answer f [dynamic]))
            (address-book-db-cleanup-at! (interface-instance-object f.book.book)
                                         (HostRegistration-expire dynamic))
            (check (lookup-status
                    (thread-join!/error
                     (lookup-start! f
                                    (lookup-query budget: 0
                                                  trace: [(Handle caller-did "/visited")])) 3))
                   => resolver-result-exhausted)
            (check (channel-try-get f.network.queries) => #f)
            (check (lookup-status
                    (thread-join!/error
                     (lookup-start! f
                                    (lookup-query refresh: #t budget: 1
                                                  trace: [(Handle caller-did "/visited")])) 3))
                   => resolver-result-exhausted)
            (using (query (lookup-next-query f) :- Envelope)
              (check query.dest => (Resolver-handle f.remote))
              (check (!ResolveHost-budget query.message) => 0))
            (check (channel-try-get f.network.queries) => #f)
            ;; The same stable three-peer set wraps remote, unavailable, secondary.
            (for-each
              (lambda (expected)
                (check (lookup-status
                        (thread-join!/error
                         (lookup-start! f
                                        (lookup-query refresh: #t budget: 8
                                                      trace: [(Handle caller-did "/visited")])) 3))
                       => resolver-result-exhausted)
                (def batch [(lookup-next-query f) (lookup-next-query f) (lookup-next-query f)])
                (check (Envelope-dest (car batch)) => expected))
              [unavailable (Resolver-handle f.secondary)])
            (check (Resolver-upstreams f.resolver) => topology)
            (check (list-ref (resolver-test-snapshot f.resolver) 4) => revision)
            ;; Membership changes normalize the existing cursor against the new size.
            (check (Resolver-remove-upstream! f.resolver unavailable) => #t)
            (check (lookup-status
                    (thread-join!/error
                     (lookup-start! f
                                    (lookup-query refresh: #t budget: 1
                                                  trace: [(Handle caller-did "/visited")])) 3))
                   => resolver-result-exhausted)
            (check (Envelope-dest (lookup-next-query f)) => (Resolver-handle f.remote))
            (check (Resolver-add-upstream! f.resolver unavailable) => #t)
            (check (lookup-status
                    (thread-join!/error
                     (lookup-start! f
                                    (lookup-query refresh: #t budget: 1
                                                  trace: [(Handle caller-did "/visited")])) 3))
                   => resolver-result-exhausted)
            (check (Envelope-dest (lookup-next-query f)) => (Resolver-handle f.secondary)))))

       (test-case "concurrent cursor reservations balance first peers without ordering assumptions"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (def callers
              ;; Forwarded requests remain independent and retain caller work bounds.
              (map (lambda (hops)
                     (lookup-start! f
                                    (lookup-query refresh: #t hops: hops budget: 1
                                                  trace: [(Handle caller-did "/visited")])))
                   [1 2 3 4]))
            (def queries
              [(lookup-next-query f) (lookup-next-query f)
               (lookup-next-query f) (lookup-next-query f)])
            (check (length (filter (lambda ((query :- Envelope))
                                     (equal? query.dest (Resolver-handle f.remote)))
                                   queries))
                   => 2)
            (check (length (filter (lambda ((query :- Envelope))
                                     (equal? query.dest (Resolver-handle f.secondary)))
                                   queries))
                   => 2)
            (for-each
              (lambda ((query :- Envelope))
                (lookup-reply! (if (equal? query.dest (Resolver-handle f.remote))
                                 f.remote-host
                                 f.secondary-host)
                               query (lookup-answer f [] resolver-result-exhausted)))
              queries)
            (for-each
              (lambda (caller)
                (check (lookup-status (thread-join!/error caller 3))
                       => resolver-result-exhausted))
              callers))))

       (test-case "zero bounds, trace cycles, and excluded peers never forward"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (for-each
              (lambda (request)
                (check (lookup-status (thread-join!/error (lookup-start! f request) 3))
                       => resolver-result-exhausted))
              [(lookup-query hops: 0)
               (lookup-query budget: 0)
               (lookup-query hops: 0 trace: [(Handle caller-did "/visited")])
               (lookup-query budget: 0 trace: [(Handle caller-did "/visited")])
               (lookup-query trace: [(Resolver-handle f.resolver)])
               (lookup-query trace: [(Resolver-handle f.remote)])
               (lookup-query trace: [(Handle registry-did "/a") (Handle registry-did "/b")
                                     (Handle registry-did "/c") (Handle registry-did "/d")])])
            (check (channel-try-get f.network.queries) => #f)
            (def record (lookup-record delegate-did))
            (AddressBook-update-host-registration! f.book.book record)
            (check (thread-join!/error (lookup-start! f (lookup-query hops: 0 budget: 0)) 3)
                   => (lookup-answer f [record]))
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "junk and malformed replies are discarded before a valid answer"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def record (lookup-record delegate-did))
            (def caller (lookup-start! f (lookup-query)))
            (using (query (lookup-next-query f) :- Envelope)
              (def correct (lookup-answer f [record]))
              (lookup-inject! f query correct "/unrelated/continuation")
              (for-each
                (lambda (message) (lookup-reply! f.remote-host query message))
                [(!OK 42) (!OK correct) (!OK-value correct)
                 (lookup-answer f [record] resolver-result-found "wrong-query")
                 (lookup-answer f [(lookup-record caller-did)])])
              (check f.book.updates => 0)
              (lookup-reply! f.remote-host query correct)
              (check (thread-join!/error caller 3) => correct)
              (check f.book.updates => 1)))))

       (test-case "whole-answer rejection writes nothing, including malformed DID decoders"
         (for-each
           (lambda (kind)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (set! f.network.hold-queries? #t)
                (using (good (host-registration->wire (lookup-record delegate-did) f.config)
                             :- WireHostRegistration)
                  (def invalid
                    (case kind
                      ((duplicate) [good good])
                      ((count) [good good good])
                      (else
                       [good (WireHostRegistration
                              host: (case kind
                                      ((did) "did:key:z0")
                                      ((base64) "did:key:u!")
                                      (else caller-did))
                              addresses: good.addresses
                              aliases: (if (eq? kind 'alias) ["different"] good.aliases)
                              issued-at: good.issued-at
                              expire: (if (eq? kind 'expired) good.issued-at good.expire))])))
                  (def malformed (!OK (!ResolveResult query-id: "lookup" status: resolver-result-found
                                                      registrations: invalid)))
                  (def caller (lookup-start! f (lookup-query #f limit: 2)))
                  (lookup-reply! f.remote-host (lookup-next-query f) malformed)
                  (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
                  (check f.book.updates => 0)
                  (check (AddressBook-host-addresses f.book.book delegate-did) => [])))
              rpc-timeout: .1))
           '(duplicate count did base64 alias expired)))

       (test-case "transport refusals and remote errors exhaust without reflecting text"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (for-each
              (lambda (failure)
                (set! f.network.send-failure failure)
                (check (lookup-status (thread-join!/error (lookup-start! f (lookup-query)) 3))
                       => resolver-result-exhausted))
              '(io closed timeout))
            (set! f.network.send-failure 'false)
            (check (thread-join!/error (lookup-start! f (lookup-query)) 3)
                   => (!Error "storage failure" resolver-error-storage proto:/ensemble/resolver))
            (set! f.network.send-failure 'none)
            (set! f.network.hold-queries? #t)
            (def caller (lookup-start! f (lookup-query)))
            (lookup-reply! f.remote-host (lookup-next-query f) (!Error "do not reflect this text"))
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
            (check (Resolver-upstreams f.resolver) => [(Resolver-handle f.remote)])
            (lookup-wait-responses! f.resolver))))

       (test-case "refresh cannot substitute an unrelated cached alias or resurrect a removed alias"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def issued (current-time-seconds))
            (AddressBook-update-host-registration! f.book.book (lookup-record caller-did))
            (AddressBook-update-host-registration! f.book.book
                                                   (lookup-record delegate-did ["removed"] issued))
            (def caller (lookup-start! f (lookup-query #f refresh: #t)))
            (lookup-reply! f.remote-host (lookup-next-query f)
                           (lookup-answer f [(lookup-record delegate-did ["service"] (- issued 1))]))
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
            (check (map HostRegistration-host
                        (AddressBook-name-hosts f.book.book "service" dynamic-only: #t))
                   => [caller-did]))))

       (test-case "a stale alias answer permits fallback without substituting cached records"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (def issued (- (current-time-seconds) 2))
            (AddressBook-update-host-registration! f.book.book (lookup-record caller-did))
            (AddressBook-update-host-registration!
             f.book.book (lookup-record delegate-did ["removed"] issued))
            (def caller (lookup-start! f (lookup-query #f refresh: #t budget: 8)))
            (using (first (lookup-next-query f) :- Envelope)
              (lookup-reply! f.secondary-host first
                             (lookup-answer f [(lookup-record delegate-did ["service"]
                                                              (- issued 1))])))
            (using (second (lookup-next-query f) :- Envelope)
              (def usable (lookup-record delegate-did ["service"] (+ issued 1)))
              (lookup-reply! f.remote-host second (lookup-answer f [usable]))
              (check (thread-join!/error caller 3) => (lookup-answer f [usable])))
            (check (list-sort string<?
                              (map HostRegistration-host
                                   (AddressBook-name-hosts f.book.book "service"
                                                           dynamic-only: #t)))
                   => (list-sort string<? [caller-did delegate-did]))
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "book conflicts and the production reclamation floor exhaust the attempt"
         (for-each
           (lambda (floor?)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (set! f.network.hold-queries? #t)
                (def record (lookup-record delegate-did))
                (if floor?
                  (address-book-db-cleanup-at! (interface-instance-object f.book.book)
                                               (HostRegistration-expire record))
                  (AddressBook-update-host-registration!
                   f.book.book (lookup-record delegate-did ["conflict"]
                                              (HostRegistration-issued-at record))))
                (def caller (lookup-start! f (lookup-query refresh: #t)))
                (lookup-reply! f.remote-host (lookup-next-query f) (lookup-answer f [record]))
                (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
                (check (Resolver-upstreams f.resolver) => [(Resolver-handle f.remote)]))))
           '(#f #t)))

       (test-case "a second write failure preserves the first commit and topology"
         (for-each
           (lambda (failure)
             (with-lookup-fixture
              (lambda ((f : lookup-fixture))
                (set! f.network.hold-queries? #t)
                (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
                (set! f.book.fail-at 2)
                (set! f.book.failure failure)
                (def first (lookup-record delegate-did))
                (def caller (lookup-start! f (lookup-query #f refresh: #t budget: 8)))
                (using (query (lookup-next-query f) :- Envelope)
                  (lookup-reply! (if (equal? query.dest (Resolver-handle f.remote))
                                   f.remote-host
                                   f.secondary-host)
                                 query (lookup-answer f [first (lookup-record caller-did)])))
                (check (thread-join!/error caller 3)
                       => (!Error (if (eq? failure 'closed) "closed" "storage failure")
                                  (if (eq? failure 'closed) resolver-error-closed resolver-error-storage)
                                  proto:/ensemble/resolver))
                (check (map HostRegistration-host
                            (AddressBook-host-addresses f.book.book delegate-did))
                       => [delegate-did])
                (check (AddressBook-host-addresses f.book.book caller-did) => [])
                (check (length (Resolver-upstreams f.resolver)) => 2)
                (check (and (member (Resolver-handle f.remote) (Resolver-upstreams f.resolver)) #t)
                       => #t)
                (check (and (member (Resolver-handle f.secondary)
                                    (Resolver-upstreams f.resolver)) #t)
                       => #t)
                (check (channel-try-get f.network.queries) => #f))))
           '(io false closed)))

       (test-case "sole completed miss differs from excluded peers and missing bootstrap"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (check (lookup-status (thread-join!/error (lookup-start! f (lookup-query)) 3))
                   => resolver-result-not-found)
            (lookup-next-query f)
            (def other (Handle registry-did "/z-other"))
            (Resolver-add-upstream! f.resolver other)
            (check (lookup-status
                    (thread-join!/error (lookup-start! f (lookup-query trace: [other])) 3))
                   => resolver-result-exhausted)
            (lookup-next-query f)
            (AddressBook-set-static-host-registration! f.book.book registry-did #f)
            (check (lookup-status (thread-join!/error (lookup-start! f (lookup-query)) 3))
                   => resolver-result-exhausted)
            (check (channel-try-get f.network.queries) => #f))))

       (test-case "remove and re-add fences an authorized delegate's old reply"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def caller (lookup-start! f (lookup-query)))
            (using (query (lookup-next-query f) :- Envelope)
              (def upstream (Resolver-handle f.remote))
              (Resolver-remove-upstream! f.resolver upstream)
              (Resolver-add-upstream! f.resolver upstream)
              (lookup-delegate! f.network (Continue-auth query.continue) registry-did delegate-did)
              (lookup-reply! f.delegate-host query (lookup-answer f [(lookup-record delegate-did)])))
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
            (check f.book.updates => 0))))

       (test-case "a candidate snapshot cannot inherit a new epoch before send"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.book.gate-host registry-did)
            (def caller (lookup-start! f (lookup-query)))
            (check (channel-get f.book.entered 2) => registry-did)
            (def upstream (Resolver-handle f.remote))
            (Resolver-remove-upstream! f.resolver upstream)
            (Resolver-add-upstream! f.resolver upstream)
            (channel-try-put f.book.release 'release)
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
            (check (channel-try-get f.network.queries) => #f)
            (check f.book.updates => 0))))

       (test-case "fallback keeps its captured epochs and excludes newly added peers"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (def unchanged (Handle registry-did "/z-unchanged"))
            (def newcomer (Handle registry-did "/zz-new"))
            (Resolver-add-upstream! f.resolver unchanged)
            (do-with-lock f.network.mutex
              (set! f.network.routes
                (cons (cons unchanged (Resolver-peer f.remote)) f.network.routes)))
            (def record (lookup-record delegate-did))
            (AddressBook-update-host-registration! f.remote-book record)
            (def caller (lookup-start! f (lookup-query refresh: #t budget: 8)))
            (using (first (lookup-next-query f) :- Envelope)
              (check first.dest => (Resolver-handle f.secondary))
              (def replaced (Resolver-handle f.remote))
              (Resolver-remove-upstream! f.resolver replaced)
              (Resolver-add-upstream! f.resolver replaced)
              (Resolver-add-upstream! f.resolver newcomer)
              (set! f.network.hold-queries? #f)
              (lookup-reply! f.secondary-host first
                             (lookup-answer f [] resolver-result-not-found)))
            (check (thread-join!/error caller 3) => (lookup-answer f [record]))
            (using (second (lookup-next-query f) :- Envelope)
              (check second.dest => unchanged))
            (check (channel-try-get f.network.queries) => #f)
            (check f.book.updates => 1))))

       (test-case "waiting queries retain their admission slot and release it on completion"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def caller (lookup-start! f (lookup-query)))
            (using (query (lookup-next-query f) :- Envelope)
              (check (thread-join!/error (lookup-start! f (lookup-query)) 3)
                     => (!Error "busy" resolver-error-busy proto:/ensemble/resolver))
              (check (channel-try-get f.network.queries) => #f)
              (check f.book.updates => 0)
              (lookup-reply! f.remote-host query (lookup-answer f [] resolver-result-exhausted)))
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
            (lookup-wait-responses! f.resolver)
            (check (lookup-status (thread-join!/error (lookup-start! f (lookup-query budget: 0)) 3))
                   => resolver-result-exhausted))
          capacity: 1))

       (test-case "shutdown between attempts keeps one reservation and prevents the next send"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (lookup-wait-responses! f.resolver)
            (def caller (lookup-start! f (lookup-query refresh: #t budget: 8)))
            (using (first (lookup-next-query f) :- Envelope)
              (set! f.book.gate-host registry-did)
              (lookup-reply! f.secondary-host first
                             (lookup-answer f [] resolver-result-not-found)))
            (check (channel-get f.book.entered 2) => registry-did)
            (check (thread-join!/error
                    (lookup-start! f (lookup-query refresh: #t budget: 8)) 3)
                   => (!Error "busy" resolver-error-busy proto:/ensemble/resolver))
            (check f.book.updates => 0)
            (check (ping-actor (Resolver-peer f.resolver)) => 'OK)
            (check (shutdown-actor (Resolver-peer f.resolver)) => 'shutdown)
            (channel-try-put f.book.release 'release)
            (check (thread-join!/error caller 3) => (!Error "closed" resolver-error-closed proto:/ensemble/resolver))
            (check (channel-try-get f.network.queries) => #f)
            (check f.book.updates => 0)
            (thread-join!/error (LocalActor-thread (Resolver-peer f.resolver)) 3))
          capacity: 1))

       (test-case "removal waits for accepted book IO while the owner still answers ping"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (set! f.book.gate-at 1)
            (def caller (lookup-start! f (lookup-query)))
            (def answer (lookup-answer f [(lookup-record delegate-did)]))
            (lookup-reply! f.remote-host (lookup-next-query f) answer)
            (check (channel-get f.book.entered 2) ? HostRegistration?)
            (def remover (lookup-spawn! f (lambda ()
                                            (Resolver-remove-upstream! f.resolver
                                                                       (Resolver-handle f.remote)))))
            (lookup-wait-responses! f.resolver 2)
            (check (ping-actor (Resolver-peer f.resolver)) => 'OK)
            (check (thread-join!/error remover .02 'waiting) => 'waiting)
            (channel-try-put f.book.release 'release)
            (check (thread-join!/error caller 3) => answer)
            (check (thread-join!/error remover 3) => #t)
            (check (map HostRegistration-host (AddressBook-host-addresses f.book.book delegate-did))
                   => [delegate-did]))))

       (test-case "shutdown acknowledges early but owner cleanup waits for acceptance"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (set! f.book.gate-at 1)
            (def caller (lookup-start! f (lookup-query)))
            (lookup-reply! f.remote-host (lookup-next-query f)
                           (lookup-answer f [(lookup-record delegate-did)]))
            (check (channel-get f.book.entered 2) ? HostRegistration?)
            (check (ping-actor (Resolver-peer f.resolver)) => 'OK)
            (check (shutdown-actor (Resolver-peer f.resolver)) => 'shutdown)
            (def owner (LocalActor-thread (Resolver-peer f.resolver)))
            (check (thread-join!/error owner .02 'waiting) => 'waiting)
            (channel-try-put f.book.release 'release)
            (check (thread-join!/error caller 3) => (!Error "closed" resolver-error-closed proto:/ensemble/resolver))
            (thread-join!/error owner 3)
            (check (map HostRegistration-host (AddressBook-host-addresses f.book.book delegate-did))
                   => [delegate-did]))))

       (test-case "shutdown does not join a handler waiting for an upstream"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def caller (lookup-start! f (lookup-query)))
            (using (query (lookup-next-query f) :- Envelope)
              (check (shutdown-actor (Resolver-peer f.resolver)) => 'shutdown)
              (thread-join!/error (LocalActor-thread (Resolver-peer f.resolver)) .2)
              (lookup-reply! f.remote-host query (lookup-answer f [(lookup-record delegate-did)])))
            (check (thread-join!/error caller 3) => (!Error "closed" resolver-error-closed proto:/ensemble/resolver))
            (check f.book.updates => 0)
            (lookup-wait-responses! f.resolver))
          rpc-timeout: 2))

       (test-case "multiple receive waits retain the original root query deadline"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (lookup-wait-responses! f.resolver)
            (def third (Handle registry-did "/z-deadline"))
            (Resolver-add-upstream! f.resolver third)
            (lookup-wait-responses! f.resolver)
            (def expire (+ (current-time-seconds) 5))
            (def caller
              (lookup-spawn!
               f (lambda ()
                   (with-catch identity
                               (lambda ()
                                 (->> (Resolver-peer f.resolver)
                                      (lookup-query refresh: #t budget: 8)
                                      proto:/ensemble/resolver timeout: 7 expire: expire))))))
            (using (first (lookup-next-query f) :- Envelope)
              (check first.dest => (Resolver-handle f.secondary))
              ;; No reply is released; observing the next send proves the first
              ;; receive wait reached its real attempt deadline.
              (using (second (lookup-next-query f) :- Envelope)
                (check second.dest => (Resolver-handle f.remote))
                (check (< (current-time-seconds) expire) => #t)
                ;; The second peer has already read this shared bootstrap DID.
                ;; Its timeout advances to the third alias and enters this gate.
                (set! f.book.gate-host registry-did)))
            (check (channel-get f.book.entered 3) => registry-did)
            (unwind-protect
              (begin
                (check (< (current-time-seconds) expire) => #t)
                (thread-sleep! (seconds->time (+ expire .1))))
              (channel-try-put f.book.release 'release))
            (check (thread-join!/error caller 2) ? Timeout?)
            (lookup-wait-responses! f.resolver)
            (check (channel-try-get f.network.queries) => #f)
            (check f.book.updates => 0)
            (check (AddressBook-host-addresses f.book.book delegate-did) => []))
          rpc-timeout: 1))

       (test-case "queued replies cannot write after their precise attempt deadline"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def caller (lookup-start! f (lookup-query)))
            (using (query (lookup-next-query f) :- Envelope)
              (do-with-lock (slot-ref (interface-instance-object f.resolver) 'topology-mutex)
                (lookup-reply! f.remote-host query (lookup-answer f [(lookup-record delegate-did)]))
                (thread-sleep! 1.05)))
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
            (check f.book.updates => 0))
          rpc-timeout: 1))

       (test-case "slow accepted IO may commit but cannot return late found"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (set! f.book.gate-at 1)
            (def caller (lookup-start! f (lookup-query)))
            (lookup-reply! f.remote-host (lookup-next-query f)
                           (lookup-answer f [(lookup-record delegate-did)]))
            (check (channel-get f.book.entered 2) ? HostRegistration?)
            (thread-sleep! 1.05)
            (channel-try-put f.book.release 'release)
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-exhausted)
            (check f.book.updates => 1)
            (check (map HostRegistration-host (AddressBook-host-addresses f.book.book delegate-did))
                   => [delegate-did]))
          rpc-timeout: 1))

       (test-case "late reply on a retired continuation cannot satisfy the next peer"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (Resolver-add-upstream! f.resolver (Resolver-handle f.secondary))
            (def caller (lookup-start! f (lookup-query refresh: #t)))
            (using (first (lookup-next-query f) :- Envelope)
              (lookup-reply! f.secondary-host first
                             (lookup-answer f [] resolver-result-not-found))
              (using (second (lookup-next-query f) :- Envelope)
                (check (!ResolveHost-query-id first.message)
                       => (!ResolveHost-query-id second.message))
                (check (equal? (Continue-protocol first.continue)
                               (Continue-protocol second.continue)) => #f)
                (lookup-reply! f.secondary-host first
                               (lookup-answer f [(lookup-record delegate-did)]))
                (lookup-reply! f.remote-host second
                               (lookup-answer f [] resolver-result-not-found))))
            (check (lookup-status (thread-join!/error caller 3)) => resolver-result-not-found)
            (check f.book.updates => 0))))

       (test-case "finite junk cannot restart the attempt and retired replies cannot cache"
         (with-lookup-fixture
          (lambda ((f : lookup-fixture))
            (set! f.network.hold-queries? #t)
            (def caller (lookup-start! f (lookup-query)))
            (using (query (lookup-next-query f) :- Envelope)
              (def protocol (Continue-protocol query.continue))
              (def start (##current-time-point))
              (for-each
                (lambda (offset)
                  (thread-sleep! (seconds->time (+ start offset)))
                  (lookup-inject! f query (!OK offset) protocol)
                  (lookup-inject! f query offset "/unrelated"))
                [.2 .4 .6 .8])
              (check (< (##current-time-point) (+ start 1)) => #t)
              ;; A receive that restarts its one-second timeout after junk cannot
              ;; complete by this bound; the original absolute deadline can.
              (check (lookup-status (thread-join!/error caller (seconds->time (+ start 1.4))))
                     => resolver-result-exhausted)
              (lookup-wait-responses! f.resolver)
              (lookup-inject! f query (lookup-answer f [(lookup-record delegate-did)]) protocol)
              (check f.book.updates => 0)))
          rpc-timeout: 1))))))
