;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Host-owned resolver discovery and lifetime integration
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import (for-syntax (only-in :gerbil/expander core-resolve-path))
          :std/test
          :std/error
          (only-in :std/os/error OSError? OSError-errno)
          :std/interface
          (only-in :std/io/interface Closer Closer-close &Closer-close)
          :std/actor
          :std/sync/channel
          :std/time/time
          :std/net/address
          :std/crypto/pkey
          :std/ensemble/network
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          :std/ensemble/ucan/interface
          :std/ensemble/ucan/context
          :std/ensemble/ucan/ext
          :std/ensemble/host/addrbook
          (only-in ./api Host Host? Host-close &Host-close Host-actor-host &Host-actor-host
                   current-host call-with-host)
        (rename-in (only-in ./host new-host/with-address-book)
                   (new-host/with-address-book new-host))
          ./config
          (prefix-in ./interface public/)
          ./proto
          (only-in ./publisher/interface PublisherConfig actor:/ensemble/publisher)
          ./resolver/interface
          ./resolver/proto
          ./thread
          (only-in ./resolver/resolver resolver-resolve-host/deadline))
  (export resolver-integration-test)

  ;; Isolate concrete Host types and dispatch; never rebind production methods.
  ;; Exact source boundaries keep these two lifetime probes from silently rotting.
  (defsyntax (integration-host-module stx)
    (syntax-case stx ()
      ((_ name)
       (let ((listens 0) (closes 0) (drains 0))
         (def (walk x)
           (cond
            ((equal? x '(self.network.listen! address))
             (set! listens (1+ listens))
             `(begin ((current-listen) self) ,x))
            ((equal? x '(self.resolver.close))
             (set! closes (1+ closes))
             `(begin ,x ((current-owner-closed))))
            ((equal? x '(resolver-quiesce! self.resolver))
             (set! drains (1+ drains))
             `(begin ((current-drain)) ,x))
            ((and (pair? x) (eq? (car x) 'export)) '(begin))
            ((and (pair? x) (eq? (car x) 'import))
             (cons 'import (map walk (filter (lambda (m) (not (memq m '(./base ./sender)))) (cdr x)))))
            ((and (pair? x) (eq? (car x) 'implement))
             ;; Support both single-interface and grouped implementations. Only
             ;; generated unchecked procedure bindings change in the fixture.
             (let checked ((node x))
               (cond
                ((pair? node) (cons (checked (car node)) (checked (cdr node))))
                ((symbol? node)
                 (let (name (symbol->string node))
                   (if (and (>= (string-length name) 2)
                            (string=? (substring name 0 2) "__"))
                     (string->symbol (substring name 2 (string-length name)))
                     node)))
                (else node))))
            ((symbol? x)
             (let (s (symbol->string x))
               (cond
                ((and (>= (string-length s) 3) (string=? (substring s 0 3) "../"))
                 (string->symbol (string-append ":std/ensemble/" (substring s 3 (string-length s)))))
                ((and (>= (string-length s) 2) (string=? (substring s 0 2) "./"))
                 (string->symbol (string-append ":std/ensemble/host/" (substring s 2 (string-length s)))))
                (else x))))
            ((pair? x) (cons (walk (car x)) (walk (cdr x))))
            (else x)))
         (def (read-forms path)
           (call-with-input-file (core-resolve-path path (stx-source stx))
             (lambda (port)
               (let loop ((forms []))
                 (let (x (read port))
                   (if (eof-object? x) (reverse forms)
                       (loop (cons (walk x) forms))))))))
         (let (forms (append (read-forms "base.ss") (read-forms "sender.ss") (read-forms "host.ss")))
           (unless (equal? [listens closes drains] [1 1 1])
             (error "Host resolver fixture boundaries changed" listens closes drains))
           (datum->syntax #'name
             `(module ,(stx-e #'name)
                (export #t)
                (def current-listen (make-parameter (lambda (self) (void))))
                (def current-owner-closed (make-parameter void))
                (def current-drain (make-parameter void))
                ,@forms)))))))

  (integration-host-module isolated)
  (import (prefix-in isolated isolated/))

  ;; A real SQLite book with deterministic resolver-only IO gates. The ordinary
  ;; sender's initial read remains real, as do all transport/authentication paths.
  (defclass integration-book
    ((base : AddressBook)
     (mutex : :mutex := (make-mutex))
     (entered : Channel := (make-channel 16))
     (release : Channel := (make-channel 16))
     (gated : :list := [])
     (write-gated? : :boolean := #f)
     (write-entered : Channel := (make-channel 1))
     (write-release : Channel := (make-channel 1))
     (writes : :fixnum := 0)
     (fault-host :? :string := #f)
     (fault : :t := #f)
     (reads : HashTable := (make-hash-table-string))
     (closed? : :boolean := #f)
     (close-fault : :t := #f)
     (guard-host :? Host := #f)
     (guard-result : :t := #f)
     (closes : :fixnum := 0)
     (close-witnesses : :list := [])
     (joined-before-close? : :boolean := #t))
    final: #t)

  (def (integration-read (self : integration-book) (host : :string))
    => :list
    (when (eq? (thread-local-get host-thread-key) 'resolver)
      (when self.guard-host
        (set! self.guard-result
          (with-catch identity (lambda () (self.guard-host.close) 'unexpected))))
      (let (gate?
            (do-with-lock self.mutex
               (hash-put! self.reads host (1+ (hash-ref self.reads host 0)))
               (and (member host self.gated)
                    (begin
                      ;; Acceptance rereads the learned record; gate only discovery.
                      (set! self.gated (filter (lambda (key) (not (equal? key host))) self.gated))
                      #t))))
        (when gate?
          (channel-put self.entered [host (current-thread)])
          (channel-get self.release))
        (when (and (equal? host self.fault-host) self.fault)
          (raise self.fault))))
    (when self.closed? (error "resolver touched released book"))
    (self.base.host-addresses host))

  (implement
   (Closer
    (integration-book
     (close
      (lambda (self)
        (set! self.joined-before-close? (andmap thread-dead? self.close-witnesses))
        (set! self.closes (fx1+ self.closes))
        (set! self.closed? #t)
        (self.base.close)
        (when self.close-fault (raise self.close-fault))))))
   (AddressBook
    (integration-book
     (host-addresses integration-read)
     (name-hosts
      (lambda (self alias limit: limit
                          dynamic-only: dynamic-only?
                          effective: effective?)
        (self.base.name-hosts alias limit: limit dynamic-only: dynamic-only? effective: effective?)))
     (update-host-registration!
      (lambda (self record)
        (when self.write-gated?
          (channel-put self.write-entered [(current-thread) record])
          (channel-get self.write-release))
        (when self.closed? (error "resolver wrote released book"))
        (let (retained (self.base.update-host-registration! record))
          (set! self.writes (fx1+ self.writes))
          retained)))
     (set-static-host-registration! (lambda (self host record) (self.base.set-static-host-registration! host record)))
     (limits (lambda (self) (self.base.limits))))))

  (defclass integration-fixture
    ((store : Keystore)
     (contexts : :list := [])
     (books : :list := [])
     (dids : :list := [])
     (hosts : :list := [])
     (workers : :list := []))
    final: #t)

  (def (integration-config (capacity : :fixnum := 8))
    => HostConfig
    (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                           max-connections: capacity max-streams: 16))

  (def (integration-policy (book : integration-book))
    => ResolverConfig
    (ResolverConfig address-book-limits: (book.base.limits)
                    static-answer-lifetime: 60 rpc-timeout: 1 maximum-query-duration: 3))

  (def (integration-spawn (f : integration-fixture) (thunk : :procedure))
    => :thread
    (let (worker
          (spawn/name 'host-resolver-test
            (lambda ()
              (with-catch (lambda (exn) ['error exn])
                          (lambda () ['ok (thunk)])))))
      (set! f.workers (cons worker f.workers))
      worker))

  (def (integration-join (worker : :thread))
    => :t
    (match (thread-join! worker 8 'join-timeout)
      (['ok result] result)
      (['error exn] (raise exn))
      (other (error "integration worker did not finish" other))))

  ;; Channel timed waits currently do not expire in this build. Keep observation
  ;; failures bounded without disturbing the handler gates released by teardown.
  (def (integration-observe (channel : Channel))
    => :t
    (let ((deadline (+ (current-time-seconds) 5)) (missing (gensym)))
      (let loop ()
        (let (value (channel-try-get channel missing))
          (cond
           ((not (eq? value missing)) value)
           ((>= (current-time-seconds) deadline)
            (error "integration observation timed out" channel))
           (else (thread-sleep! 0.01) (loop)))))))

  ;; Gates are released before any cleanup join. Host closes before caller-owned
  ;; fallback cleanup; tests never terminate workers or join application actors
  ;; as part of Host.close. Every test actor has its own finite receive deadline.
  (def (with-integration (proc : :procedure))
    => :void
    (using (f (integration-fixture store: (make-memory-keystore #u8(1 2 3))) : integration-fixture)
      (unwind-protect!
        (begin
          (for-each
           (lambda (_)
             (let* ((context (open-capability-context ":memory:" f.store))
                    (book (integration-book base: (new-address-book ":memory:")))
                    (did (f.store.generate-key!)))
               (set! f.contexts (cons context f.contexts))
               (set! f.books (cons book f.books))
               (set! f.dids (cons did f.dids))
               (CapabilityContext-add-root! context did)))
           [0 1 2])
          (proc f))
        (begin
          (for-each (lambda ((book :- integration-book))
                      (channel-close book.release)
                      (channel-close book.write-release)) f.books)
          (for-each (lambda ((host :- Host)) (with-catch void (lambda () (host.close)))) f.hosts)
          (for-each (lambda ((worker :- :thread))
                      (check (thread-join! worker 8 'cleanup-timeout) ? list?)) f.workers)
          (for-each (lambda ((book :- integration-book)) (book.base.close)) f.books)
          (for-each (lambda ((context :- CapabilityContext)) (context.close)) f.contexts)
          (f.store.close)))))

  (def (integration-host (f : integration-fixture) (index : :fixnum)
                        upstreams: (upstreams : :list := [])
                        capacity: (capacity : :fixnum := 8)
                        policy: (policy : :t := 'default))
    => Host
    (using (book (list-ref f.books index) : integration-book)
      (let (host
            (new-host (list-ref f.dids index) (list-ref f.contexts index) (AddressBook book)
                      config: (integration-config capacity)
                      listen: [(InetAddress localhost4 0)]
                      resolver-config: (if (eq? policy 'default) (integration-policy book) policy)
                      upstreams: upstreams))
        (set! f.hosts (cons host f.hosts))
        host)))

  (def (integration-resolver (host : Host))
    => Resolver
    (slot-ref (interface-instance-object host) 'resolver))

  (def (integration-address (host : Host))
    => Address
    (car (Network-listening (slot-ref (interface-instance-object host) 'network))))

  (def (integration-static! (book : integration-book) (did : :string) (address : Address))
    => :void
    (book.base.set-static-host-registration! did (HostRegistration host: did addresses: [address])))

  (def (integration-reads (book : integration-book) (did : :string))
    => :integer
    (do-with-lock book.mutex (hash-ref book.reads did 0)))

  (def (integration-grant! (f : integration-fixture) (from : :fixnum)
                           (to : :fixnum) (protocol : :string))
    => :void
    (using ((issuer (list-ref f.contexts from) : CapabilityContext)
            (receiver (list-ref f.contexts to) : CapabilityContext))
      (receiver.add-input-anchor!
       (issuer.grant! DELEGATE (list-ref f.dids from) (list-ref f.dids to)
                      ;; Cover Network's default 3600-second connection/stream leases.
                      protocol (+ (current-time-seconds) 7200)))))

  ;; Both directions need independent transport permission. Application request
  ;; authority is separate; replies use the request's delegated continuation.
  (def (integration-transport! (f : integration-fixture) (a : :fixnum) (b : :fixnum))
    => :void
    (for-each
     (lambda ((protocol :- :string))
       (integration-grant! f a b protocol)
       (integration-grant! f b a protocol))
     ["/network" "/ensemble/actor"]))

  (def (integration-server (f : integration-fixture) (host : Host) (count : :fixnum))
    => :thread
    (let (ready (make-channel 1))
      (let (worker
            (integration-spawn f
              (lambda ()
                (call-with-host host
                  (lambda ()
                    (register-actor! "target")
                    (channel-put ready 'ready)
                     (let loop ((remaining count) (received []))
                       (if (fxzero? remaining)
                         (reverse received)
                        ;; Fresh reply actor uses the delegated continuation.
                        (<- protocol: "/application/resolver-test" timeout: 5
                             (_ (thread-join! (spawn! (--> (!OK @message))))
                                (loop (fx1- remaining) (cons @message received)))))))))))
        (check (integration-observe ready) => 'ready)
        worker)))

  (def (integration-request (f : integration-fixture) (host : Host) (did : :string)
                            (value : :t)
                            expire: (expire :? :integer := #f)
                            admitted: (admitted :? Channel := #f))
    => :thread
    (integration-spawn f
      (lambda ()
        (call-with-host host
          (lambda ()
            (let ((deadline (or expire (+ (current-time-seconds) 5)))
                  (protocol (actor-next-interaction-protocol!)))
              (send-message!
               (Envelope source: (actor-local-peer) dest: (Handle did "target")
                         message: value protocol: "/application/resolver-test"
                         expire: deadline continue: (Continue protocol: protocol)))
              (when admitted (channel-put admitted 'admitted))
              (<- protocol: protocol timeout: (seconds->time deadline) (_ @message))))))))

  (def (integration-attempts (host : Host) (did : :string))
    => :fixnum
    (let (self (interface-instance-object host))
      (do-with-lock (slot-ref self 'mutex)
        (slot-ref (hash-get (slot-ref self 'senders) did) 'attempts))))

  ;; Publication uses the same authenticated Host/Network fixture as discovery.
  ;; Neither registry replies nor request source identities are fabricated here.
  (def (integration-publisher (f : integration-fixture)
                              (registry : Host))
    => Host
    (using (book (car f.books) :- integration-book)
      (integration-static! book (list-ref f.dids 1) (integration-address registry))
      (integration-transport! f 0 1)
      (integration-grant! f 0 1 proto:/ensemble/resolver/register)
      (let (host
            (new-host (car f.dids) (car f.contexts) (AddressBook book)
                      config: (integration-config)
                      listen: [(InetAddress localhost4 0)]
                      announced-addresses: [(DNSAddress "published.example" 443)]
                      aliases: ["published-service"]
                      registries: [(Resolver-handle (integration-resolver registry))]
                      publisher-config: (PublisherConfig rpc-timeout: 1 retry-delay-initial: .05)))
        (set! f.hosts (cons host f.hosts))
        host)))

  (def resolver-integration-test
    (test-suite "test :std/ensemble/host/resolver-integration"
      (test-case "keepalive discovers a peer through the Host resolver without an actor envelope"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (def target (integration-host f 2))
           (def client (integration-host f 0))
           (def target-did (list-ref f.dids 2))
           (def client-view (public/Host-resolver client))
           (def control (public/Host-network-control client))
           (integration-transport! f 0 1)
           (integration-transport! f 0 2)
           (integration-grant! f 0 1 proto:/ensemble/resolver)
           (public/Resolver-add-host! (public/Host-resolver registry)
                                     target-did [(integration-address target)])
           (public/Resolver-add-host! client-view (list-ref f.dids 1) [(integration-address registry)])
           (public/Resolver-add-upstream! client-view (Resolver-handle (integration-resolver registry)))
           (using (handle (public/NetworkControl-ensure-connection! control target-did) : Closer)
             (check (member target-did (public/NetworkControl-peers control)) ? pair?)
             (check (public/Resolver-lookup-addresses client-view target-did) => [(integration-address target)])
             (handle.close)))))

      (test-case "public resolver discovers plain addresses and DIDs through an administered upstream"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (def target (integration-host f 2))
           (def client (integration-host f 0))
           (def registry-view (public/Host-resolver registry))
           (def client-view (public/Host-resolver client))
           (def named-did (f.store.generate-key!))
           (def target-did (list-ref f.dids 2))
           (def target-address (integration-address target))
           (integration-transport! f 0 1)
           (integration-grant! f 0 1 proto:/ensemble/resolver)
           (public/Resolver-add-host! registry-view target-did [target-address])
           (public/Resolver-add-host! registry-view named-did [target-address]
                                      aliases: ["remote-service"])
           (public/Resolver-add-host! client-view (list-ref f.dids 1) [(integration-address registry)])
           (check (public/Resolver-add-upstream! client-view (Resolver-handle (integration-resolver registry)))
                  => #t)
           (check (public/Resolver-lookup-hosts client-view "remote-service") => [named-did])
           (check (public/Resolver-lookup-addresses client-view target-did) => [target-address])
           ;; The same public lookups now read the learned local cache.
           (check (public/Resolver-lookup-hosts client-view "remote-service") => [named-did])
           (check (public/Resolver-lookup-addresses client-view target-did) => [target-address]))))
      (test-case "publisher registers through authenticated Hosts and consumes the real receipt"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (using ((book (car f.books) :- integration-book)
                   (registry-book (list-ref f.books 1) :- integration-book))
             (set! registry-book.write-gated? #t)
             (let* ((host (integration-publisher f registry))
                    (publisher (ActorHost-lookup (Host-actor-host host) actor:/ensemble/publisher))
                    (write (integration-observe registry-book.write-entered)))
               (check (HostRegistration-host (cadr write)) => (car f.dids))
               (check (HostRegistration-aliases (cadr write)) => ["published-service"])
               (set! registry-book.write-gated? #f)
               (channel-put registry-book.write-release #t)
               ;; Longer than the RPC deadline (including integer rounding) and
               ;; first retry: a lost/rejected receipt would produce another write.
               (thread-sleep! 2.2)
               (check registry-book.writes => 1)
               (let (record (car (registry-book.base.host-addresses (car f.dids))))
                 (check (HostRegistration-aliases record) => ["published-service"])
                 (check (- (HostRegistration-expire record) (HostRegistration-issued-at record)) => 3600))
               (Host-close host)
               (check (thread-dead? (LocalActor-thread publisher)) => #t)
               (check book.closed? => #t))))))

      (test-case "Host close drains a publisher RPC before releasing its dependencies"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (using ((book (car f.books) :- integration-book)
                   (registry-book (list-ref f.books 1) :- integration-book))
             (set! registry-book.write-gated? #t)
             (let* ((host (integration-publisher f registry))
                    (publisher (ActorHost-lookup (Host-actor-host host) actor:/ensemble/publisher)))
               (integration-observe registry-book.write-entered)
               ;; Record the live owner and request workers at the actual book
               ;; release boundary, rather than inferring ordering from a sleep.
               (let (owner (interface-instance-object (slot-ref (interface-instance-object host) 'publisher)))
                 (set! book.close-witnesses
                   (cons (LocalActor-thread publisher)
                         (map (lambda (target) (slot-ref target 'worker)) (slot-ref owner 'active)))))
               (check (> (length book.close-witnesses) 1) => #t)
               (let (closer (integration-spawn f (lambda () (Host-close host))))
                 (integration-join closer)
                 (check book.joined-before-close? => #t)
                 (check (thread-dead? (LocalActor-thread publisher)) => #t)
                 (check book.closes => 1))
               (set! registry-book.write-gated? #f)
               (channel-put registry-book.write-release #t))))))

      (test-case "default owner uses this Host and leaves construction/close caller context alone"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (let* ((state (actor-local-state)) (cached (ActorState-host state))
                    (ambient (current-actor-host)) (ambient-host (current-host))
                    (host (new-host (car f.dids) (car f.contexts) (AddressBook book)
                                    config: (integration-config))))
               (set! f.hosts [host])
               (check (Resolver-handle (integration-resolver host))
                      => (Handle (car f.dids) actor:/ensemble/resolver))
               (check (ActorHost-lookup (Host-actor-host host) actor:/ensemble/resolver) ? LocalActor?)
               (check (length (ActorHost-actors (Host-actor-host host))) => 1)
               (check-eq? (ActorState-host state) cached)
               (check-eq? (current-actor-host) ambient)
               (check-eq? (current-host) ambient-host)
               (Host-close host)
               (check-eq? (ActorState-host state) cached)
               (check-eq? (current-actor-host) ambient)
               (check-eq? (current-host) ambient-host)
               (check book.closes => 1))))))

      (test-case "custom alias and disabled resolver are constructor policy, not public component views"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (def policy (integration-policy book))
             (ResolverConfig-actor-name-set! policy "/custom/resolver")
             (def host (integration-host f 0 policy: policy))
             (check (Resolver-handle (integration-resolver host)) => (Handle (car f.dids) "/custom/resolver"))
             (check (ActorHost-lookup (Host-actor-host host) actor:/ensemble/resolver) => #f)
             (def disabled (integration-host f 1 policy: #f))
             (check (slot-ref (interface-instance-object disabled) 'resolver) => #f)
             (check (ActorHost-actors (Host-actor-host disabled)) => [])))))

      (test-case "invalid policy and missing bootstrap leave supplied dependencies caller-owned"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (def mismatched (ResolverConfig address-book-limits: (AddressBookLimits maximum-lifetime: 600)))
             (check-exception (integration-host f 0 policy: mismatched) ContractViolation?)
             (check-exception (integration-host f 0 upstreams: [(Handle (cadr f.dids) actor:/ensemble/resolver)]) ContractViolation?)
             (check-exception (integration-host f 0 policy: #f upstreams: [(Handle (cadr f.dids) actor:/ensemble/resolver)]) ContractViolation?)
             (check book.closes => 0)
             (check (book.base.host-addresses (car f.dids)) => [])
             (check (CapabilityContext-get-principal (car f.contexts) (car f.dids)) ? PrivKey?)))))

      (test-case "later listener failure rolls back the registered owner without taking the book"
        (with-integration
         (lambda ((f : integration-fixture))
           (def occupied (integration-host f 1))
           (using (book (car f.books) : integration-book)
             (def failed-host #f)
             (def resolver #f)
             (def workers [])
             (def listens 0)
             (def dead-at-failure [])
             (parameterize
                 ((isolated/current-listen
                   (lambda (self)
                     (set! listens (1+ listens))
                     (set! failed-host self)
                     (set! resolver (slot-ref self 'resolver))
                     (set! workers
                       (do-with-lock (slot-ref self 'mutex)
                         (cons (slot-ref self 'scheduler-worker)
                               (hash-map (lambda (_ entry) (slot-ref entry 'shadow))
                                         (slot-ref self 'entries))))))))
               (check
                (with-catch
                 (lambda (exn)
                   (set! dead-at-failure
                     (map thread-dead? (cons (LocalActor-thread (Resolver-peer resolver)) workers)))
                   exn)
                 (lambda ()
                   (isolated/new-host/with-address-book (car f.dids) (car f.contexts) (AddressBook book)
                                     config: (integration-config)
                                     listen: [(InetAddress localhost4 0) (integration-address occupied)])))
                 ? OSError?))
             ;; No joins here: cleanup must already be complete on failure return.
             (check listens => 2)
             (check resolver ? Resolver?)
             (check (thread-dead? (LocalActor-thread (Resolver-peer resolver))) => #t)
             (check (length workers) => 2)
             (check dead-at-failure => [#t #t #t])
             (check (andmap thread-dead? workers) => #t)
             (check (slot-ref failed-host 'resolver) => #f)
             (check (slot-ref failed-host 'context) => #f)
             (check (slot-ref failed-host 'address-book) => #f)
             (check book.closes => 0)
             (check (book.base.host-addresses (car f.dids)) => [])
             (check (CapabilityContext-get-principal (car f.contexts) (car f.dids)) ? PrivKey?)
             ;; A second construction with the same dependencies still works.
             (check (integration-host f 0) ? Host?)))))

      (test-case "authenticated A registry B discovery caches once and delivers delegated replies"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (def target (integration-host f 2))
           (using ((a-book (list-ref f.books 0) : integration-book)
                   (r-book (list-ref f.books 1) : integration-book))
             (def b (list-ref f.dids 2))
             (integration-static! a-book (list-ref f.dids 1) (integration-address registry))
             (integration-static! r-book b (integration-address target))
             (integration-transport! f 0 1)
             (integration-transport! f 0 2)
             (integration-grant! f 0 1 proto:/ensemble/resolver)
             (integration-grant! f 0 2 "/application/resolver-test")
             (def host (integration-host f 0 capacity: 2 upstreams: [(Resolver-handle (integration-resolver registry))]))
             (def server (integration-server f target 3))
             (check (integration-join (integration-request f host b 'first)) => (!OK 'first))
             (check (integration-reads r-book b) => 1)
             (def learned (car (a-book.base.host-addresses b)))
             (check (HostRegistration-issued-at learned) ? exact-integer?)
              (check (integration-join (integration-request f host b 'cached)) => (!OK 'cached))
              (def sender
                (let (self (interface-instance-object host))
                  (do-with-lock (slot-ref self 'mutex)
                    (slot-ref (hash-get (slot-ref self 'senders) b) 'worker))))
              (for-each
              (lambda ((connection :- Connection))
                (when (equal? (connection.peer) b) (connection.close)))
               (Network-connections (slot-ref (interface-instance-object host) 'network)))
              ;; Finish both ends and the old sender before asking for a fresh dial.
              (for-each Connection-close
                        (Network-connections (slot-ref (interface-instance-object target) 'network)))
              (when sender (thread-join! sender 5))
              ;; Network close precedes the asynchronous Host monitor callback.
              (let ((self (interface-instance-object host))
                    (remote (interface-instance-object target))
                    (deadline (+ (current-time-seconds) 5)))
                (let loop ()
                  (unless (and (do-with-lock (slot-ref self 'mutex)
                                 (not (hash-get (slot-ref self 'connections) b)))
                               (do-with-lock (slot-ref remote 'mutex)
                                 (not (hash-get (slot-ref remote 'connections) (car f.dids)))))
                    (when (>= (current-time-seconds) deadline)
                      (error "closed connection remained in Host index"))
                    (thread-sleep! 0.01)
                    (loop))))
              (check (integration-join (integration-request f host b 'book-cache)) => (!OK 'book-cache))
             (integration-join server)
             (check (integration-reads r-book b) => 1)
             (check (a-book.base.host-addresses b) => [learned])))))

      (test-case "an upstream peer that is itself the application target uses its static addresses"
        (with-integration
         (lambda ((f : integration-fixture))
           (def target (integration-host f 1))
           (using (book (car f.books) : integration-book)
             (def b (cadr f.dids))
             (integration-static! book b (integration-address target))
             (integration-transport! f 0 1)
             (integration-grant! f 0 1 "/application/resolver-test")
             (def host (integration-host f 0 upstreams: [(Resolver-handle (integration-resolver target))]))
             (def server (integration-server f target 1))
             (check (integration-join (integration-request f host b 'direct)) => (!OK 'direct))
             (integration-join server)
             ;; Constructor bootstrap runs in the resolver owner; capture that
             ;; separately from query-handler reads.
             (check (integration-reads book b) => 1)))))

      (test-case "no upstream and a resolver storage failure are terminal, not transport retries"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (def host (integration-host f 0))
             (def missing (cadr f.dids))
             (check (integration-join (integration-request f host missing 'missing)) ? !Error?)
             (check (integration-attempts host missing) => 1)
             (set! book.fault-host (caddr f.dids))
             (set! book.fault (Error "resolver storage failed"))
             (check (integration-join (integration-request f host (caddr f.dids) 'fault)) ? !Error?)
             (check (integration-attempts host (caddr f.dids)) => 1)
             (check (integration-reads book (caddr f.dids)) => 1)))))

      (test-case "same-peer FIFO shares discovery while an independent peer progresses"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (def target (integration-host f 2))
           (using ((book (car f.books) : integration-book)
                   (r-book (cadr f.books) : integration-book))
             (def b (caddr f.dids))
             (def r (cadr f.dids))
             (integration-static! book r (integration-address registry))
             (integration-static! r-book b (integration-address target))
             (integration-transport! f 0 1)
             (integration-transport! f 0 2)
             (integration-grant! f 0 1 proto:/ensemble/resolver)
             (integration-grant! f 0 1 "/application/resolver-test")
             (integration-grant! f 0 2 "/application/resolver-test")
             (def host (integration-host f 0 upstreams: [(Resolver-handle (integration-resolver registry))]))
             (def b-server (integration-server f target 2))
             (def r-server (integration-server f registry 1))
             (set! book.gated [b])
             (def first (integration-request f host b 'first))
              (check (car (integration-observe book.entered)) => b)
             (def admitted (make-channel 1))
             (def second (integration-request f host b 'second admitted: admitted))
              (check (integration-observe admitted) => 'admitted)
             (let (self (interface-instance-object host))
               (check (do-with-lock (slot-ref self 'mutex)
                        (slot-ref (hash-get (slot-ref self 'senders) b) 'queued)) => 1))
             (check (integration-join (integration-request f host r 'independent)) => (!OK 'independent))
             (integration-join r-server)
             (channel-put book.release 'release)
             (check (integration-join first) => (!OK 'first))
             (check (integration-join second) => (!OK 'second))
              (check (integration-join b-server) => '(first second))
              (check (integration-reads book b) => 2)
              (check (integration-reads r-book b) => 1)))))

      (test-case "full minimum peer capacity refuses resolver delivery without a bypass queue"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (using ((book (car f.books) : integration-book)
                   (r-book (cadr f.books) : integration-book))
             (def b (caddr f.dids))
             (def other (f.store.generate-key!))
             (integration-static! book (cadr f.dids) (integration-address registry))
             (integration-transport! f 0 1)
             (integration-grant! f 0 1 proto:/ensemble/resolver)
             (def host (integration-host f 0 capacity: 2 upstreams: [(Resolver-handle (integration-resolver registry))]))
             (set! book.gated [b other])
             (def first (integration-request f host b 'one))
              (check (car (integration-observe book.entered)) => b)
             (def second (integration-request f host other 'two))
              (check (car (integration-observe book.entered)) => other)
             (channel-put book.release 'release)
             (channel-put book.release 'release)
             (check (integration-join first) ? !Error?)
             (check (integration-join second) ? !Error?)
             (check (integration-attempts host b) => 1)
             (check (integration-attempts host other) => 1)
             (check (integration-reads r-book b) => 0)
             (check (integration-reads r-book other) => 0)))))

      (test-case "removed bootstrap produces exhaustion without recursively discovering the upstream"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (using (book (car f.books) : integration-book)
             (def r (cadr f.dids))
             (def b (caddr f.dids))
             (integration-static! book r (integration-address registry))
             (def host (integration-host f 0 upstreams: [(Resolver-handle (integration-resolver registry))]))
             (book.base.set-static-host-registration! r #f)
             (check (integration-join (integration-request f host b 'missing-bootstrap)) ? !Error?)
             (check (integration-attempts host b) => 1)
             (check (integration-reads book b) => 1)
             ;; Startup admission plus the query's bootstrap check, no nested query.
             (check (integration-reads book r) => 2)))))

      (test-case "Host close joins detached book work after owner exit and shares a cleanup exception"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (def host (integration-host f 0))
             (def resolver (integration-resolver host))
             (def b (cadr f.dids))
             (set! book.gated [b])
             (set! book.close-fault (Error "book cleanup failed"))
             (def request (integration-request f host b 'held))
              (def entered (integration-observe book.entered))
             (def handler (cadr entered))
             (def closer (integration-spawn f (lambda () (Host-close host))))
             (def concurrent (integration-spawn f (lambda () (Host-close host))))
             ;; Actual owner completion, not a mailbox-emptiness or sleep probe.
             (thread-join! (LocalActor-thread (Resolver-peer resolver)) 5)
             (check book.closed? => #f)
             (check (thread-dead? handler) => #f)
             (check (thread-dead? closer) => #f)
             (check (thread-dead? concurrent) => #f)
             (channel-put book.release 'release)
             (check (thread-join! closer 8) => ['error book.close-fault])
             (check (thread-join! concurrent 8) => ['error book.close-fault])
             (check (thread-dead? handler) => #t)
             (check book.closed? => #t)
             (check book.closes => 1)
             (check-exception (Host-close host) (lambda (e) (eq? e book.close-fault)))
             (check book.closes => 1)
             ;; Shutdown may abandon an application request; its own finite RPC
             ;; wait finishes independently and is not joined by Host.close.
             (thread-join! request 8)))))

      (test-case "owner close failure still drains detached handlers before dependencies and preserves the exception"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (def host (isolated/new-host/with-address-book (car f.dids) (car f.contexts) (AddressBook book)
                                         config: (integration-config)
                                         resolver-config: (integration-policy book)))
             (set! f.hosts (cons host f.hosts))
             (def resolver (integration-resolver host))
             (def b (cadr f.dids))
             (def draining (make-channel 1))
             (def failure (Error "owner close failed"))
             (set! book.gated [b])
             ;; No Host sender can accidentally supply the handler drain barrier.
             (def request
               (integration-spawn f
                 (lambda ()
                   (call-with-host host
                     (lambda () (Resolver-resolve-host resolver b timeout: 3))))))
              (def handler (cadr (integration-observe book.entered)))
             (def closer
               (parameterize
                   ;; Fault at the owner-close return boundary, after its real join.
                   ;; No book-close failure can supply this exception.
                   ((isolated/current-owner-closed (lambda () (raise failure)))
                    (isolated/current-drain (lambda () (channel-put draining 'draining))))
                 (integration-spawn f (lambda () (Host-close host)))))
              (check (integration-observe draining) => 'draining)
             (check (thread-dead? (LocalActor-thread (Resolver-peer resolver))) => #t)
             (check (thread-dead? handler) => #f)
             (check (thread-join! closer 0.05 'still-draining) => 'still-draining)
             (check book.closed? => #f)
             (check (book.base.host-addresses b) => [])
             (check (CapabilityContext-get-principal (car f.contexts) (car f.dids)) ? PrivKey?)
             (channel-put book.release 'release)
             (check (thread-join! closer 8) => ['error failure])
             (check (thread-dead? handler) => #t)
             (check book.closes => 1)
             (check-exception (Host-close host) (lambda (e) (eq? e failure)))
             (check book.closes => 1)
             (thread-join! request 8)))))

      (test-case "same-Host upstream uses local routing and never waits on the target sender"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (def local (car f.dids))
             (def missing (cadr f.dids))
             ;; Admission still requires static bootstrap even for a local alias.
             ;; This deliberately unusable endpoint must never be dialed.
             (integration-static! book local (InetAddress localhost4 1))
             (def host (integration-host f 0 upstreams: [(Handle local "/local-upstream")]))
             (def ready (make-channel 1))
             (def upstream
               (integration-spawn f
                 (lambda ()
                   (call-with-host host
                     (lambda ()
                       (register-actor! "/local-upstream")
                       (channel-put ready 'ready)
                       (<- protocol: proto:/ensemble/resolver timeout: 5
                           ((? !ResolveHost?)
                            (--> (!OK (!ResolveResult query-id: (!ResolveHost-query-id @message)
                                                      status: resolver-result-not-found
                                                      registrations: []))))))))))
              (check (integration-observe ready) => 'ready)
             (check (integration-join (integration-request f host missing 'local-upstream)) ? !Error?)
             (integration-join upstream)
             (check (integration-attempts host missing) => 1)
             (check (integration-reads book missing) => 1)
             (check (Network-peers (slot-ref (interface-instance-object host) 'network)) => [])))))

      (test-case "denied resolver protocol is exhausted without application transport retries"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (using ((book (car f.books) : integration-book)
                   (r-book (cadr f.books) : integration-book))
             (def b (caddr f.dids))
             (integration-static! book (cadr f.dids) (integration-address registry))
             (integration-transport! f 0 1)
             ;; Deliberately no resolver application-protocol authority.
             (def host (integration-host f 0 upstreams: [(Resolver-handle (integration-resolver registry))]))
             (check (integration-join (integration-request f host b 'denied)) ? !Error?)
             (check (integration-attempts host b) => 1)
             (check (integration-reads book b) => 1)
             (check (integration-reads r-book b) => 0)))))

      (test-case "authenticated malformed resolver reply exhausts without caching or transport retry"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (def target (integration-host f 2))
           (using (book (car f.books) : integration-book)
             (def b (caddr f.dids))
             (integration-static! book (cadr f.dids) (integration-address registry))
              (integration-transport! f 0 1)
              (integration-transport! f 0 2)
              (integration-grant! f 0 1 proto:/ensemble/resolver)
              (integration-grant! f 0 2 "/application/resolver-test")
             (def host (integration-host f 0 upstreams: [(Handle (cadr f.dids) "/invalid-registry")]))
             (def ready (make-channel 1))
             (def upstream
               (integration-spawn f
                 (lambda ()
                   (call-with-host registry
                     (lambda ()
                       (register-actor! "/invalid-registry")
                       (channel-put ready 'ready)
                       (<- protocol: proto:/ensemble/resolver timeout: 5
                           ((? !ResolveHost?)
                             (let* ((now (current-time-seconds))
                                    (policy (integration-policy book))
                                    (reply
                                     (!ResolveResult query-id: (!ResolveHost-query-id @message)
                                       status: resolver-result-found
                                       registrations:
                                       [(host-registration->wire
                                         (HostRegistration host: b
                                           addresses: [(integration-address target)]
                                           issued-at: now expire: (+ now 60))
                                         policy)])))
                               ;; Establish that query correlation is the only defect.
                               (check (validate-resolve-result reply @message now policy) ? ResolutionResult?)
                               (!ResolveResult-query-id-set! reply "wrong-query")
                               (--> (!OK reply))))))))))
              (check (integration-observe ready) => 'ready)
             (check (integration-join (integration-request f host b 'invalid)) ? !Error?)
             (integration-join upstream)
              (check book.writes => 0)
              (check (book.base.host-addresses b) => [])
              (check (Network-peers (slot-ref (interface-instance-object target) 'network)) => [])
             (check (integration-attempts host b) => 1)
             (check (integration-reads book b) => 1)))))

      (test-case "Host close drains a handler waiting on a remote registry reply"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (using ((book (car f.books) : integration-book)
                   (r-book (cadr f.books) : integration-book))
             (def b (caddr f.dids))
             (integration-static! book (cadr f.dids) (integration-address registry))
             (integration-transport! f 0 1)
             (integration-grant! f 0 1 proto:/ensemble/resolver)
             (def host (integration-host f 0 upstreams: [(Resolver-handle (integration-resolver registry))]))
             (set! r-book.gated [b])
             (def request (integration-request f host b 'downstream))
              (check (car (integration-observe r-book.entered)) => b)
             (def resolver (integration-resolver host))
             (def raw (interface-instance-object resolver))
             (def handlers (do-with-lock (slot-ref raw 'mutex) (slot-ref raw 'workers)))
             (check (pair? handlers) => #t)
             (Host-close host)
             (check (andmap thread-dead? handlers) => #t)
             (check book.closed? => #t)
             (check r-book.closed? => #f)
             (channel-put r-book.release 'release)
             (thread-join! request 8)))))

      (test-case "expiry during remote lookup cannot dial the learned target or restart the sender"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (def target (integration-host f 2))
           (using ((book (car f.books) : integration-book)
                   (r-book (cadr f.books) : integration-book))
             (def b (caddr f.dids))
             (integration-static! book (cadr f.dids) (integration-address registry))
             (integration-static! r-book b (integration-address target))
             (integration-transport! f 0 1)
             (integration-transport! f 0 2)
             (integration-grant! f 0 1 proto:/ensemble/resolver)
             (integration-grant! f 0 2 "/application/resolver-test")
             (def policy (integration-policy book))
             (ResolverConfig-rpc-timeout-set! policy 3)
             (def host (integration-host f 0 policy: policy upstreams: [(Resolver-handle (integration-resolver registry))]))
             (set! r-book.gated [b])
             (def request (integration-request f host b 'expired expire: (+ (current-time-seconds) 2)))
              (def entered (integration-observe r-book.entered))
             (def self (interface-instance-object host))
             (def sender (do-with-lock (slot-ref self 'mutex)
                           (slot-ref (hash-get (slot-ref self 'senders) b) 'worker)))
             ;; The caller's absolute receive deadline is the clock barrier.
             (match (thread-join! request 5)
               (['error error] (check error ? Timeout?))
               (other (error "expired request unexpectedly replied" other)))
             (channel-put r-book.release 'release)
             (thread-join! (cadr entered) 5)
             (when sender (thread-join! sender 5))
             (check (book.base.host-addresses b) => [])
             (check (Network-peers (slot-ref (interface-instance-object target) 'network)) => [])))))

      (test-case "early resolver acknowledgement is not accepted-write or Host cleanup completion"
        (with-integration
         (lambda ((f : integration-fixture))
           (def registry (integration-host f 1))
           (def target (integration-host f 2))
           (using ((book (car f.books) : integration-book)
                   (r-book (cadr f.books) : integration-book))
             (def b (caddr f.dids))
             (integration-static! book (cadr f.dids) (integration-address registry))
             (integration-static! r-book b (integration-address target))
             (integration-transport! f 0 1)
             (integration-transport! f 0 2)
             (integration-grant! f 0 1 proto:/ensemble/resolver)
             (integration-grant! f 0 2 "/application/resolver-test")
             (def host (integration-host f 0 upstreams: [(Resolver-handle (integration-resolver registry))]))
             (def resolver (integration-resolver host))
             (set! book.write-gated? #t)
             (def request (integration-request f host b 'accepting))
              (def entered (integration-observe book.write-entered))
             (check (shutdown-actor (Resolver-peer resolver)) => 'shutdown)
             (check (thread-dead? (LocalActor-thread (Resolver-peer resolver))) => #f)
             (check book.closed? => #f)
             (def closer (integration-spawn f (lambda () (Host-close host))))
             (channel-put book.write-release 'release)
             (integration-join closer)
             (check (thread-dead? (car entered)) => #t)
             ;; Already-started acceptance may commit, but must not hand off a
             ;; connection after shutdown or release the book before completion.
             (check book.writes => 1)
             (check book.closes => 1)
             (check (Network-peers (slot-ref (interface-instance-object target) 'network)) => [])
             (thread-join! request 8)))))

      (test-case "resolver handler close guard fires before Host state mutation"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (def host (integration-host f 0))
             (set! book.guard-host host)
             (check (integration-join (integration-request f host (cadr f.dids) 'guard)) ? !Error?)
             (check book.guard-result ? ContractViolation?)
             (check (slot-ref (interface-instance-object host) 'closed?) => #f)
             (check book.closed? => #f)))))

      (test-case "default resolver lifetime follows a supplied short-lifetime book"
        (with-integration
         (lambda ((f : integration-fixture))
           (using (book (car f.books) : integration-book)
             (book.base.close)
             (set! book.base (new-address-book ":memory:" (AddressBookLimits maximum-lifetime: 60)))
             (def host (new-host (car f.dids) (car f.contexts) (AddressBook book)
                                 config: (integration-config)))
             (set! f.hosts [host])
             (using (policy (slot-ref (interface-instance-object host) 'resolver-config) : ResolverConfig)
               (check policy.static-answer-lifetime => 60)
               (check policy.address-book-limits => (book.base.limits)))))))

      (test-case "Host internal lookup preserves an absolute deadline already in the past"
        (with-integration
         (lambda ((f : integration-fixture))
           (def host (integration-host f 0))
           (using (book (car f.books) : integration-book)
             (check-exception
              (resolver-resolve-host/deadline (integration-resolver host) (cadr f.dids)
                                              (- (current-time-seconds) 1))
              Timeout?)
             (check (integration-reads book (cadr f.dids)) => 0)))))))))
