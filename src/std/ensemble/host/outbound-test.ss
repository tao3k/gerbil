;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Real outbound Host delivery plus deterministic bounded-admission fixtures
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import (for-syntax (only-in :gerbil/expander core-resolve-path))
          :std/test
          (only-in :gerbil/runtime/thread
                   actor-thread? __thread-locals __thread-locals-mutex)
          :std/error
          :std/interface
          :std/io
          :std/actor
          :std/log
          :std/list/walist
          (only-in :std/log/system system-log-lovel)
                         :std/sync/channel
                         :std/list/list-builder
          :std/time/time
          :std/time/timeout
          :std/net/address
          :std/crypto/pkey
          :std/encoding/zlib
          :std/vector/u8vector
           :std/ensemble/network
           (only-in :std/ensemble/network/error
                    peer-authorization-error raise-establishment-error raise-establishment-timeout)
           (only-in :std/ensemble/network/wire reason-auth-failed)
           :std/os/error
           (only-in :std/os/socket SocketConnectError? raise-socket-connect-error)
          :std/ensemble/ucan/interface
          :std/ensemble/ucan/context
          :std/ensemble/ucan/ext
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          :std/ensemble/host/addrbook
          (only-in :std/ensemble/ucan/did private-key->did)
          (only-in ./api Host Host? Host-close Host-actor-host current-host call-with-host
                   Host-network-control NetworkControl-ensure-connection!)
        (rename-in (only-in ./host new-host/with-address-book)
                   (new-host/with-address-book new-host))
          ./config
          ./thread
          ./proto
          ./resolver/interface
          ./auth
          ./codec
          ./input
          ./output)
  (export outbound-test)

  ;; Actual Host source, with exact-count boundary substitutions. Real-transport
  ;; cases below use the production new-host, not this instrumented module.
  (defsyntax (outbound-fixture-module stx)
    (syntax-case stx ()
      ((_ name host-path sender-path base-path)
       (let ((counts (make-vector 25 0)))
         (def (hook index replacement)
           (vector-set! counts index (1+ (vector-ref counts index)))
           replacement)
          (def (walk x)
            (cond
             ((equal? x '(host-default-resolver-config address-book)) #f)
             ((equal? x '(resolver-resolve-host/deadline resolver record.peer deadline))
              (hook 24 `(let (result ,x) ((test-discovered) self record) result)))
             ((equal? x '(exact (##current-time-point)))
              (hook 20 '((test-recovery-clock))))
             ((equal? x '(random-real))
              (hook 21 '((test-random))))
             ((and (pair? x) (eq? (car x) 'when)
                   (equal? (cadr x) '(and (null? streams) (null? connections) (null? senders)
                                         (null? readers) (null? tasks))))
              (hook 22 `(begin ((test-scan) self now) ,(cons (car x) (walk (cdr x))))))
             ((equal? x '(seconds->time deadline))
              (hook 23 '(test-wait-time deadline)))
            ((equal? x '(mutex-unlock! self.mutex self.close-cv))
             (hook 19 '(begin ((test-close-wait))
                             (mutex-unlock! self.mutex self.close-cv))))
            ((equal? x '(channel-get record.channel))
             (hook 16 '(begin ((test-selection-wait)) (channel-get record.channel))))
            ((equal? x '(thread-local-set! host-thread-key 'sender))
             (hook 17 '(begin (thread-local-set! host-thread-key 'sender) ((test-worker-entry)))))
            ((equal? x '(host-admit-remote! self envelope))
             (hook 18 '(begin ((test-admission)) (host-admit-remote! self envelope))))
            ((equal? x '(envelope-expired? envelope))
             (hook 0 '(envelope-expired? envelope ((test-clock)))))
            ((equal? x '(envelope-expired? (host-outbound-envelope item)))
             (hook 1 '(envelope-expired? (host-outbound-envelope item) ((test-clock)))))
            ((equal? x '(current-time-seconds))
             (hook 2 '((test-clock))))
            ((equal? x '(host-sender-establish! self record))
             (hook 3 '((test-establish) self record)))
            ((equal? x '(actor-output-send! record.output envelope key))
             (hook 4 '((test-send) record.output envelope key)))
            ((equal? x '(prepare-envelope-auth! self.context self.name envelope))
             (hook 5 '((test-prepare) self.context self.name envelope)))
            ((equal? x '(actor-output-close! owned))
             (hook 6 '((test-output-close) owned)))
            ((equal? x '(open-actor-output stream self.config.maximum-message-size
                                           self.config.actor-output-timeout))
             (hook 7 '((test-open-output) stream self.config.maximum-message-size
                       self.config.actor-output-timeout)))
            ((equal? x '(connection.open-stream! proto:/ensemble/actor lease: 'connection))
             (hook 8 '((test-open-stream) connection)))
            ((equal? x '(self.network.connect! record.peer [] lease: 'renewable))
             (hook 9 '((test-connect) self.network record.peer [])))
            ((equal? x '(self.network.connect! record.peer addrs lease: 'renewable))
             (hook 10 '((test-connect) self.network record.peer addrs)))
            ((equal? x '(self.address-book.host-addresses record.peer))
             (hook 11 '((test-book) self.address-book record.peer)))
            ((equal? x '(self.context.get-principal self.name))
             (hook 12 '((test-key) self.context self.name)))
            ((equal? x '(self.network.close))
             (hook 13 '((test-network-close) self.network)))
            ((equal? x '(self.network.listen! address))
             (hook 14 '((test-listen) self.network address)))
            ((equal? x '(self.context.close))
             (hook 15 '((test-context-close))))
            ((and (pair? x) (eq? (car x) 'import)) '(begin))
            ((and (pair? x) (eq? (car x) 'export)) '(begin))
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
                   (if (eof-object? x) (reverse forms) (loop (cons (walk x) forms))))))))
         (let (forms (append (read-forms #'base-path) (read-forms #'host-path)
                             (read-forms #'sender-path)))
            (unless (equal? counts '#(8 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 1 2 1))
             (error "Host outbound fixture boundaries changed" counts))
           (datum->syntax #'name
             `(module ,(stx-e #'name)
                (export #t)
                ;; Inline all three private modules, including their concrete
                ;; types and constructors. No production methods are rebound.
                (import :std/error
                        :std/interface
                        :std/io/interface
                        (only-in :std/log deflogger log-errors)
                        :std/net/address/types
                        :std/time/time
                        :std/actor
                         :std/sync/channel
                        :std/sync/completion
                         :std/list/list-builder
                         :std/os/error
                         (only-in :std/os/socket SocketConnectError?)
                        :std/ensemble/ucan/interface
                        (only-in :std/ensemble/address resolve-announcement-ports)
                        (only-in :std/ensemble/auth AuthorizationRequired AuthorizationRequired?
                                 with-agent-authorization)
                        :std/ensemble/host/addrbook/interface
                        (only-in :std/ensemble/host/addrbook new-address-book)
                        :std/ensemble/network
                        (only-in :std/ensemble/network/error raise-resource-limit-exceeded)
                        (only-in :std/ensemble/network/thread network-thread-key)
                        (only-in :std/string/uuid uuid-string?)
                        (only-in :std/ensemble/ucan/did normalize-did)
                        (only-in :std/ensemble/host/interface Host Host-actor-host current-host StreamHandler
                                 StreamHandler-handle-stream! &StreamHandler-handle-stream!
                                 StreamHandler-on-expire &StreamHandler-on-expire
                                 StreamHandler-on-remove &StreamHandler-on-remove
                                 Resolver-lookup-addresses &Resolver-lookup-addresses)
                        (prefix-in :std/ensemble/host/interface public/)
                        :std/ensemble/host/util
                        :std/ensemble/host/components
                        :std/ensemble/host/network
                        :std/ensemble/host/config
                        :std/ensemble/host/thread
                        :std/ensemble/host/resolver/interface
                        :std/ensemble/host/publisher/interface
                        :std/ensemble/host/supervisor/interface
                        :std/ensemble/host/supervisor/proto
                        (only-in :std/ensemble/host/supervisor/supervisor
                                 new-supervisor normalize-supervisor-config supervisor-shutdown!)
                        (only-in :std/ensemble/host/publisher/publisher
                                 new-publisher)
                        (only-in :std/ensemble/host/resolver/util normalize-resolver-config)
                        (only-in :std/ensemble/host/resolver/resolver
                                 new-resolver resolver-quiesce!
                                 resolver-resolve-host/deadline)
                        :std/ensemble/host/proto
                        :std/ensemble/host/input
                        :std/ensemble/host/auth
                        :std/ensemble/host/output)
                ,@forms
                (def test-discovered (make-parameter (lambda (self record) (void))))
                (def test-close-wait (make-parameter void))
                (def test-selection-wait (make-parameter void))
                (def test-worker-entry (make-parameter void))
                (def test-admission (make-parameter void))
                 (def test-clock (make-parameter current-time-seconds))
                 (def test-recovery-clock (make-parameter (lambda () (exact (##current-time-point)))))
                 (def test-random (make-parameter random-real))
                 (def test-scan (make-parameter (lambda (self now) (void))))
                 (def (test-wait-time (deadline : :real)) => :time
                   (seconds->time (+ (##current-time-point)
                                     (max 0 (- deadline ((test-recovery-clock)))))))
                (def test-establish (make-parameter host-sender-establish!))
                (def test-send (make-parameter actor-output-send!))
                (def test-prepare (make-parameter prepare-envelope-auth!))
                (def test-output-close (make-parameter actor-output-close!))
                (def test-open-output (make-parameter open-actor-output))
                (def test-open-stream
                  (make-parameter
                   (lambda (connection)
                     (Connection-open-stream! connection proto:/ensemble/actor
                                              lease: 'connection))))
                (def test-connect
                  (make-parameter
                   (lambda (network peer addrs)
                     (Network-connect! network peer addrs lease: 'renewable))))
                (def test-book
                  (make-parameter
                   (lambda (book peer) (AddressBook-host-addresses book peer))))
                (def test-key
                  (make-parameter
                   (lambda (context host)
                     (CapabilityContext-get-principal context host))))
                (def test-network-close (make-parameter Network-close))
                (def test-listen (make-parameter Network-listen!))
                (def test-context-close (make-parameter void)))))))))

  (outbound-fixture-module fixture "host.ss" "sender.ss" "base.ss")
  (import (prefix-in fixture f/)
          (only-in fixture host-sender-peer host-sender? host-sender-stream
                   host-sender-stream-set! host-sender-stream-closed?))

  ;; One owner outlives every observation and finalizer in a component fixture.
  ;; A timed-out join keeps both the handle and its borrowed resources reachable.
  (defstruct fixture-owner
    ((mutex : :mutex)
     (workers : HashTable)
     (gates : HashTable)
     (transports : HashTable)
      (releases : List)
      (resources : List)
      (stopping? : :boolean)
      (gate-timeouts : :fixnum))
    final: #t transparent: #f)
  (defstruct fixture-transport
    ((value : :t) (close : :procedure) (expected : :t) (worker :? :thread)))
  (def current-fixture-owner (make-parameter #f))
  (def retained-fixtures [])

  (def (remember-worker! (worker : :thread)) => :thread
    (using (owner (current-fixture-owner) :- fixture-owner)
      (do-with-lock owner.mutex (hash-put! owner.workers worker #t)))
    worker)

  (def (start-worker (thunk : :procedure)) => :thread
    (remember-worker! (spawn-thread thunk)))

  (def (on-fixture-stop! (release : :procedure)) => :void
    (using (owner (current-fixture-owner) :- fixture-owner)
      (do-with-lock owner.mutex
        (set! owner.releases (cons release owner.releases)))))

  (def (own-resource! (value : :t) (close : :procedure)) => :t
    (using (owner (current-fixture-owner) :- fixture-owner)
      (set! owner.resources (cons (lambda () (close value)) owner.resources)))
    value)

  (def (own-transport! (value : :t) (close : :procedure)
                       (expected : :t := 'closed)) => :t
    (using (owner (current-fixture-owner) :- fixture-owner)
      (hash-put! owner.transports value (fixture-transport value close expected #f)))
    value)

  (def (transport-worker (transport : fixture-transport)) => :thread
    (using (owner (current-fixture-owner) :- fixture-owner)
      (do-with-lock owner.mutex
        (unless transport.worker
          (set! transport.worker
            (spawn-thread
             (lambda ()
               (with-catch (lambda (e) ['failed e])
                 (lambda () (transport.close transport.value) 'closed)))))
          (hash-put! owner.workers transport.worker #t))
        transport.worker)))

  (def (take (channel : Channel)) => :t
    (using (owner (current-fixture-owner) :- fixture-owner)
      (if (do-with-lock owner.mutex
            (hash-put! owner.gates channel #t)
            owner.stopping?)
        'fixture-stop
         (let (value (channel-get channel 5 'gate-timeout))
           (when (eq? value 'gate-timeout)
             ;; Production may catch this exception and settle a delivery. Keep
             ;; independent evidence so its expected failure cannot pass the test.
             (do-with-lock owner.mutex
               (set! owner.gate-timeouts (fx+ owner.gate-timeouts 1)))
             (error "outbound fixture gate timeout"))
          value))))

  (def (join (worker : :thread) (timeout : :real := 8)) => :t
    (remember-worker! worker)
    (let (result (thread-join! worker timeout 'join-timeout))
      (when (eq? result 'join-timeout) (error "outbound worker join timeout; handle retained"))
      result))

  (def (close-owned! (value : :t)) => :void
    (using ((owner (current-fixture-owner) :- fixture-owner)
            (transport (hash-ref owner.transports value) :- fixture-transport))
      (check (join (transport-worker transport)) => transport.expected)))

  (def (finish-fixture! (owner : fixture-owner)) => :void
    (let ((failure #f) (incomplete? #f) (joined (make-hash-table-eq))
          (timeout (gensym 'cleanup-timeout)))
      (def (attempt (thunk : :procedure)) => :void
        (with-catch (lambda (e) (unless failure (set! failure e))) thunk))
      (let (gates (do-with-lock owner.mutex
                     (set! owner.stopping? #t)
                     (hash-keys owner.gates)))
        (for-each (lambda (gate) (channel-put gate 'fixture-stop)) gates))
      (for-each attempt owner.releases)
      (hash-for-each (lambda (_ transport) (transport-worker transport)) owner.transports)
      (let (deadline (seconds->time (+ (##current-time-point) 8)))
        (let loop ()
          (let (pending
                (do-with-lock owner.mutex
                  (filter (lambda (worker) (not (hash-get joined worker)))
                          (hash-keys owner.workers))))
            (unless (null? pending)
              (for-each
               (lambda (worker)
                 (with-catch
                  (lambda (e)
                    (if (thread-dead? worker)
                      (unless failure (set! failure e))
                      (set! incomplete? #t)))
                  (lambda ()
                    (when (eq? (thread-join! worker deadline timeout) timeout)
                      (set! incomplete? #t))))
                 (hash-put! joined worker #t))
               pending)
              (unless incomplete? (loop))))))
      (when incomplete?
        (set! retained-fixtures (cons owner retained-fixtures))
        (error "Fixture workers did not finish; handles and resources retained"))
      (hash-for-each
       (lambda (_ (transport : fixture-transport))
         (attempt (lambda () (check (thread-join! transport.worker) => transport.expected))))
       owner.transports)
      (attempt
       (lambda ()
         (unless (zero? (do-with-lock owner.mutex owner.gate-timeouts))
           (error "fixture watchdog fired instead of an intended gate release"))))
      (for-each attempt owner.resources)
      (when failure (raise failure))))

  (def (await (predicate : :procedure)) => :void
    (let (end (+ (##current-time-point) 5))
      (let loop ()
        (unless (predicate)
          (when (> (##current-time-point) end) (error "outbound observation timeout"))
          (thread-sleep! .001)
          (loop)))))

  (def (host-state (host : Host)) => :t
    (interface-instance-object host))

  (def (ensure-peer! (host : Host)
                     (peer : :string))
    => Closer
    (NetworkControl-ensure-connection! (Host-network-control host) peer))

  (def (readers (host : Host)) => List
    (do-with-lock (slot-ref (host-state host) 'mutex)
      (hash-values (slot-ref (host-state host) 'readers))))

  (def (senders (host : Host)) => List
    (do-with-lock (slot-ref (host-state host) 'mutex)
      (hash-values (slot-ref (host-state host) 'senders))))

  (def (sender-for (host : Host) (peer : :string)) => :t
    (do-with-lock (slot-ref (host-state host) 'mutex)
       (hash-get (slot-ref (host-state host) 'senders) peer)))

  (def (active-senders (host : Host)) => List
    (do-with-lock (slot-ref (host-state host) 'mutex)
      (filter (lambda (record) (slot-ref record 'worker))
              (hash-values (slot-ref (host-state host) 'senders)))))

  ;; Advance only the fixture's wall clock and wake the existing scheduler/CV
  ;; waiters. No timer thread or real retry/cooldown/idle delay is necessary.
  (def (set-clock! (host : Host) (clock :~ box?) (now : :real)) => :void
    (do-with-lock (slot-ref (host-state host) 'mutex)
      (set-box! clock now)
      (condition-variable-broadcast! (slot-ref (host-state host) 'scheduler-cv))))

  (def (await-scan (scans : Channel) (now : :real)) => :void
    (let loop ()
      (when (< (take scans) now) (loop))))

  (def (send-request! (host : Host) (peer : :string) (message : :t) (expire : :integer)) => :void
    (ActorHost-send! (host.actor-host)
      (Envelope source: (LocalActor (current-thread)) dest: (Handle peer "target")
                message: message protocol: "/application/allowed" expire: expire
                continue: (Continue protocol: "/reply"))))

  (def (config (connections : :fixnum := 8) (streams : :fixnum := 4)
               (queue-limit : :fixnum := 256) (attempts : :fixnum := 3)) => HostConfig
    (normalize-host-config
     (HostConfig memory-budget: (expt 2 28) maximum-message-size: 1020
                  outbound-queue-limit: queue-limit recovery-attempts: attempts)
     max-connections: connections max-streams: streams))

  ;; Generate keys after opening contexts, then trust only the local root. Real
  ;; transport anchors are installed independently of application authority.
  (def (with-components (proc : :procedure)) => :void
    (let (owner (fixture-owner (make-mutex) (make-hash-table-eq)
                               (make-hash-table-eq) (make-hash-table-eq) [] [] #f 0))
      (parameterize ((current-fixture-owner owner))
        (unwind-protect!
          (using ((store (own-resource! (make-memory-keystore #u8(1 2 3)) Keystore-close) : Keystore)
                  (context-a (own-resource! (open-capability-context ":memory:" store)
                                            CapabilityContext-close) : CapabilityContext)
                  (context-b (own-resource! (open-capability-context ":memory:" store)
                                            CapabilityContext-close) : CapabilityContext)
                  (book-a (own-resource! (new-address-book ":memory:") AddressBook-close) : AddressBook)
                  (book-b (own-resource! (new-address-book ":memory:") AddressBook-close) : AddressBook))
            (let ((a (store.generate-key!)) (b (store.generate-key!)))
              (context-a.add-root! a)
              (context-b.add-root! b)
              (proc context-a context-b book-a book-b a b (+ (current-time-seconds) 7200))))
          (finish-fixture! owner)))))

  ;; Two production Hosts with independent authorities: A dials B from its
  ;; address book, B's empty book proves connection reuse needs no lookup.
  (def (with-real-hosts (proc : :procedure)
                        (constructor-a : :procedure := new-host)
                        (constructor-b : :procedure := new-host)) => :void
    (with-components
     (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
              (book-a : AddressBook) (book-b : AddressBook) a b expiry)
       (for-each
        (lambda (protocol)
          (context-b.add-input-anchor! (context-a.grant! DELEGATE a b protocol expiry)))
        ["/network" "/ensemble/actor" "/application/allowed"])
       (for-each
        (lambda (protocol)
          (context-a.add-input-anchor! (context-b.grant! DELEGATE b a protocol expiry)))
        ["/network" "/ensemble/actor"])
       (using (host-b (own-transport!
                        (constructor-b b context-b book-b config: (config) resolver-config: #f
                                 listen: [(InetAddress localhost4 0)])
                       Host-close) : Host)
         (let (address
               (car (Network-listening (slot-ref (host-state host-b) 'network))))
           (book-a.set-static-host-registration! b
             (HostRegistration host: b addresses: [address] aliases: []
                               issued-at: #f expire: #f))
           (using (host-a (own-transport!
                            (constructor-a a context-a book-a config: (config) resolver-config: #f)
                           Host-close) : Host)
             (proc host-a host-b book-a book-b context-a context-b a b expiry)))))))

  (def (unexpected . args) (error "unexpected fixture operation"))

  (defclass FakeConnection ((peer : :string) (closed? : :boolean := #f)) final: #t)
  (implement
   (Closer
    (FakeConnection
     (close (lambda (self) (set! self.closed? #t)))))
   (NetworkTimeout
    (FakeConnection
     (set-input-timeout! unexpected)
     (set-output-timeout! unexpected)))
   (Connection
    (FakeConnection
     (peer (lambda (self) self.peer))
     (network unexpected)
     (address unexpected)
     (peer-address unexpected)
     (direction unexpected)
     (expire unexpected)
     (open-stream! unexpected))))

  ;; Application stream metadata for deterministic monitor/idle ownership tests.
  (defclass FakeUserStream
    ((connection :- Connection))
    final: #t)
  (implement
   (Closer
    (FakeUserStream
     (close unexpected)))
   (NetworkTimeout
    (FakeUserStream
     (set-input-timeout! unexpected)
     (set-output-timeout! unexpected)))
   (Stream
    (FakeUserStream
     (connection (lambda (self) self.connection))
     (protocol (lambda (_) "/application/stream"))
     (direction (lambda (_) DIRECTION-OUT))
     (id unexpected)
     (expire unexpected)
     (reader unexpected)
     (writer unexpected))))

  ;; A dedicated outbound stream backed by memory: real MessageWriter and
  ;; compression run against it, while the deadline and close state remain
  ;; observable. No reader is ever constructed for it.
  (defstruct FakeOutStream
    ((connection : Connection)
     (sink     : BufferedWriter)
     (deadline : :t)
     (closed?  : :boolean)))
  (implement
   (Closer
    (FakeOutStream
     (close (lambda (self) (set! self.closed? #t)))))
   (NetworkTimeout
    (FakeOutStream
     (set-input-timeout! unexpected)
     (set-output-timeout! (lambda (self timeout) (set! self.deadline timeout)))))
   (Stream
    (FakeOutStream
     (connection (lambda (self) self.connection))
     (id (lambda (_) 1))
     (direction (lambda (_) DIRECTION-OUT))
     (protocol (lambda (_) proto:/ensemble/actor))
     (expire (lambda (_) 0))
     (reader (lambda (_) (error "outbound fixture stream has no reader")))
     (writer (lambda (self) (Writer self.sink))))))

  (def (new-fake-stream (peer : :string) (connection :? Connection := #f)) => Stream
    (Stream (FakeOutStream (or connection (Connection (FakeConnection peer: peer)))
                           (open-buffered-writer #f) #f #f)))

  ;; Inbound fixture stream carrying one real compressed envelope, for the
  ;; constructor-failure case; the reader observes clean EOF after dispatch.
  (defstruct FakeInStream
    ((connection : Connection)
     (source     : Reader)
     (closed?    : :boolean)))
  (implement
   (Closer
    (FakeInStream
     (close (lambda (self) (set! self.closed? #t)))))
   (NetworkTimeout
    (FakeInStream
     (set-input-timeout! unexpected)
     (set-output-timeout! unexpected)))
   (Stream
    (FakeInStream
     (connection (lambda (self) self.connection))
     (id (lambda (_) 1))
     (direction (lambda (_) DIRECTION-IN))
     (protocol (lambda (_) proto:/ensemble/actor))
     (expire (lambda (_) 0))
     (reader (lambda (self) self.source))
     (writer unexpected))))

  (def (compressed-envelope (envelope : Envelope) (key : PrivKey)) => :u8vector
    (using (sink (open-buffered-writer #f) : BufferedWriter)
      (using (zip (open-deflate-writer sink) : DeflateWriter)
        (using (messages (open-message-writer zip 1020) : MessageWriter)
          (unwind-protect!
            (begin
              (encode-envelope-frame! messages envelope key)
              (messages.flush)
              (zip.flush)
              (get-memory-output-u8vector sink #f))
            (messages.close))))))

  (def (monitor (host : Host)) => NetworkMonitor
    (slot-ref (host-state host) 'monitor))

  ;; A fixture Host over the real Network constructor with instrumented
  ;; outbound boundaries; hooks default to the production behavior.
  (def (with-fixture-host (did : :string)
                          (context : CapabilityContext)
                          (book : AddressBook)
                          (config : HostConfig)
                          (proc : :procedure))
    => :void
    (let (host (own-transport! (f/new-host/with-address-book did context book config: config)
                               (lambda (h) (Host-close h))))
      (proc host)))

  ;; Deterministic fake establishment: one owned output over a memory stream,
  ;; never touching the Network, the AddressBook or the monitor callback.
  (def (fake-establish (self : :t) (record : :t))
    => (Values :symbol ActorOutput)
    (values 'ok (open-actor-output (new-fake-stream (host-sender-peer record))
                                   1020 5)))

  ;; Transport-only fixtures need a route now that an empty book invokes discovery.
  (def (fake-book (book : AddressBook) (peer : :string)) => List
    [(HostRegistration host: peer addresses: [(InetAddress localhost4 12345)])])

  (def (fixture-did (seed : :fixnum)) => :string
    (let (key (bytes->ed25519-private-key (make-u8vector 32 seed)))
      (unwind-protect (private-key->did key)
        (foreign-release! (PrivKey-key key)))))

  (defclass (outbound-log-sink BasicLogger) ((records : Channel)) final: #t)
  (defmethod {log outbound-log-sink}
    (lambda ((self : outbound-log-sink) (entry : Record))
      (when (member entry.source '["/ensemble/host" "/ensemble/network"])
        (channel-try-put self.records entry))
      (void))
    interface: Logger)
  (defmethod {start! outbound-log-sink} void interface: LogSink)
  (defmethod {stop! outbound-log-sink} void interface: LogSink)
  (@implement Logger outbound-log-sink)
  (@implement LogSink outbound-log-sink)
  ;; System sinks are retained; bound the capture and silence it between runs.
  (def outbound-log-capture
    (outbound-log-sink name: "/ensemble/host/outbound-test"
                       level: (fx1- CRITICAL) records: (make-channel 256)))

  (def outbound-test
    (test-suite "Host outbound integration"
      (test-case "actor stream refusal returns to the caller after one OPEN"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((opens 0) (sends 0)
                 (connection (Connection (FakeConnection peer: b)))
                 (refusal (peer-authorization-error 'test "denied" reason-auth-failed
                                                    b proto:/ensemble/actor expiry)))
             (parameterize ((f/test-book fake-book)
                            (f/test-connect (lambda args connection))
                            (f/test-open-stream
                             (lambda (_) (set! opens (1+ opens)) (raise refusal)))
                            (f/test-send (lambda args (set! sends (1+ sends)) (values 'sent #f))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (send-request! host b 'denied expiry)
                   (using (reply (thread-receive 5 #f) : Envelope)
                     (check-eq? (!TransportAuthorizationError-cause reply.message) refusal))
                   (check opens => 1)
                   (check sends => 0))))))))

      (test-case "keepalive retains only the connection and last close restores its original idle deadline"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (exact (##current-time-point))) (clock (box start))
                  (scans (make-channel)) (sent (make-channel)) (host #f)
                  (connection (Connection (FakeConnection peer: b))) (actor-stream #f) (dials 0))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-scan (lambda (self now) (channel-put scans now)))
                            (f/test-book fake-book)
                            (f/test-connect
                             (lambda args
                               (set! dials (1+ dials))
                               (unless (hash-key? (slot-ref (host-state host) 'activity) connection)
                                 (NetworkMonitor-on-open-connection (monitor host) connection))
                               connection))
                            (f/test-open-stream (lambda (conn) (new-fake-stream b conn)))
                            (f/test-send
                             (lambda ((output : ActorOutput) envelope key)
                               (set! actor-stream output.stream)
                               (channel-put sent #t)
                               (values 'sent #f))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((value : Host))
                   (set! host value)
                   (using ((first (ensure-peer! host b) : Closer)
                           (second (ensure-peer! host b) : Closer))
                     (check dials => 1)
                     (send-request! host b 'activity expiry)
                     (take sent)
                     (await (lambda () (f/host-sender-waiting? (sender-for host b))))
                     (set-clock! host clock (+ start 301))
                     (await (lambda () (FakeOutStream-closed? (interface-instance-object actor-stream))))
                     (await (lambda () (null? (active-senders host))))
                     (check (FakeConnection-closed? (interface-instance-object connection)) => #f)
                     (first.close)
                     (first.close)
                     (set-clock! host clock (+ start 302))
                     (await-scan scans (+ start 302))
                     (check (FakeConnection-closed? (interface-instance-object connection)) => #f)
                     (let (before dials)
                       (second.close)
                       (await (lambda () (FakeConnection-closed? (interface-instance-object connection))))
                       (check dials => before))))))))))

      (test-case "keepalive recovery preserves cooldown across short connections and resets after stable readiness"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((clock (box (exact (##current-time-point)))) (host #f) (mode 'ok)
                 (entered (make-channel)) (scans (make-channel)) (dials 0))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-random (lambda () 1))
                            (f/test-scan (lambda (self now) (channel-put scans now)))
                            (f/test-book fake-book)
                            (f/test-connect
                             (lambda args
                               (set! dials (1+ dials))
                               (channel-put entered dials)
                               (case mode
                                 ((timeout) (raise-establishment-timeout keepalive-test #f))
                                 ((denied) (raise (AuthorizationFailure "test refusal")))
                                 (else
                                  (let (connection (Connection (FakeConnection peer: b)))
                                    (NetworkMonitor-on-open-connection (monitor host) connection)
                                    connection))))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((value : Host))
                   (set! host value)
                   (using (handle (ensure-peer! host b) : Closer)
                     (check (take entered) => 1)
                     (await (lambda () (null? (active-senders host))))
                     (def record (sender-for host b))
                     (def original (f/host-sender-keepalive-connection record))
                     (set! mode 'timeout)
                     (NetworkMonitor-on-close-connection (monitor host) original)
                     (for-each
                      (lambda (n)
                        (check (take entered) => n)
                        (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                        (set-clock! host clock (f/host-sender-retry-at record)))
                      [2 3])
                     (check (take entered) => 4)
                     (await (lambda () (null? (active-senders host))))
                     (check (f/host-sender-cooldown record) => 5)
                     (check (hash-length (f/host-sender-keepalives record)) => 1)
                     (set! mode 'ok)
                     (set-clock! host clock (f/host-sender-cooldown-until record))
                     (check (take entered) => 5)
                     (await (lambda () (and (f/host-sender-keepalive-connection record)
                                            (not (f/host-sender-worker record)))))
                     (check (f/host-sender-cooldown record) => 5)
                     ;; Late notification for the old connection cannot clear the replacement.
                     (def replacement (f/host-sender-keepalive-connection record))
                     (NetworkMonitor-on-close-connection (monitor host) original)
                     (check-eq? (f/host-sender-keepalive-connection record) replacement)
                     (set! mode 'denied)
                     (set-clock! host clock (+ (unbox clock) 1))
                     (NetworkMonitor-on-close-connection (monitor host) replacement)
                     (check (take entered) => 6)
                     (await (lambda () (null? (active-senders host))))
                     (check (f/host-sender-cooldown record) => 10)
                     (set! mode 'ok)
                     (set-clock! host clock (f/host-sender-cooldown-until record))
                     (check (take entered) => 7)
                     (await (lambda () (and (f/host-sender-keepalive-connection record)
                                            (not (f/host-sender-worker record)))))
                     (let (since (f/host-sender-keepalive-since record))
                       (set-clock! host clock (+ since 299))
                       (await-scan scans (+ since 299))
                       (check (f/host-sender-cooldown record) => 10)
                       (set-clock! host clock (+ since 300))
                       (await-scan scans (+ since 300))
                       (check (f/host-sender-cooldown record) => 0)
                       (check (f/host-sender-retry-base record) => 1/4))
                     (check dials => 7)
                     (handle.close)))))))))

      (test-case "releasing the last keepalive interrupts retry waiting without another attempt"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((clock (box (exact (##current-time-point)))) (host #f)
                 (scans (make-channel)) (dials 0))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-scan (lambda (self now) (channel-put scans now)))
                            (f/test-book fake-book)
                            (f/test-connect
                             (lambda args
                               (set! dials (1+ dials))
                               (if (> dials 1)
                                 (raise-establishment-timeout keepalive-release-test #f)
                                 (let (connection (Connection (FakeConnection peer: b)))
                                   (NetworkMonitor-on-open-connection (monitor host) connection)
                                   connection)))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((value : Host))
                   (set! host value)
                   (using (handle (ensure-peer! host b) : Closer)
                     (await (lambda () (null? (active-senders host))))
                     (def record (sender-for host b))
                     (NetworkMonitor-on-close-connection (monitor host) (f/host-sender-keepalive-connection record))
                     (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                     (handle.close)
                     (await (lambda () (null? (active-senders host))))
                     (set-clock! host clock (+ (unbox clock) 100))
                     (await-scan scans (unbox clock))
                     (check dials => 2)
                     (check (hash-length (f/host-sender-keepalives record)) => 0)))))))))

      (test-case "active keepalives prevent peer-state eviction and independent release frees capacity"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((host #f) (c (fixture-did 3)) (d (fixture-did 4)))
             (parameterize ((f/test-book fake-book)
                            (f/test-connect
                             (lambda (network peer addresses)
                               (let (connection (Connection (FakeConnection peer: peer)))
                                 (NetworkMonitor-on-open-connection (monitor host) connection)
                                 connection))))
               (with-fixture-host a context-a book-a (config 2)
                 (lambda ((value : Host))
                   (set! host value)
                   (using ((first (ensure-peer! host b) : Closer)
                           (second (ensure-peer! host c) : Closer))
                     (await (lambda () (null? (active-senders host))))
                     (check-exception (ensure-peer! host d) ResourceLimitExceeded?)
                     (first.close)
                     (using (third (ensure-peer! host d) : Closer)
                       (first.close)
                       (check (sender-for host b) => #f)
                       (check (length (senders host)) => 2)
                       (second.close)
                       (third.close))))))))))

      (test-case "concurrent pending keepalives share a terminal failure and leave no background interest"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((clock (box (exact (##current-time-point)))) (entered (make-channel))
                 (gate (make-channel)) (scans (make-channel)) (dials 0)
                 (failure (AuthorizationFailure "test denied")))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-scan (lambda (self now) (channel-put scans now)))
                            (f/test-book fake-book)
                            (f/test-connect
                             (lambda args
                               (set! dials (1+ dials))
                               (channel-put entered #t)
                               (take gate)
                               (raise failure))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (def first (start-worker (lambda () (with-catch values (lambda () (ensure-peer! host b))))))
                   (take entered)
                   (def second (start-worker (lambda () (with-catch values (lambda () (ensure-peer! host b))))))
                   (def record (sender-for host b))
                   (await (lambda () (= (hash-length (f/host-sender-keepalives record)) 2)))
                   (channel-put gate #t)
                   (check-eq? (join first) failure)
                   (check-eq? (join second) failure)
                   (await (lambda () (null? (active-senders host))))
                   (check (hash-length (f/host-sender-keepalives record)) => 0)
                   (set-clock! host clock (f/host-sender-cooldown-until record))
                   (await-scan scans (unbox clock))
                   (check dials => 1))))))))

      (test-case "shutdown fails pending keepalives before joining their establishment worker"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((entered (make-channel)) (gate (make-channel)))
             (parameterize ((f/test-book fake-book)
                            (f/test-connect
                             (lambda args
                               (channel-put entered #t)
                               (take gate)
                               (raise-io-closed keepalive-shutdown-test "setup released"))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (def caller (start-worker (lambda () (with-catch values (lambda () (ensure-peer! host b))))))
                   (take entered)
                   (def closer (start-worker (lambda () (host.close))))
                   (check (join caller) ? Closed?)
                   (check (slot-ref (host-state host) 'close-done?) => #f)
                   (channel-put gate #t)
                   (check (join closer) ? void?)
                   (check (senders host) => []))))))))

      (test-case "late found discovery is fenced before dial on expiry and Host close"
        (for-each
         (lambda (mode)
           (with-components
            (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                     (book-a : AddressBook) (book-b : AddressBook) a b expiry)
              (def clock (box (exact (##current-time-point))))
              (def entered (make-channel 1))
              (def release (make-channel 1))
              (def stopped (make-channel 1))
              (def dials 0)
              (book-a.set-static-host-registration! b
                (HostRegistration host: b addresses: [(InetAddress localhost4 12345)]))
              (parameterize
                  ((f/test-clock (lambda () (exact (floor (unbox clock)))))
                   (f/test-recovery-clock (lambda () (unbox clock)))
                   ;; Only the sender's initial read misses. The real local
                   ;; resolver accepts the existing static record and returns found.
                   (f/test-book (lambda args []))
                   (f/test-discovered
                    (lambda (self record)
                      (channel-put entered record)
                      (take release)))
                   (f/test-connect
                    (lambda args (set! dials (1+ dials)) (error "late discovery dial")))
                   (f/test-network-close
                    (lambda (network) (Network-close network) (channel-put stopped 'stopped))))
                (using (host (own-transport!
                             (f/new-host/with-address-book a context-a book-a config: (config)
                                         resolver-config: (ResolverConfig))
                             Host-close) : Host)
                  (send-request! host b 'held (+ (current-time-seconds) 10))
                  (def record (take entered))
                  (def worker (remember-worker! (f/host-sender-worker record)))
                  (def closer #f)
                  (if (eq? mode 'expired)
                    (set-clock! host clock (+ (unbox clock) 20))
                    (begin
                      (set! closer (remember-worker! (spawn-thread (lambda () (host.close)))))
                      (check (take stopped) => 'stopped)))
                  (channel-put release 'release)
                  (join worker)
                  (when closer (join closer))
                  (check dials => 0)
                  (check (thread-dead? worker) => #t))))))
         '(expired closed)))

      (test-case "successful publication permits rediscovery on the same sender worker"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook) a b expiry)
           (def clock (box (exact (##current-time-point))))
           (def parked #f)
           (def released? #f)
           (def queries 0)
           (def published [])
           (def record #f)
           (def address (InetAddress localhost4 12345))
           (on-fixture-stop! (lambda () (set! released? #t)))
           (book-a.set-static-host-registration! b
             (HostRegistration host: b addresses: [address]))
           (parameterize
               ((f/test-recovery-clock (lambda () (unbox clock)))
                ;; Force the sender's cached-route miss, not the local resolver's.
                (f/test-book (lambda args []))
                (f/test-discovered
                 (lambda (self sender) (set! queries (1+ queries))))
                (f/test-connect
                 (lambda (network peer addrs)
                   (check addrs => [address])
                   (Connection (FakeConnection peer: peer))))
                (f/test-establish
                 (lambda (self sender)
                   (set! record sender)
                   ;; Retry uses virtual time; the real resolver validates its
                   ;; deadline against real time at this handoff.
                   (set-box! clock (exact (##current-time-point)))
                   (f/host-sender-connect self sender)
                   (fake-establish self sender)))
                (f/test-send
                 (lambda (output envelope key)
                   ;; Establishment alone must not renew the discovery budget.
                   (check (f/host-sender-discovered? record) => #t)
                   (let-values (((status result) (actor-output-send! output envelope key)))
                     (check status => 'sent)
                     (when (eq? status 'sent)
                       (set! published (cons (Envelope-message envelope) published)))
                     (values status result))))
                (f/test-selection-wait
                 (lambda ()
                   (unless parked
                     (set! parked (current-thread))
                     (await (lambda () released?))))))
             (using (host (own-transport!
                          (f/new-host/with-address-book a context-a book-a config: (config)
                                      resolver-config: (ResolverConfig))
                          Host-close) : Host)
               (send-request! host b 'initial expiry)
               (await (lambda () parked))
               (def worker (remember-worker! parked))
               (def original record)
               (check-eq? (f/host-sender-worker record) worker)
               (check queries => 1)
               (check published => '(initial))
               (check (f/host-sender-discovered? record) => #f)
               (check (f/host-sender-attempts record) => 0)
               ;; Admission completes before exact-stream closure. The gate keeps
               ;; this worker from seeing an empty stale queue and retiring.
               (send-request! host b 'successor expiry)
               (check (f/host-sender-queued record) => 1)
               (NetworkMonitor-on-close-stream (monitor host) (host-sender-stream record))
               (check (host-sender-stream-closed? record) => #t)
               (set! released? #t)
               (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
               (check-eq? (f/host-sender-worker record) worker)
               (set-clock! host clock (f/host-sender-retry-at record))
               (await (lambda () (and (= (length published) 2)
                                     (f/host-sender-waiting? record))))
               (check-eq? record original)
               (check-eq? (sender-for host b) original)
               (check-eq? (f/host-sender-worker record) worker)
               (check queries => 2)
               (check (reverse published) => '(initial successor))
               (check (f/host-sender-discovered? record) => #f)
               (check (f/host-sender-attempts record) => 0)
               (check (f/host-sender-cooldown record) => 0)
               (check (f/host-sender-cooldown-until record) => 0)
               (check (f/host-sender-failure record) => #f)
               (check (thread-receive 0 'nothing) => 'nothing)
               (close-owned! host))))))

      (test-case "retry classification requires setup provenance and a transient connect errno"
        (for-each
         (lambda (errno)
           (let* ((cause (with-catch identity (lambda () (raise-socket-connect-error host-retry-test errno))))
                  (failure (with-catch identity (lambda () (raise-establishment-error host-retry-test 'connect cause)))))
             (check (f/host-sender-retryable? cause) => #f)
             (check (f/host-sender-retryable? failure)
                    => (and (memv errno [ECONNREFUSED ECONNRESET ECONNABORTED EHOSTUNREACH ENETUNREACH ENETDOWN ETIMEDOUT]) #t))))
         [ECONNREFUSED ECONNRESET ECONNABORTED EHOSTUNREACH ENETUNREACH ENETDOWN ETIMEDOUT
          ENOENT ENOTDIR EACCES EPERM EINVAL ENOMEM EMFILE])
        (check (f/host-sender-retryable?
                (with-catch identity (lambda () (raise-establishment-timeout host-retry-test #f)))) => #t)
        (for-each
         (lambda (failure) (check (f/host-sender-retryable? failure) => #f))
         [(Timeout "unrelated context timeout") (Closed "unrelated close") (IOError "unknown IO")
          (AuthorizationFailure "authority") (AdmissionRefused "admission") (ResourceLimitExceeded "capacity")
          (with-catch identity (lambda () (raise-establishment-error host-retry-test 'resolve (IOError "resolver"))))
          (with-catch identity (lambda () (raise-establishment-error host-retry-test 'tls (IOError "negotiation"))))
          'unknown #f]))

      (test-case "retry jitter endpoints and capped arithmetic are finite"
        (for-each
         (lambda (base)
           (parameterize ((f/test-random (lambda () 0)))
             (check (f/host-retry-delay base) => (/ (exact base) 2)))
           (parameterize ((f/test-random (lambda () 1)))
             (check (f/host-retry-delay base) => (exact base))))
         [1/4 1/2 1 2 1.7e308])
        (check (map (lambda (base) (f/host-capped-double base 2)) [1/4 1/2 1 2]) => '(1/2 1 2 2))
        (let (capped (f/host-capped-double 1.7e308 1.79e308))
          (check capped ? finite?)
          (check capped => (exact 1.79e308))))

      (test-case "default and custom attempt budgets survive arrivals and capped retry waits"
        (for-each
         (lambda (budget)
           (with-components
            (lambda (context-a context-b book-a book-b a b expiry)
              (let ((clock (box (exact (##current-time-point))))
                    (entered (make-channel)) (attempts 0))
                (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                               (f/test-book fake-book)
                               (f/test-random (lambda () 1))
                               (f/test-connect
                                (lambda args
                                  (set! attempts (1+ attempts))
                                  (channel-put entered attempts)
                                  (raise-establishment-timeout host-retry-test #f))))
                  (with-fixture-host a context-a book-a (config 8 4 256 budget)
                    (lambda ((host : Host))
                      (send-request! host b 'current expiry)
                      (let loop ((attempt 1) (base 1/4))
                        (check (take entered) => attempt)
                        (let (record (sender-for host b))
                          (check (f/host-sender-attempts record) => attempt)
                          (if (< attempt budget)
                            (begin
                              (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                              (let (deadline (f/host-sender-retry-at record))
                                (check deadline => (+ (unbox clock) base))
                                (when (= attempt 1)
                                  (send-request! host b 'successor expiry)
                                  (check (f/host-sender-retry-at record) => deadline)
                                  (check (f/host-sender-attempts record) => attempt))
                                (check (Envelope-expire (f/host-outbound-envelope (f/host-sender-current record))) => expiry)
                                (set-clock! host clock deadline))
                              (loop (1+ attempt) (min 2 (* 2 base))))
                            (begin
                              (await (lambda () (null? (active-senders host))))
                              (check (f/host-sender-cooldown record) => 5)
                              (check (f/host-sender-cooldown-until record) => (+ (unbox clock) 5))
                              (check (f/host-sender-retry-base record) => base)
                              (set-clock! host clock (f/host-sender-cooldown-until record))
                              (await (lambda () (eq? (f/host-sender-phase record) 'idle)))
                              (check (f/host-sender-retry-base record) => base)))))
                      (for-each
                       (lambda (_)
                         (check (!Error-message (Envelope-message (thread-receive 5 'error-timeout)))
                                => "remote delivery unavailable"))
                       '(current successor))
                      (check attempts => budget)
                      (check (thread-receive 0 'nothing) => 'nothing))))))))
         '(3 6)))

      (test-case "cooldown progression survives empty queues and resets only after publication"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((clock (box (current-time-seconds))) (attempts 0) (successful? #f)
                 (entered (make-channel)) (gate (make-channel)) (retained #f))
             (parameterize ((f/test-clock (lambda () (exact (floor (unbox clock)))))
                            (f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-establish
                             (lambda (self record)
                               (set! attempts (1+ attempts))
                               (if successful? (fake-establish self record) (values 'failed #f))))
                            (f/test-send
                             (lambda args
                               (channel-put entered #t)
                               (take gate)
                               (values 'sent #f))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (for-each
                    (lambda (duration)
                      (send-request! host b 'failed-cycle expiry)
                      (check (!Error? (Envelope-message (thread-receive 5 'error-timeout))) => #t)
                      (await (lambda () (null? (active-senders host))))
                      (let* ((record (sender-for host b))
                             (deadline (f/host-sender-cooldown-until record))
                             (before attempts))
                        (if retained (check-eq? record retained) (set! retained record))
                        (check (f/host-sender-cooldown record) => duration)
                        (check deadline => (+ (unbox clock) duration))
                        (send-request! host b 'expires-during-cooldown (+ (unbox clock) 1))
                        (check (f/host-sender-cooldown-until record) => deadline)
                        (set-clock! host clock (+ (unbox clock) 1))
                        (await (lambda () (zero? (f/host-sender-queued record))))
                        (check attempts => before)
                        (check-eq? (sender-for host b) record)
                        (set-clock! host clock deadline)
                        (await (lambda () (eq? (f/host-sender-phase record) 'idle)))
                        (check attempts => before)
                        (check-eq? (sender-for host b) record)
                        (check (thread-receive 0 'nothing) => 'nothing)))
                    '(5 10 20 40 60 60))
                   (set! successful? #t)
                   (send-request! host b 'successful expiry)
                   (take entered)
                   (check (f/host-sender-cooldown retained) => 60)
                   (check (f/host-sender-attempts retained) => 1)
                   (channel-put gate #t)
                   (await (lambda () (zero? (f/host-sender-cooldown retained))))
                   (check (f/host-sender-attempts retained) => 0)
                   (check (f/host-sender-retry-base retained) => 1/4)
                   (check attempts => 7))))))))

      (test-case "expiration stops retry work and retry shutdown precedes dependency close"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (current-time-seconds)) (clock (box start))
                  (entered (make-channel)) (scans (make-channel))
                  (attempts 0) (closed? #f))
             (using (cfg (config) :- HostConfig)
               (set! cfg.retry-delay-initial 2)
               (parameterize ((f/test-clock (lambda () (exact (floor (unbox clock)))))
                              (f/test-recovery-clock (lambda () (unbox clock)))
                              (f/test-random (lambda () 1))
                              (f/test-scan (lambda (self now) (channel-put scans now)))
                               (f/test-context-close (lambda () (set! closed? #t)))
                               (f/test-book fake-book)
                              (f/test-connect
                               (lambda args
                                 (check closed? => #f)
                                 (set! attempts (1+ attempts))
                                 (channel-put entered attempts)
                                 (raise-establishment-timeout host-expiry-test #f))))
                 (with-fixture-host a context-a book-a cfg
                   (lambda ((host : Host))
                     (send-request! host b 'expires (+ start 1))
                     (check (take entered) => 1)
                     (def record (sender-for host b))
                     (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                     (check (f/host-sender-retry-at record) => (+ start 2))
                     (set-clock! host clock (+ start 1))
                     (await (lambda () (null? (active-senders host))))
                     (check (f/host-sender-current record) => #f)
                     (check (thread-receive 0 'nothing) => 'nothing)
                     (set-clock! host clock (+ start 100))
                     (await-scan scans (+ start 100))
                     (check attempts => 1)
                     (send-request! host b 'later expiry)
                     (check (take entered) => 2)
                     (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                     (check (f/host-sender-attempts record) => 2)
                     (close-owned! host)
                     (check closed? => #t)
                     (check (senders host) => [])
                     (check attempts => 2)
                     (check (thread-receive 0 'nothing) => 'nothing)))))))))

      (test-case "live application streams pin their connection but not idle actor streams"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (exact (##current-time-point))) (clock (box start))
                  (scans (make-channel)) (sent (make-channel)) (host #f) (actor-stream #f)
                  (connection (Connection (FakeConnection peer: b)))
                  (first (Stream (FakeUserStream connection: connection)))
                  (second (Stream (FakeUserStream connection: connection))))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-scan (lambda (self now) (channel-put scans now)))
                            (f/test-book fake-book)
                            (f/test-connect
                             (lambda args
                               (NetworkMonitor-on-open-connection (monitor host) connection)
                               connection))
                            (f/test-open-stream (lambda (conn) (new-fake-stream b conn)))
                            (f/test-send
                             (lambda ((output : ActorOutput) envelope key)
                               (set! actor-stream output.stream)
                               (channel-put sent #t)
                               (values 'sent #f))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((value : Host))
                   (set! host value)
                   (send-request! host b 'activity expiry)
                   (take sent)
                   (await (lambda () (f/host-sender-waiting? (sender-for host b))))
                   (NetworkMonitor-on-open-stream (monitor host) first)
                   (NetworkMonitor-on-open-stream (monitor host) second)
                   (set-clock! host clock (+ start 301))
                   (await (lambda () (FakeOutStream-closed? (interface-instance-object actor-stream))))
                   (await-scan scans (+ start 301))
                   (check (FakeConnection-closed? (interface-instance-object connection)) => #f)
                   (NetworkMonitor-on-close-stream (monitor host) first)
                   (set-clock! host clock (+ start 302))
                   (await-scan scans (+ start 302))
                   (check (FakeConnection-closed? (interface-instance-object connection)) => #f)
                   (NetworkMonitor-on-close-stream (monitor host) second)
                   ;; No new idle grace period, despite retaining both wrappers.
                   (await (lambda () (FakeConnection-closed? (interface-instance-object connection))))
                   (check (unbox clock) => (+ start 302)))))))))

      (test-case "pending output pins idle resources and idle retirement never reconnects"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (exact (##current-time-point))) (clock (box start))
                  (scans (make-channel)) (entered (make-channel)) (gate (make-channel))
                  (host #f) (stream #f) (connects 0)
                  (connection (Connection (FakeConnection peer: b))))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                             (f/test-scan (lambda (self now) (channel-put scans now)))
                             (f/test-book fake-book)
                             (f/test-connect
                             (lambda args
                               (set! connects (1+ connects))
                               (NetworkMonitor-on-open-connection (monitor host) connection)
                               connection))
                            (f/test-open-stream (lambda (conn) (new-fake-stream b conn)))
                            (f/test-send
                             (lambda ((output : ActorOutput) envelope key)
                               (set! stream output.stream)
                               (channel-put entered #t)
                               (take gate)
                               (values 'sent #f))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((value : Host))
                   (set! host value)
                   (send-request! host b 'pending expiry)
                   (take entered)
                   (set-clock! host clock (+ start 301))
                   (await-scan scans (+ start 301))
                   (check (FakeOutStream-closed? (interface-instance-object stream)) => #f)
                   (check (FakeConnection-closed? (interface-instance-object connection)) => #f)
                   (channel-put gate #t)
                   (await (lambda () (f/host-sender-waiting? (sender-for host b))))
                   (set-clock! host clock (+ start 600))
                   (await-scan scans (+ start 600))
                   (check (FakeOutStream-closed? (interface-instance-object stream)) => #f)
                   (set-clock! host clock (+ start 601))
                   (await (lambda () (null? (senders host))))
                   (check (FakeOutStream-closed? (interface-instance-object stream)) => #t)
                   (check (FakeConnection-closed? (interface-instance-object connection)) => #t)
                   (check connects => 1))))))))

      (test-case "uncertain publication never replays current and only live successors recover"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (current-time-seconds)) (clock (box start))
                  (entered (make-channel)) (gate (make-channel))
                  (attempts 0) (published []))
             (using (cfg (config) :- HostConfig)
               (set! cfg.retry-delay-initial 2)
               (parameterize ((f/test-clock (lambda () (exact (floor (unbox clock)))))
                              (f/test-recovery-clock (lambda () (unbox clock)))
                              (f/test-random (lambda () 1))
                              (f/test-establish
                               (lambda (self record)
                                 (set! attempts (1+ attempts))
                                 (fake-establish self record)))
                              (f/test-send
                               (lambda (output envelope key)
                                 (let (message (Envelope-message envelope))
                                   (set! published (cons message published))
                                   (if (eq? message 'current)
                                     (begin (channel-put entered #t) (take gate) (values 'uncertain 'partial))
                                     (values 'sent #f))))))
                 (with-fixture-host a context-a book-a cfg
                   (lambda ((host : Host))
                     (send-request! host b 'current expiry)
                     (take entered)
                     (send-request! host b 'expired-successor (+ start 1))
                     (send-request! host b 'live-successor expiry)
                     (channel-put gate #t)
                     (check (!Error-message (Envelope-message (thread-receive 5 'error-timeout)))
                            => "remote delivery uncertain")
                     (def record (sender-for host b))
                     (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                     (set-clock! host clock (+ start 1))
                     (await (lambda () (not (f/host-sender-current record))))
                     (check attempts => 1)
                     (set-clock! host clock (+ start 2))
                     (await (lambda () (member 'live-successor published)))
                     (await (lambda () (zero? (f/host-sender-attempts record))))
                     (check (reverse published) => '(current live-successor))
                     (check attempts => 2)
                     (check (thread-receive 0 'nothing) => 'nothing)))))))))

      (test-case "failed-batch detachment isolates arrivals while cleanup retains ownership"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((clock (box (current-time-seconds))) (scans (make-channel))
                 (entered (make-channel)) (publish-gate (make-channel))
                 (closing (make-channel)) (close-gate (make-channel))
                 (attempts 0) (closes 0) (published []) (old-worker #f) (cleaned? #f))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-scan (lambda (self now) (channel-put scans now)))
                            (f/test-establish
                             (lambda (self record)
                               (set! attempts (1+ attempts))
                               (when (> attempts 1)
                                 (check cleaned? => #t)
                                 (check (thread-dead? old-worker) => #t))
                               (fake-establish self record)))
                            (f/test-send
                             (lambda (output envelope key)
                               (let (message (Envelope-message envelope))
                                 (set! published (cons message published))
                                 (if (eq? message 'current)
                                   (begin (channel-put entered #t) (take publish-gate) (values 'uncertain 'partial))
                                   (values 'sent #f)))))
                            (f/test-output-close
                             (lambda (output)
                               (set! closes (1+ closes))
                               (when (= closes 1) (channel-put closing #t) (take close-gate))
                               (with-catch
                                (lambda (e) (unless (io-closed-error? e) (raise e)))
                                (lambda () (actor-output-close! output)))
                               (set! cleaned? #t))))
               (with-fixture-host a context-a book-a (config 8 4 256 1)
                 (lambda ((host : Host))
                   (send-request! host b 'current expiry)
                   (take entered)
                   (def record (sender-for host b))
                   (set! old-worker (remember-worker! (f/host-sender-worker record)))
                   (send-request! host b 'failed-batch expiry)
                   (channel-put publish-gate #t)
                   (check (!Error-message (Envelope-message (thread-receive 5 'error-timeout)))
                          => "remote delivery uncertain")
                   (take closing)
                   (def deadline (f/host-sender-cooldown-until record))
                   (check (f/host-sender-phase record) => 'cooldown)
                   (send-request! host b 'fresh-batch expiry)
                   (check (f/host-sender-queued record) => 1)
                   (check (f/host-sender-cooldown-until record) => deadline)
                   (set-clock! host clock deadline)
                   (await-scan scans deadline)
                   (check attempts => 1)
                   (check-eq? (f/host-sender-worker record) old-worker)
                   (channel-put close-gate #t)
                   (check (!Error-message (Envelope-message (thread-receive 5 'error-timeout)))
                          => "remote delivery unavailable")
                   (await (lambda () (member 'fresh-batch published)))
                   (check (reverse published) => '(current fresh-batch))
                   (check attempts => 2)
                   (check closes => 1)
                   (check (thread-receive 0 'nothing) => 'nothing))))))))

      (test-case "cooldown-only records are charged and pressure evicts only expired empty history"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((clock (box (current-time-seconds))) (c (fixture-did 3)) (d (fixture-did 4))
                 (entered (make-channel)) (gate (make-channel)))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-establish
                             (lambda (self record)
                               (when (and (equal? (f/host-sender-peer record) c)
                                          (positive? (f/host-sender-cooldown record)))
                                 (channel-put entered #t)
                                 (take gate))
                               (values 'failed #f))))
               (with-fixture-host a context-a book-a (config 2 4)
                 (lambda ((host : Host))
                   (for-each
                    (lambda (peer)
                      (send-request! host peer 'initial expiry)
                      (check (!Error? (Envelope-message (thread-receive 5 'error-timeout))) => #t)
                      (await (lambda () (null? (active-senders host)))))
                    [b c])
                   (def retained (sender-for host c))
                   (send-request! host d 'refused expiry)
                   (check (!Error-message (Envelope-message (thread-receive 5 'error-timeout)))
                          => "outbound peer capacity exhausted")
                   (check (length (senders host)) => 2)
                   (send-request! host c 'queued expiry)
                   (set-clock! host clock (f/host-sender-cooldown-until retained))
                   (take entered)
                   (send-request! host d 'admitted expiry)
                   (check (!Error-message (Envelope-message (thread-receive 5 'error-timeout)))
                          => "remote delivery unavailable")
                   (check (sender-for host b) => #f)
                   (check-eq? (sender-for host c) retained)
                   (check (length (senders host)) => 2)
                   (channel-put gate #t)
                   (check (!Error? (Envelope-message (thread-receive 5 'error-timeout))) => #t)
                   (await (lambda () (null? (active-senders host))))
                   (for-each
                    (lambda (record)
                      (check (f/host-sender-current record) => #f)
                      (check (f/host-sender-output record) => #f)
                      (check (f/host-sender-stream record) => #f)
                      (check (f/host-sender-connection record) => #f)
                      (check (f/host-sender-queued record) => 0))
                    (senders host))
                   (close-owned! host)
                   (check (senders host) => [])
                   (check (thread-receive 0 'nothing) => 'nothing))))))))

      (test-case "constructor failure joins retry and cooldown ownership without taking components"
        (for-each
         (lambda (phase)
           (with-components
            (lambda ((context-a : CapabilityContext) context-b (book-a : AddressBook) book-b a b expiry)
              (let ((clock (box (exact (##current-time-point)))) (partial #f) (calls 0)
                    (entered (make-channel)) (listening (make-channel)) (gate (make-channel)))
                (using (cfg (config) :- HostConfig)
                  (set! cfg.retry-delay-initial 100)
                  (set! cfg.retry-delay-maximum 100)
                  (parameterize
                      ((f/test-recovery-clock (lambda () (unbox clock)))
                       (f/test-random (lambda () 1))
                       (f/test-context-close (lambda () (error "constructor closed borrowed context")))
                       (f/test-book fake-book)
                       (f/test-connect
                        (lambda args
                          (channel-put entered (current-thread))
                          (if (eq? phase 'retry)
                            (raise-establishment-timeout constructor-test #f)
                            (raise 'terminal-setup))))
                       (f/test-listen
                        (lambda (network address)
                          (set! calls (1+ calls))
                          (if (= calls 1)
                            (let (m (slot-ref (interface-instance-object network) 'monitor))
                              (set! partial (slot-ref (interface-instance-object m) 'host))
                              (f/host-admit-remote! partial
                                (Envelope source: (Handle a "constructor") dest: (Handle b "target")
                                          message: 'startup protocol: "/application/allowed" expire: expiry))
                              address)
                            (begin (channel-put listening #t) (take gate) (raise 'late-listener))))))
                    (let ((builder
                           (start-worker
                            (lambda ()
                              (with-catch (lambda (e) ['failed e])
                                (lambda ()
                                  (f/new-host/with-address-book a context-a book-a config: cfg
                                              listen: [(InetAddress localhost4 0) (InetAddress localhost4 0)])))))))
                      (let* ((sender (remember-worker! (take entered)))
                             (scheduler (remember-worker! (slot-ref partial 'scheduler-worker)))
                             (record (hash-get (slot-ref partial 'senders) b)))
                        (take listening)
                        (await (lambda () (eq? (f/host-sender-phase record) phase)))
                        (channel-put gate #t)
                        (check (join builder) => '(failed late-listener))
                        (check (thread-dead? sender) => #t)
                        (check (thread-dead? scheduler) => #t)
                        (check (hash-length (slot-ref partial 'senders)) => 0)
                        (check (hash-length (slot-ref partial 'readers)) => 0)
                        (check (context-a.get-principal a) ? PrivKey?)
                        (check (book-a.host-addresses b) => [])))))))))
         '(retry cooldown)))

      (test-case "real Network endpoint fallback is one Host establishment attempt"
        (let (setups 0)
          (parameterize ((f/test-connect
                          (lambda (network peer addrs)
                            (when (pair? addrs)
                              (set! setups (1+ setups))
                              (check (length addrs) => 2))
                            (Network-connect! network peer addrs lease: 'renewable))))
            (with-real-hosts
             (lambda ((host-a : Host) (host-b : Host) (book-a : AddressBook) book-b context-a context-b a b expiry)
               (using (listener (own-resource! (stream-listen (InetAddress localhost4 0)) ServerSocket-close) : ServerSocket)
                 (let ((bad (listener.address))
                       (good (car (Network-listening (slot-ref (host-state host-b) 'network)))))
                   (listener.close)
                   (book-a.set-static-host-registration! b
                     (HostRegistration host: b addresses: [bad good] aliases: [] issued-at: #f expire: #f))
                   (send-request! host-a b 'fallback expiry)
                   (check (!Error-code (Envelope-message (thread-receive 10 'reply-timeout))) => host-error-unknown-actor)
                   (check setups => 1))))
             f/new-host/with-address-book f/new-host/with-address-book))))

      (test-case "real renewal control traffic does not refresh Host connection activity"
        (let* ((start (exact (##current-time-point))) (clock (box start))
               (scans (make-channel)) (watched #f))
          (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                         (f/test-scan
                          (lambda (self now)
                            (when (equal? (slot-ref self 'name) watched) (channel-put scans now)))))
            (with-real-hosts
             (lambda ((host-a : Host) (host-b : Host) book-a book-b context-a context-b a b expiry)
               (set! watched a)
               (using (network (slot-ref (host-state host-a) 'network) : Network)
                 (let (addr (car (Network-listening (slot-ref (host-state host-b) 'network))))
                   (using (connection (network.connect! b [addr] lease: 'renewable) : Connection)
                     (let* ((before (connection.expire))
                            (activity (hash-get (slot-ref (host-state host-a) 'activity) connection)))
                       (set-clock! host-a clock (+ start 200))
                       (check-eq? (network.connect! b [] expire: (+ before 1)) connection)
                       (check (> (connection.expire) before) => #t)
                       (await-scan scans (+ start 200))
                       (check (f/host-activity-time activity) => start)
                       (set-clock! host-a clock (+ start 301))
                       (await (lambda () (null? (network.connections))))
                       (check (senders host-a) => [])
                       (check (readers host-a) => []))))))
             f/new-host/with-address-book f/new-host/with-address-book))))

      (test-case "custom cooldown bounds and queued cooldown shutdown retain no owned work"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let ((clock (box (current-time-seconds))) (scheduler #f) (closed? #f) (record #f))
             (using (cfg (config) :- HostConfig)
               (set! cfg.cooldown-initial 3)
               (set! cfg.cooldown-maximum 9)
               (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                              (f/test-establish (lambda args (values 'failed #f)))
                              (f/test-context-close
                               (lambda ()
                                 (check (thread-dead? scheduler) => #t)
                                 (check (f/host-sender-worker record) => #f)
                                 (check (f/host-sender-queued record) => 0)
                                 (set! closed? #t))))
                 (with-fixture-host a context-a book-a cfg
                   (lambda ((host : Host))
                     (set! scheduler (slot-ref (host-state host) 'scheduler-worker))
                     (for-each
                      (lambda (duration)
                        (send-request! host b 'failed expiry)
                        (check (!Error? (Envelope-message (thread-receive 5 'error-timeout))) => #t)
                        (await (lambda () (null? (active-senders host))))
                        (set! record (sender-for host b))
                        (check (f/host-sender-cooldown record) => duration)
                        (unless (= duration 9)
                          (set-clock! host clock (f/host-sender-cooldown-until record))
                          (await (lambda () (eq? (f/host-sender-phase record) 'idle)))))
                      '(3 6 9))
                     (send-request! host b 'abandoned expiry)
                     (check (f/host-sender-queued record) => 1)
                     (close-owned! host)
                     (check closed? => #t)
                     (check (thread-receive 0 'nothing) => 'nothing)))))))))

      (test-case "opaque reuse errors replace only an exactly observed closed connection"
        (for-each
         (lambda (closed?)
           (with-components
            (lambda (context-a context-b book-a book-b a b expiry)
              (let ((clock (box (exact (##current-time-point)))) (host #f)
                    (entered (make-channel)) (attempts 0) (lookups 0) (published 0)
                    (old (own-resource! (Connection (FakeConnection peer: b)) Connection-close))
                    (replacement (own-resource! (Connection (FakeConnection peer: b)) Connection-close)))
                (parameterize
                    ((f/test-recovery-clock (lambda () (unbox clock)))
                     (f/test-random (lambda () 1))
                     (f/test-book
                      (lambda (book peer)
                        (set! lookups (1+ lookups))
                        (fake-book book peer)))
                     (f/test-connect
                      (lambda args
                        (set! attempts (1+ attempts))
                        (channel-put entered attempts)
                        (if (= attempts 1)
                          (begin
                            (when closed?
                              (Connection-close old)
                              (NetworkMonitor-on-close-connection (monitor host) old))
                            (raise-io-error reuse-test "opaque failure"))
                          (begin
                            (NetworkMonitor-on-open-connection (monitor host) replacement)
                            replacement))))
                     (f/test-open-stream (lambda (conn) (new-fake-stream b conn)))
                     (f/test-send (lambda args (set! published (1+ published)) (values 'sent #f))))
                  (with-fixture-host a context-a book-a (config)
                    (lambda ((value : Host))
                      (set! host value)
                      (NetworkMonitor-on-open-connection (monitor host) old)
                      (send-request! host b 'current expiry)
                      (check (take entered) => 1)
                      (def record (sender-for host b))
                      (check lookups => 0)
                      (if closed?
                        (begin
                          (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                          (set-clock! host clock (f/host-sender-retry-at record))
                          (check (take entered) => 2)
                          (await (lambda () (= published 1)))
                          (check lookups => 1)
                          (NetworkMonitor-on-close-connection (monitor host) old)
                          (check-eq? (f/host-sender-connection record) replacement)
                          (check (f/host-sender-connection-closed? record) => #f)
                          (check-eq? (hash-get (slot-ref (host-state host) 'connections) b) replacement)
                          (check (thread-receive 0 'nothing) => 'nothing))
                        (begin
                          (check (!Error? (Envelope-message (thread-receive 5 'error-timeout))) => #t)
                          (await (lambda () (null? (active-senders host))))
                          (check attempts => 1)
                          (check published => 0))))))))))
         '(#f #t)))

      (test-case "expiry during stream opening closes the result without allocating ActorOutput"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (current-time-seconds)) (clock (box start))
                  (entered (make-channel)) (gate (make-channel))
                  (stream (new-fake-stream b)) (outputs 0) (preparations 0) (publications 0))
             (parameterize ((f/test-clock (lambda () (unbox clock)))
                             (f/test-recovery-clock (lambda () (unbox clock)))
                             (f/test-book fake-book)
                             (f/test-connect (lambda args (Connection (FakeConnection peer: b))))
                            (f/test-open-stream (lambda (conn) (channel-put entered #t) (take gate) stream))
                            (f/test-open-output
                             (lambda (stream limit timeout)
                               (set! outputs (1+ outputs))
                               (open-actor-output stream limit timeout)))
                            (f/test-prepare (lambda args (set! preparations (1+ preparations))))
                            (f/test-send (lambda args (set! publications (1+ publications)) (values 'sent #f))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (send-request! host b 'expires (+ start 1))
                   (take entered)
                   (set-clock! host clock (+ start 1))
                   (channel-put gate #t)
                   (await (lambda () (null? (active-senders host))))
                   (check (FakeOutStream-closed? (interface-instance-object stream)) => #t)
                   (check [outputs preparations publications] => '(0 0 0))
                   (check (thread-receive 0 'nothing) => 'nothing))))))))

      (test-case "Host envelope and Network lifecycle diagnostics retain structured fields"
        (using (sink outbound-log-capture :- outbound-log-sink)
          (let ((system-level (system-log-lovel))
                 (host-level (Logger-level (get-logger "/ensemble/host" INFO)))
                (network-level (Logger-level (get-logger "/ensemble/network" INFO)))
                (records []) (request #f) (a #f) (b #f) (address #f)
                (network-error #f))
            (add-system-sink! (LogSink sink))
            (unwind-protect
              (begin
                (while (channel-try-get sink.records) (void))
                (set-system-log-level! VERBOSE)
                (set-sink-log-level! sink.name VERBOSE)
                (set-source-log-level! "/ensemble/network" DEBUG)
                ;; Only the source disables VERBOSE; neither argument may run.
                (set-source-log-level! "/ensemble/host" DEBUG)
                (f/log.verbose (error "disabled verbose message evaluated")
                               envelope: (error "disabled verbose field evaluated"))
                (set-source-log-level! "/ensemble/host" VERBOSE)
                (with-real-hosts
                 (lambda ((host-a : Host) (host-b : Host)
                          book-a book-b context-a context-b host-name-a host-name-b expiry)
                   (set! a host-name-a)
                   (set! b host-name-b)
                   (set! address
                     (car (Network-listening (slot-ref (host-state host-b) 'network))))
                   (set! request
                     (Envelope source: (LocalActor (current-thread))
                               dest: (Handle b "missing-log-target")
                               message: '(logging payload) protocol: "/application/allowed"
                               continue: (Continue protocol: "/logging-reply") expire: expiry))
                   (ActorHost-send! (host-a.actor-host) request)
                   (using (reply (thread-receive 10 'delivery-timeout) : Envelope)
                     (check (!Error-code reply.message) => host-error-unknown-actor))
                   (using ((network (slot-ref (host-state host-a) 'network) : Network)
                           (connection (network.connect! b [] lease: 'renewable) : Connection))
                     (check-exception (connection.open-stream! "/logging-refused" lease: 'connection)
                       (lambda (exn)
                         (set! network-error (exception->string exn))
                         #t)))))
                ;; A known raised value avoids platform-specific socket errors.
                (with-components
                 (lambda (context-a context-b book-a book-b a b expiry)
                   (parameterize ((f/test-connect (lambda args (raise 'logging-setup-failure)))
                                  (f/test-book fake-book))
                     (with-fixture-host a context-a book-a (config)
                       (lambda ((host : Host))
                          (let (record (f/host-sender peer: b channel: (make-channel 1)))
                           (let-values (((status output)
                                         (f/host-sender-establish! (host-state host) record)))
                              (check status => 'failed)
                               (check output => 'logging-setup-failure))))))))
                 (with-components
                  (lambda (context-a context-b book-a book-b a b expiry)
                    (let ((clock (box (exact (##current-time-point)))) (entered (make-channel))
                          (successful? #f)
                          (failure (with-catch identity
                                     (lambda () (raise-establishment-timeout diagnostic-test #f)))))
                      (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                                     (f/test-random (lambda () 1))
                                     (f/test-establish
                                      (lambda (self record)
                                        (if successful? (fake-establish self record)
                                            (begin (channel-put entered #t) (values 'retry failure)))))
                                     (f/test-send (lambda args (values 'sent #f))))
                        (with-fixture-host a context-a book-a (config 8 4 256 2)
                          (lambda ((host : Host))
                            (send-request! host b 'diagnostic expiry)
                            (take entered)
                            (def record (sender-for host b))
                            (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                            (set-clock! host clock (f/host-sender-retry-at record))
                            (take entered)
                            (check (!Error? (Envelope-message (thread-receive 5 'error-timeout))) => #t)
                            (await (lambda () (null? (active-senders host))))
                            (set-clock! host clock (f/host-sender-cooldown-until record))
                            (await (lambda () (eq? (f/host-sender-phase record) 'idle)))
                            (set! successful? #t)
                            (send-request! host b 'recovered expiry)
                            (await (lambda () (f/host-sender-waiting? record)))
                            (set-clock! host clock (+ (f/host-sender-activity record) 300))
                            (await (lambda () (null? (senders host))))))))))
                 ;; Owned workers have joined; this marker follows their records
                ;; in the logger mailbox, without timing sleeps.
                (f/log.debug "outbound capture complete")
                (let loop ()
                  (using (entry (channel-get sink.records 5 'log-timeout) : Record)
                    (unless (string=? entry.msg "outbound capture complete")
                      (set! records (cons entry records))
                       (loop))))
                 (for-each
                  (lambda (message)
                    (let (matches
                          (filter (lambda ((entry : Record))
                                    (and (string=? entry.source "/ensemble/host")
                                         (string=? entry.msg message))) records))
                      (check (pair? matches) => #t)
                      (for-each
                       (lambda ((entry : Record))
                         (check entry.level => DEBUG)
                         (check (waget entry.data peer:) ? string?)
                         (check (waget entry.data stage:) ? symbol?)
                         (check (waget entry.data attempt:) ? exact-integer?)
                         (check (waget entry.data reason:) ? symbol?)
                         (check (wakey? entry.data envelope:) => #f))
                       matches)))
                  '("Host actor sender attempt" "Host actor sender retry" "Host actor sender exhausted"
                    "Host actor sender cooldown" "Host peer cooldown expired"
                    "Host actor sender recovery reset" "Host actor stream idle"))
                (for-each
                 (lambda (message)
                   (let (matches
                         (filter
                          (lambda ((entry : Record))
                            (and (string=? entry.source "/ensemble/host")
                                 (string=? entry.msg message)
                                  (let (envelope (waget entry.data envelope:))
                                    (and (Envelope? envelope)
                                         (equal? (Envelope-message envelope) '(logging payload))))))
                          records))
                     (check (length matches) => 1)
                     (using (entry (car matches) : Record)
                        (let (fields entry.data)
                          (using ((envelope (waget fields envelope:) : Envelope)
                                 (original request : Envelope))
                           (check entry.level => VERBOSE)
                           (check envelope.source => original.source)
                           (check envelope.dest => (Handle b "missing-log-target"))
                           (check envelope.message => '(logging payload))
                           (check envelope.protocol => "/application/allowed")
                           (check envelope.expire => original.expire)
                           (check (Continue-protocol envelope.continue) => "/logging-reply")
                           (check (not (not (Continue-auth envelope.continue))) => #t)
                           (check (not (not (Auth-auth envelope.auth))) => #t)
                           (check (Auth-nonce envelope.auth) => (Auth-nonce original.auth))
                           (when (string=? message "Actor envelope sent")
                             (check (eq? envelope original) => #t)
                              (check (waget fields peer:) => b))
                           (when (string=? message "Actor envelope dropped")
                              (check (waget fields reason:) => 'no-local-target)))))))
                 ["Actor envelope sent" "Actor envelope received" "Actor envelope dropped"])
                (for-each
                 (lambda (message)
                   (let (matches
                         (filter (lambda ((entry : Record))
                                   (and (string=? entry.source "/ensemble/network")
                                        (string=? entry.msg message)))
                                 records))
                     (check (pair? matches) => #t)
                     (for-each
                      (lambda ((entry : Record))
                         (let* ((fields entry.data)
                                (host (waget fields host:)))
                          (check entry.level => DEBUG)
                          (check (or (equal? host a) (equal? host b)) => #t)
                          (if (member message '["Listener opened" "Listener closed"])
                             (check (waget fields address:) => address)
                            (begin
                               (check (waget fields peer:) => (if (equal? host a) b a))
                               (check (and (memv (waget fields direction:)
                                                [DIRECTION-IN DIRECTION-OUT]) #t) => #t)))
                          (when (member message '["Stream opening" "Stream admitted"
                                                 "Stream opened" "Stream closed"])
                             (check (integer? (waget fields stream:)) => #t)
                             (check (and (member (waget fields protocol:)
                                                [proto:/ensemble/actor "/logging-refused"]) #t) => #t))
                          (when (member message '["Stream opened" "Connection ready"])
                             (check (integer? (waget fields expire:)) => #t))))
                      matches)))
                 ["Listener opened" "Listener closed" "Connection admitted" "Connection ready"
                  "Connection closed" "Stream opening" "Stream admitted" "Stream opened" "Stream closed"])
                (let (failures
                      (filter (lambda ((entry : Record))
                                (and (string=? entry.msg "Stream operation failed")
                                      (equal? (waget entry.data protocol:)
                                              "/logging-refused"))) records))
                  ;; Outgoing application streams now reach the peer. Capture
                  ;; both its refusal and the initiating side's reported failure.
                  (check (length failures) => 2)
                  (for-each
                   (lambda (direction)
                     (let (matches (filter (lambda ((entry : Record))
                                             (equal? (waget entry.data direction:) direction))
                                           failures))
                       (check (length matches) => 1)
                       (using (entry (car matches) : Record)
                         (let ((fields entry.data) (outbound? (fx= direction DIRECTION-OUT)))
                           (check entry.source => "/ensemble/network")
                           (check entry.level => DEBUG)
                           (check (waget fields host:) => (if outbound? a b))
                           (check (waget fields peer:) => (if outbound? b a))
                           (check (integer? (waget fields stream:)) => #t)
                           (check (waget fields phase:) => 'opening)
                           (check (string? (waget fields exception:)) => #t)
                           (when outbound?
                             (check (string? network-error) => #t)
                             (check (waget fields exception:) => network-error))))))
                   [DIRECTION-IN DIRECTION-OUT]))
                (let (failures
                      (filter (lambda ((entry : Record))
                                (string=? entry.msg "Host actor sender setup failed")) records))
                  (check (length failures) => 1)
                  (using (entry (car failures) : Record)
                    (check entry.source => "/ensemble/host")
                    (check entry.level => DEBUG)
                     (check (waget entry.data exception:)
                           => (exception->string 'logging-setup-failure)))))
              (begin
                (set-sink-log-level! sink.name (fx1- CRITICAL))
                (set-source-log-level! "/ensemble/host" host-level)
                (set-source-log-level! "/ensemble/network" network-level)
                (set-system-log-level! system-level))))))

      (test-case "real authenticated request and delegated reply with cached stream reuse"
        (with-real-hosts
         (lambda ((host-a : Host) (host-b : Host)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (context-a : CapabilityContext) (context-b : CapabilityContext)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           (def ah-a (host-a.actor-host))
           (def ah-b (host-b.actor-host))
           (def progress (make-channel))
           (def target
             (start-worker
              (lambda ()
                (call-with-host host-b
                  (lambda ()
                    (ActorHost-register! ah-b "target")
                    (thread-send parent 'ready)
                    (let loop ()
                      (let (item (thread-receive 10 'actor-timeout))
                        (cond
                         ((eq? item 'stop) (void))
                         ((Envelope? item)
                          (send-reply! (!OK (Envelope-message item)) item)
                          (channel-put progress ['replied (Envelope-message item)])
                          (loop))
                         (else (error "actor receive timed out"))))))))))
           (on-fixture-stop! (lambda () (thread-send target 'stop)))
           (unwind-protect!
             (begin
               (check (thread-receive 5 'ready-timeout) => 'ready)
               (def sender
                 (start-worker
                  (lambda ()
                    (for-each
                     (lambda (n)
                       (ActorHost-send! ah-a
                         (Envelope source: (LocalActor (current-thread))
                                   dest: (Handle b "target")
                                   message: n protocol: "/application/allowed"
                                   continue: (Continue protocol: "/reply")
                                   expire: expiry)))
                     [1 2 3])
                    (let loop ((n 0) (replies []))
                      (if (= n 3)
                        (thread-send parent (reverse replies))
                        (let (reply (thread-receive 10 'delivery-timeout))
                          (loop (1+ n) (cons reply replies))))))))
               (let (replies (thread-receive 15 'worker-timeout))
                 (check (length replies) => 3)
                 (for-each (lambda (n) (check (take progress) => ['replied n])) [1 2 3])
                 (for-each
                  (lambda ((n : :fixnum) (reply : Envelope))
                    (check (!OK? (Envelope-message reply)) => #t)
                    (check (!OK-value (Envelope-message reply)) => n)
                    (check (Envelope-protocol reply) => "/reply")
                    (using (source (Envelope-source reply) : Handle)
                      (check (equal? source.host b) => #t))
                    (using (dest (Envelope-dest reply) : Handle)
                      (check (equal? dest.host a) => #t)))
                  [1 2 3] replies)
                 ;; One sender record and one cached stream per direction; the
                 ;; three exchanges reused them rather than opening new ones.
                 (check (length (senders host-a)) => 1)
                 (check (length (senders host-b)) => 1)
                 (check (length (readers host-a)) => 1)
                 (check (length (readers host-b)) => 1)
                 (check (length (ActorHost-actors ah-b)) => 1)))
             (thread-send target 'stop)
             (join target)))))

      (test-case "connection callbacks index peers without senders and fence late close notifications"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (with-fixture-host a context-a book-a (config)
             (lambda ((host : Host))
               (using (m (monitor host) : NetworkMonitor)
                 (let* ((old (Connection (FakeConnection peer: b)))
                        (replacement (Connection (FakeConnection peer: b)))
                         (record (f/host-sender peer: b channel: (make-channel 1)))
                        (lookups 0) (connects 0)
                        (address (InetAddress localhost4 12345)))
                   (m.on-open-connection old)
                   (check (senders host) => [])
                   (m.on-open-connection replacement)
                   (m.on-close-connection old)
                   (parameterize
                       ((f/test-book (lambda args (error "cached peer must not query AddressBook")))
                        (f/test-connect
                         (lambda (network peer addresses)
                           (set! connects (1+ connects))
                           (check peer => b)
                           (check addresses => [])
                           replacement)))
                     (check (eq? (f/host-sender-connect (host-state host) record) replacement) => #t))
                   (check connects => 1)
                   (check (senders host) => [])
                   (m.on-close-connection replacement)
                   (parameterize
                       ((f/test-book
                         (lambda (book peer)
                           (set! lookups (1+ lookups))
                           (check peer => b)
                           [(HostRegistration host: b addresses: [address] aliases: []
                                              issued-at: #f expire: #f)]))
                        (f/test-connect
                         (lambda (network peer addresses)
                           (check peer => b)
                           (check addresses => [address])
                           replacement)))
                     (check (eq? (f/host-sender-connect (host-state host) record) replacement) => #t))
                   (check lookups => 1))))))))

      (test-case "authorized remote missing-actor error uses the continuation grant and root source"
        (with-real-hosts
         (lambda ((host-a : Host) (host-b : Host)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (context-a : CapabilityContext) (context-b : CapabilityContext)
                  (a : :string) (b : :string) (expiry : :integer))
           ;; B's empty book proves the error delivery reused A's connection.
           (check (AddressBook-host-addresses book-b a) => [])
           (def parent (current-thread))
           (def ah-a (host-a.actor-host))
           (def sender
             (start-worker
              (lambda ()
                (ActorHost-send! ah-a
                  (Envelope source: (LocalActor (current-thread))
                            dest: (Handle b "missing")
                            message: 'probe protocol: "/application/allowed"
                            continue: (Continue protocol: "/reply")
                            expire: expiry))
                (def reply (thread-receive 10 'delivery-timeout))
                ;; No advertised continuation: no reply may exist.
                (ActorHost-send! ah-a
                  (Envelope source: (LocalActor (current-thread))
                            dest: (Handle b "missing")
                            message: 'quiet protocol: "/application/allowed"
                            expire: expiry))
                (def quiet (thread-receive 2 'silence))
                (thread-send parent [reply quiet]))))
           (with ([reply quiet] (thread-receive 15 'worker-timeout))
             (check (!Error? (Envelope-message reply)) => #t)
             (check (!Error-code (Envelope-message reply)) => host-error-unknown-actor)
             (check (string? (!Error-message (Envelope-message reply))) => #t)
             (check (Envelope-source reply) => (Handle b actor:/ensemble/host/root))
             (check (Envelope-protocol reply) => "/reply")
             (check (Envelope-continue reply) => #f)
             (using (dest (Envelope-dest reply) : Handle)
               (check (equal? dest.host a) => #t))
             (check (Envelope-expire reply) => expiry)
             (check quiet => 'silence)
             (join sender)))))

      (test-case "registered alias sources retain their intended local reply target"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           (with-fixture-host a context-a book-a (config)
             (lambda ((host : Host))
               (def ah (host.actor-host))
               (def alias-owner
                 (start-worker
                  (lambda ()
                    (ActorHost-register! ah "/reply-alias")
                    (thread-send parent 'ready)
                    (let loop ()
                      (let (item (thread-receive 10 'actor-timeout))
                        (cond
                         ((eq? item 'stop) (void))
                         ((Envelope? item) (thread-send parent item) (loop))
                         (else (error "actor receive timed out"))))))))
               (on-fixture-stop! (lambda () (thread-send alias-owner 'stop)))
               (check (thread-receive 5 'ready-timeout) => 'ready)
               (def sender
                 (start-worker
                  (lambda ()
                    ;; An empty local book makes establishment fail without
                    ;; any hooks: the failure error must reach the alias owner.
                    (ActorHost-send! ah
                      (Envelope source: (Handle "" "/reply-alias")
                                dest: (Handle b "target")
                                message: 'aliased protocol: "/application/allowed"
                                continue: (Continue protocol: "/reply")
                                expire: expiry))
                    ;; The sending thread is not the reply target.
                    (thread-receive 2 'silence))))
               (def refusal (thread-receive 10 'reply-timeout))
               (check (!Error? (Envelope-message refusal)) => #t)
               (check (!Error-code (Envelope-message refusal)) => host-error-remote-unavailable)
               (check (!Error-message (Envelope-message refusal))
                      => "remote delivery unavailable")
               (check (Envelope-dest refusal) => (Handle a "/reply-alias"))
               (check (Envelope-expire refusal) => expiry)
               (check (join sender) => 'silence)
               (thread-send alias-owner 'stop)
               (join alias-owner))))))

      (test-case "bounded per-peer queue holds one current plus 256 pending and rejects the tail"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           (let ((entered (make-channel)) (gate (make-channel)) (delivered (box [])))
             (parameterize ((f/test-establish fake-establish)
                            (f/test-send
                             (lambda (output envelope key)
                               (channel-put entered (Envelope-message envelope))
                               (take gate)
                               (set-box! delivered
                                 (cons (Envelope-message envelope) (unbox delivered)))
                               (actor-output-send! output envelope key))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (def ah (host.actor-host))
                   (def (request (n : :fixnum))
                     (Envelope source: (LocalActor (current-thread))
                               dest: (Handle b "target")
                               message: n protocol: "/application/allowed"
                               continue: (Continue protocol: "/reply")
                               expire: expiry))
                   (def sender
                     (start-worker
                      (lambda ()
                        (ActorHost-send! ah (request 1))
                        (thread-send parent 'sent-1)
                        (thread-receive 10 'go)
                        (let loop ((n 2))
                          (when (<= n 258)
                            (ActorHost-send! ah (request n))
                            (loop (1+ n))))
                        (def refused (thread-receive 5 'refuse-timeout))
                        (thread-send parent ['refused refused]))))
                   (check (thread-receive 5 'sent-1) => 'sent-1)
                   ;; The sender worker now owns the current envelope.
                   (check (take entered) => 1)
                   (thread-send sender 'go)
                   (with ([refused refused] (thread-receive 20 'worker-timeout))
                     (check (!Error? (Envelope-message refused)) => #t)
                     (check (!Error-code (Envelope-message refused))
                            => host-error-remote-unavailable)
                     (check (!Error-message (Envelope-message refused))
                            => "outbound queue full")
                     ;; Release the current plus the 256 queued survivors.
                     (let loop ((n 0))
                       (when (< n 257)
                         (channel-put gate #t)
                         (loop (1+ n))))
                     (await (lambda () (= (length (unbox delivered)) 257)))
                     (check (reverse (unbox delivered)) => (iota 257 1))
                     ;; The rejected tail was never sent; the record stays parked.
                     (check (length (senders host)) => 1)
                     (join sender)))))))))

      (test-case "configured outbound queue limit flows into per-peer admission"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (let ((entered (make-channel)) (gate (make-channel)) (delivered (box [])))
             (parameterize ((f/test-establish fake-establish)
                            (f/test-send
                             (lambda (output envelope key)
                               (when (eq? (Envelope-message envelope) 'b1)
                                 (channel-put entered #t)
                                 (take gate))
                               (set-box! delivered
                                 (cons (Envelope-message envelope) (unbox delivered)))
                               (actor-output-send! output envelope key))))
               (with-fixture-host a context-a book-a (config 8 4 2)
                 (lambda ((host : Host))
                   (def ah (host.actor-host))
                   (def (request (n : :symbol))
                     (ActorHost-send! ah
                       (Envelope source: (LocalActor (current-thread))
                                 dest: (Handle b "target")
                                 message: n protocol: "/application/allowed"
                                 continue: (Continue protocol: "/reply")
                                 expire: expiry)))
                   ;; The first item becomes the gated current envelope.
                   (request 'b1)
                   (take entered)
                   ;; Two more fill the configured queue; the tail is rejected
                   ;; with the ordinary best-effort local error.
                   (request 'b2)
                   (request 'b3)
                   (request 'b4)
                   (def refusal (thread-receive 5 'refuse-timeout))
                   (check (!Error? (Envelope-message refusal)) => #t)
                   (check (!Error-code (Envelope-message refusal))
                          => host-error-remote-unavailable)
                   (check (!Error-message (Envelope-message refusal))
                          => "outbound queue full")
                   (channel-put gate #t)
                   (await (lambda () (= (length (unbox delivered)) 3)))
                    (check (reverse (unbox delivered)) => '(b1 b2 b3))
                   (check (length (senders host)) => 1))))))))

      (test-case "peer admission bound keeps retiring records charged until cleanup completes"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           (def c (fixture-did 3))
           (def d (fixture-did 4))
            (let ((entered (make-channel)) (gate (make-channel))
                  (close-gate (make-channel))
                  (delivered (box [])) (output-closes (box 0))
                  (clock (box (exact (##current-time-point)))))
              (parameterize ((f/test-establish fake-establish)
                             (f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-send
                             (lambda (output envelope key)
                               (using (dest (Envelope-dest envelope) : Handle)
                                 (set-box! delivered
                                   (cons (Envelope-message envelope) (unbox delivered)))
                                 (if (equal? dest.host b)
                                   (begin
                                     (channel-put entered (Envelope-message envelope))
                                     (take gate)
                                     ;; Ends the cycle: publication became uncertain.
                                     (values 'uncertain 'test-uncertain))
                                   (actor-output-send! output envelope key)))))
                            (f/test-output-close
                             (lambda (output)
                               (set-box! output-closes (1+ (unbox output-closes)))
                               (take close-gate)
                               (actor-output-close! output))))
                (with-fixture-host a context-a book-a (config 2 4 256 1)
                 (lambda ((host : Host))
                   (def ah (host.actor-host))
                   (def sender
                     (start-worker
                      (lambda ()
                        (def (request (peer : :string) (n : :symbol))
                          (ActorHost-send! ah
                            (Envelope source: (LocalActor (current-thread))
                                      dest: (Handle peer "target")
                                      message: n protocol: "/application/allowed"
                                      continue: (Continue protocol: "/reply")
                                      expire: expiry)))
                        (request b 'b1)
                        (request b 'b2)
                        (request c 'c1)
                        ;; Two live records hold the bound of two.
                        (request d 'd1)
                        (def d-refused (thread-receive 5 'refuse-timeout))
                        ;; Fail b's cycle: its current publication is uncertain.
                        (channel-put gate #t)
                        (def b1-error (thread-receive 5 'error-timeout))
                        ;; b's record is retiring with cleanup blocked on its
                        ;; output close; d is still refused while it is charged.
                        (await (lambda () (= (unbox output-closes) 1)))
                        (request d 'd2)
                        (def d2-refused (thread-receive 5 'refuse-timeout))
                        ;; Batch settlement follows output cleanup, not vice versa.
                        (channel-put close-gate #t)
                        (def b2-error (thread-receive 5 'error-timeout))
                        (thread-send parent [d-refused b1-error b2-error d2-refused])
                        (thread-receive 10 'release)
                        ;; After b's cleanup retires, d starts a fresh cycle.
                        (request d 'd3)
                        (thread-send parent 'd3-sent))))
                   (await (lambda () (member 'c1 (unbox delivered))))
                   (check (take entered) => 'b1)
                   (with ([d-refused b1-error b2-error d2-refused]
                          (thread-receive 15 'worker-timeout))
                     (for-each
                      (lambda ((refused : Envelope))
                        (check (!Error-code (Envelope-message refused))
                               => host-error-remote-unavailable))
                      [d-refused d2-refused])
                     (check (!Error-message (Envelope-message d-refused))
                            => "outbound peer capacity exhausted")
                     (check (!Error-message (Envelope-message d2-refused))
                            => "outbound peer capacity exhausted")
                     (check (!Error-message (Envelope-message b1-error))
                            => "remote delivery uncertain")
                     (check (!Error-message (Envelope-message b2-error))
                            => "remote delivery unavailable")
                     ;; A blocked peer does not block another: c was delivered.
                     (check (and (member 'c1 (unbox delivered)) #t) => #t)
                      ;; Cleanup no longer holds a worker, but b retains its
                      ;; charged history until its cooldown permits eviction.
                      (await (lambda () (= (length (active-senders host)) 1)))
                      (check (length (senders host)) => 2)
                      (set-clock! host clock (f/host-sender-cooldown-until (sender-for host b)))
                     (thread-send sender 'release)
                     (await (lambda () (member 'd3 (unbox delivered))))
                      (check (length (senders host)) => 2)
                      (check (thread-receive 5 'progress-timeout) => 'd3-sent)
                      (join sender)))))))))

      (test-case "lifetimes are assigned once and expired work never reaches preparation"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
            (let* ((start (current-time-seconds))
                   (clock (box start))
                 (established (make-channel)) (establish-gate (make-channel))
                 (send-entered (make-channel)) (send-gate (make-channel))
                 (held? (box #f))
                 (prepared (box [])) (published (box [])))
             (parameterize ((f/test-clock (lambda () (unbox clock)))
                            (f/test-establish
                             (lambda (self record)
                               (channel-put established #t)
                               (take establish-gate)
                               (fake-establish self record)))
                            (f/test-prepare
                             (lambda (context host envelope)
                               (set-box! prepared
                                 (cons (Envelope-message envelope) (unbox prepared)))
                               (prepare-envelope-auth! context host envelope)))
                            (f/test-send
                             (lambda (output envelope key)
                               (unless (unbox held?)
                                 (set-box! held? #t)
                                 (channel-put send-entered (Envelope-message envelope))
                                 (take send-gate))
                               (set-box! published
                                 (cons [(Envelope-message envelope)
                                        (Envelope-expire envelope)]
                                       (unbox published)))
                               (actor-output-send! output envelope key))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (def ah (host.actor-host))
                   (def (request (n : :symbol) (expire :? :integer))
                     (ActorHost-send! ah
                       (Envelope source: (LocalActor (current-thread))
                                 dest: (Handle b "target")
                                 message: n protocol: "/application/allowed"
                                 continue: (Continue protocol: "/reply")
                                 expire: expire)))
                   (def sender
                     (start-worker
                      (lambda ()
                        ;; 'gone expires while its establishment is held;
                        ;; 'stays survives and holds the publication gate.
                        (request 'gone (+ (unbox clock) 5))
                        (request 'stays (+ (unbox clock) 900))
                        (thread-receive 10 'release)
                         (set-box! clock (+ start 100))
                        ;; Missing expiration selects admission time plus the
                        ;; configured ttl once; explicit expiration is kept.
                        (request 'defaulted #f)
                         (request 'doomed (+ start 105))
                         (request 'explicit (+ start 500))
                        (thread-send parent 'queued))))
                   (take established)
                    (set-box! clock (+ start 10))
                   (channel-put establish-gate #t)
                   (check (take send-entered) => 'stays)
                   (thread-send sender 'release)
                   (check (thread-receive 5 'queued) => 'queued)
                   ;; 'doomed expires while queued behind the held publication.
                    (set-box! clock (+ start 110))
                   (channel-put send-gate #t)
                   (await (lambda () (= (length (unbox published)) 3)))
                    (check (reverse (unbox prepared)) => '(stays defaulted explicit))
                    (check (reverse (unbox published))
                           => [['stays (+ start 900)] ['defaulted (+ start 160)]
                               ['explicit (+ start 500)]])
                   (join sender))))))))

      (test-case "prepublication stream replacement retains prepared credentials only for current"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (current-time-seconds)) (clock (box start))
                  (entered (make-channel)) (gate (make-channel)) (scans (make-channel))
                  (attempts 0) (prepared []) (published []) (credentials #f) (grant #f))
             (using (cfg (config) :- HostConfig)
               (set! cfg.retry-delay-initial 4)
               (set! cfg.retry-delay-maximum 16)
               (parameterize ((f/test-clock (lambda () (exact (floor (unbox clock)))))
                              (f/test-recovery-clock (lambda () (unbox clock)))
                              (f/test-random (lambda () 1/2))
                              (f/test-scan (lambda (self now) (channel-put scans now)))
                              (f/test-establish
                               (lambda (self record)
                                 (set! attempts (1+ attempts))
                                 (fake-establish self record)))
                              (f/test-prepare
                               (lambda (context name envelope)
                                 (check (Envelope-auth envelope) => #f)
                                 (set! prepared (cons (Envelope-message envelope) prepared))
                                 (prepare-envelope-auth! context name envelope)
                                 (when (eq? (Envelope-message envelope) 'current)
                                   (set! credentials (Auth-auth (Envelope-auth envelope)))
                                   (set! grant (Continue-auth (Envelope-continue envelope)))
                                   (channel-put entered #t)
                                   (take gate))))
                              (f/test-send
                               (lambda (output envelope key)
                                 (when (eq? (Envelope-message envelope) 'current)
                                   (check-eq? (Auth-auth (Envelope-auth envelope)) credentials)
                                   (check-eq? (Continue-auth (Envelope-continue envelope)) grant))
                                 (check (Auth-auth (Envelope-auth envelope)) ? pair?)
                                 (check (Continue-auth (Envelope-continue envelope)) ? Token?)
                                 (set! published
                                   (cons [(Envelope-message envelope) (Envelope-expire envelope)] published))
                                 (actor-output-send! output envelope key))))
                 (with-fixture-host a context-a book-a cfg
                   (lambda ((host : Host))
                     (send-request! host b 'current expiry)
                     (take entered)
                     (def record (sender-for host b))
                     (def stream (host-sender-stream record))
                     (check attempts => 1)
                     (send-request! host b 'expired-successor (+ start 1))
                     (send-request! host b 'successor (1- expiry))
                     (NetworkMonitor-on-close-stream (monitor host) stream)
                     (check (host-sender-stream-closed? record) => #t)
                     (check published => [])
                     (channel-put gate #t)
                     (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                     (check (f/host-sender-retry-at record) => (+ start 3))
                     (check (f/host-sender-retry-base record) => 8)
                     (set-clock! host clock (+ start 2))
                     (await-scan scans (+ start 2))
                     (check attempts => 1)
                     (check published => [])
                     (set-clock! host clock (+ start 3))
                     (await (lambda () (f/host-sender-waiting? record)))
                     (check attempts => 2)
                     (check (FakeOutStream-closed? (interface-instance-object stream)) => #t)
                     (close-owned! host)
                     (check (reverse prepared) => '(current successor))
                     (check (reverse published) => [['current expiry] ['successor (1- expiry)]])
                     (check (thread-receive 0 'nothing) => 'nothing)))))))))

      (test-case "preparation failure with queued successor and closed stream waits configured retry"
        (with-components
         (lambda (context-a context-b book-a book-b a b expiry)
           (let* ((start (current-time-seconds)) (clock (box start))
                  (entered (make-channel)) (gate (make-channel)) (scans (make-channel))
                  (attempts 0) (prepared []) (published []))
             (using (cfg (config) :- HostConfig)
               (set! cfg.retry-delay-initial 4)
               (set! cfg.retry-delay-maximum 16)
               (parameterize ((f/test-clock (lambda () (exact (floor (unbox clock)))))
                              (f/test-recovery-clock (lambda () (unbox clock)))
                              (f/test-random (lambda () 1/2))
                              (f/test-scan (lambda (self now) (channel-put scans now)))
                              (f/test-establish
                               (lambda (self record)
                                 (set! attempts (1+ attempts))
                                 (when (= attempts 2)
                                   (channel-put entered 'replacement)
                                   (take gate))
                                 (fake-establish self record)))
                              (f/test-prepare
                               (lambda (context name envelope)
                                 (set! prepared (cons (Envelope-message envelope) prepared))
                                 (if (eq? (Envelope-message envelope) 'current)
                                   (begin
                                     (channel-put entered 'prepare)
                                     (take gate)
                                     (raise 'preparation-failure))
                                   (prepare-envelope-auth! context name envelope))))
                              (f/test-send
                               (lambda (output envelope key)
                                 (set! published (cons (Envelope-message envelope) published))
                                 (actor-output-send! output envelope key))))
                 (with-fixture-host a context-a book-a cfg
                   (lambda ((host : Host))
                     (send-request! host b 'current expiry)
                     (check (take entered) => 'prepare)
                     (def record (sender-for host b))
                     (check (and (f/host-sender-output record) #t) => #t)
                     (check (f/host-sender-attempts record) => 1)
                     (send-request! host b 'successor expiry)
                     (check (f/host-sender-queued record) => 1)
                     ;; Close before the failed preparation returns to nonblocking selection.
                     (NetworkMonitor-on-close-stream (monitor host) (host-sender-stream record))
                     (check (host-sender-stream-closed? record) => #t)
                     (channel-put gate #t)
                     (check (!Error-message (Envelope-message (thread-receive 5 'error-timeout)))
                            => "remote delivery unavailable")
                     (await (lambda () (eq? (f/host-sender-phase record) 'retry)))
                     (check (f/host-sender-retry-at record) => (+ start 3))
                     (check (f/host-sender-retry-base record) => 8)
                     (check (f/host-sender-attempts record) => 1)
                     (set-clock! host clock (+ start 11/4))
                     (await-scan scans (+ start 11/4))
                     (check attempts => 1)
                     (check published => [])
                     (set-clock! host clock (+ start 3))
                     (check (take entered) => 'replacement)
                     (check (f/host-sender-attempts record) => 2)
                     (check (f/host-sender-retry-base record) => 8)
                     (channel-put gate #t)
                     (await (lambda () (f/host-sender-waiting? record)))
                     (close-owned! host)
                     (check attempts => 2)
                     (check (reverse prepared) => '(current successor))
                     (check (reverse published) => '(successor))
                     (check (thread-receive 0 'nothing) => 'nothing)))))))))

      (test-case "ordinary preparation failure with reusable output affects only its envelope"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           (let ((delivered (box [])) (failures (box 0)))
             (parameterize ((f/test-establish fake-establish)
                            (f/test-prepare
                             (lambda (context host envelope)
                               (set-box! failures (1+ (unbox failures)))
                               (case (Envelope-message envelope)
                                 ((bad) (raise 'preparation-failure))
                                 ((bad-again)
                                  (raise-contract-violation test-preparation
                                    "test contract violation" (Envelope-message envelope)))
                                 (else (prepare-envelope-auth! context host envelope)))))
                            (f/test-send
                             (lambda (output envelope key)
                               (set-box! delivered
                                 (cons (Envelope-message envelope) (unbox delivered)))
                               (actor-output-send! output envelope key))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (def ah (host.actor-host))
                   (def sender
                     (start-worker
                      (lambda ()
                        (for-each
                         (lambda ((n : :symbol))
                           (ActorHost-send! ah
                             (Envelope source: (LocalActor (current-thread))
                                       dest: (Handle b "target")
                                       message: n protocol: "/application/allowed"
                                       continue: (Continue protocol: "/reply")
                                       expire: expiry)))
                          '(bad good bad-again good-again))
                        (def first-error (thread-receive 5 'error-timeout))
                        (def second-error (thread-receive 5 'error-timeout))
                        (thread-send parent [first-error second-error]))))
                   (with ([first-error second-error] (thread-receive 10 'worker-timeout))
                     (for-each
                      (lambda ((error : Envelope))
                        (check (!Error? (Envelope-message error)) => #t)
                        (check (!Error-code (Envelope-message error))
                               => host-error-remote-unavailable)
                        (check (!Error-message (Envelope-message error))
                               => "remote delivery unavailable"))
                      [first-error second-error])
                     (await (lambda () (= (length (unbox delivered)) 2)))
                     ;; The output stayed reusable: only the two bad envelopes failed.
                      (check (reverse (unbox delivered)) => '(good good-again))
                     (check (unbox failures) => 4)
                     (check (length (senders host)) => 1)
                     (join sender)))))))))

      (test-case "one setup attempt settles current and admitted batch exactly once"
        (for-each
         (lambda (mode)
           (with-components
            (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                     (book-a : AddressBook) (book-b : AddressBook)
                     (a : :string) (b : :string) (expiry : :integer))
              (let ((entered (make-channel)) (gate (make-channel)) (attempts 0)
                    (clock (box (exact (##current-time-point)))))
                (parameterize
                    ((f/test-recovery-clock (lambda () (unbox clock)))
                     (f/test-establish
                      (lambda (self record)
                        (set! attempts (1+ attempts))
                        (channel-put entered #t)
                        (take gate)
                        (if (eq? mode 'unexpected)
                          (raise 'unexpected-worker-failure)
                          (values 'failed #f)))))
                  (with-fixture-host a context-a book-a (config)
                    (lambda ((host : Host))
                      (def ah (host.actor-host))
                      (def (request n)
                        (ActorHost-send! ah
                          (Envelope source: (LocalActor (current-thread))
                                    dest: (Handle b "target") message: n
                                    protocol: "/application/allowed"
                                    continue: (Continue protocol: "/reply") expire: expiry)))
                      (request 'current)
                      (check (take entered) => #t)
                      (def record (sender-for host b))
                      (def worker (remember-worker! (f/host-sender-worker record)))
                       (def queued (if (eq? mode 'one) [] '(q1 q2)))
                      ;; Establishment cannot fail until all this batch is admitted.
                      (for-each request queued)
                      (check (length (senders host)) => 1)
                      (channel-put gate #t)
                      (join worker)
                      (for-each
                       (lambda (_)
                         (using (reply (thread-receive 5 'error-timeout) : Envelope)
                           (check (!Error-message (Envelope-message reply))
                                  => "remote delivery unavailable")))
                       (cons 'current queued))
                      (check (thread-receive 0 'nothing) => 'nothing)
                      (check attempts => 1)
                       (await (lambda () (null? (active-senders host))))
                       (check (length (senders host)) => 1)
                       ;; A fresh arrival cannot bypass the fixed cooldown.
                       (request 'fresh)
                       (check attempts => 1)
                       (set-clock! host clock (f/host-sender-cooldown-until record))
                      (take entered)
                      (def fresh-worker
                        (remember-worker! (f/host-sender-worker (sender-for host b))))
                      (channel-put gate #t)
                      (join fresh-worker)
                      (check (!Error? (Envelope-message (thread-receive 5 'error-timeout))) => #t)
                      (check (thread-receive 0 'nothing) => 'nothing)
                      (check attempts => 2))))))))
          '(one batch unexpected)))

      (test-case "terminal publication outcomes never duplicate current settlement"
        (for-each
         (lambda (outcome)
           (with-components
            (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                     (book-a : AddressBook) (book-b : AddressBook)
                     (a : :string) (b : :string) (expiry : :integer))
              (let ((entered (make-channel)) (gate (make-channel)) (publications 0))
                (parameterize
                    ((f/test-establish fake-establish)
                     (f/test-send
                      (lambda (output envelope key)
                        (set! publications (1+ publications))
                        (channel-put entered #t)
                        (take gate)
                        (with-catch
                         (lambda (e) (unless (io-closed-error? e) (raise e)))
                         (lambda () (actor-output-close! output)))
                        (if (eq? outcome 'retired)
                          (actor-output-send! output envelope key)
                          (values outcome 'publication-failure)))))
                  (with-fixture-host a context-a book-a (config 8 4 256 1)
                    (lambda ((host : Host))
                      (def ah (host.actor-host))
                      (def (request n)
                        (ActorHost-send! ah
                          (Envelope source: (LocalActor (current-thread))
                                    dest: (Handle b "target") message: n
                                    protocol: "/application/allowed"
                                    continue: (Continue protocol: "/reply") expire: expiry)))
                      (request 'current)
                      (take entered)
                      (def worker
                        (remember-worker! (f/host-sender-worker (sender-for host b))))
                      (request 'queued)
                      (channel-put gate #t)
                      (join worker)
                      (using (reply (thread-receive 5 'error-timeout) : Envelope)
                        (check (!Error-message (Envelope-message reply))
                               => (if (eq? outcome 'uncertain)
                                    "remote delivery uncertain"
                                    "remote delivery unavailable")))
                      (using (reply (thread-receive 5 'error-timeout) : Envelope)
                        (check (!Error-message (Envelope-message reply))
                               => "remote delivery unavailable"))
                      (check (thread-receive 0 'nothing) => 'nothing)
                      (check publications => 1)
                       (await (lambda () (null? (active-senders host))))
                       (check (length (senders host)) => 1))))))))
          '(retired failed uncertain)))

      (test-case "queued item ahead of wake is revalidated after blocking selection"
        (for-each
         (lambda (boundary)
           (with-components
            (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                     (book-a : AddressBook) (book-b : AddressBook)
                     (a : :string) (b : :string) (expiry : :integer))
              (let ((waiting (make-channel)) (gate (make-channel))
                    (prepared []) (published []) (waits 0))
                (parameterize
                    ((f/test-establish fake-establish)
                      (f/test-selection-wait
                       (lambda ()
                         (set! waits (1+ waits))
                         (when (= waits 1) (channel-put waiting #t) (take gate))))
                     (f/test-prepare
                      (lambda (context name envelope)
                        (set! prepared (cons (Envelope-message envelope) prepared))
                        (prepare-envelope-auth! context name envelope)))
                     (f/test-send
                      (lambda (output envelope key)
                        (set! published (cons (Envelope-message envelope) published))
                        (values 'sent #f))))
                  (with-fixture-host a context-a book-a (config)
                    (lambda ((host : Host))
                      (def ah (host.actor-host))
                      (def (request n)
                        (ActorHost-send! ah
                          (Envelope source: (LocalActor (current-thread))
                                    dest: (Handle b "target") message: n
                                    protocol: "/application/allowed"
                                    continue: (Continue protocol: "/reply") expire: expiry)))
                      (request 'first)
                      (check (take waiting) => #t)
                      (def record (sender-for host b))
                      (def worker (remember-worker! (f/host-sender-worker record)))
                      ;; Worker observed live/empty, but has not actually dequeued.
                      (request 'queued)
                      (def closer
                        (if (eq? boundary 'shutdown)
                          (start-worker (lambda () (Host-close host)))
                          #f))
                      (if closer
                        (await (lambda () (slot-ref (host-state host) 'closed?)))
                         (NetworkMonitor-on-close-stream (monitor host) (host-sender-stream record)))
                       ;; The queued envelope precedes the shutdown/closure wake.
                       (channel-put gate #t)
                       (unless closer
                         (await (lambda () (member 'queued published)))
                         (close-owned! host))
                       (join worker)
                       (when closer (join closer))
                       (check (reverse prepared) => (if closer '(first) '(first queued)))
                       (check (reverse published) => (if closer '(first) '(first queued)))
                      (check (thread-receive 0 'nothing) => 'nothing)
                      (check (senders host) => []))))))))
          '(shutdown stream-close)))

      (test-case "expired admission and empty no-output retirement release peer capacity"
        (for-each
         (lambda (boundary)
           (with-components
            (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                     (book-a : AddressBook) (book-b : AddressBook)
                     (a : :string) (b : :string) (expiry : :integer))
              (let ((entered (make-channel)) (gate (make-channel))
                    (now (current-time-seconds)) (phase 'expired)
                    (establishments 0) (preparations 0) (publications 0))
                (def deadline (+ now 1))
                (def (hold)
                  (when (eq? phase 'expired)
                    (channel-put entered #t)
                    (take gate)))
                (parameterize
                    ((f/test-clock (lambda () now))
                     (f/test-admission (if (eq? boundary 'admission) hold void))
                     (f/test-worker-entry (if (eq? boundary 'selection) hold void))
                     (f/test-establish
                      (lambda (self record)
                        (set! establishments (1+ establishments))
                        (fake-establish self record)))
                     (f/test-prepare
                      (lambda (context name envelope)
                        (set! preparations (1+ preparations))
                        (prepare-envelope-auth! context name envelope)))
                     (f/test-send
                      (lambda (output envelope key)
                        (set! publications (1+ publications))
                        (values 'sent #f))))
                   (with-fixture-host a context-a book-a (config 2 4)
                    (lambda ((host : Host))
                      (def ah (host.actor-host))
                      (def submitter
                        (start-worker
                         (lambda ()
                           (ActorHost-send! ah
                             (Envelope source: (LocalActor (current-thread))
                                       dest: (Handle b "target") message: 'expires
                                       protocol: "/application/allowed" expire: deadline)))))
                      (check (take entered) => #t)
                      (check (< now deadline) => #t)
                      (def record (sender-for host b))
                      (def worker
                        (and record (remember-worker! (f/host-sender-worker record))))
                      (check (and worker #t) => (eq? boundary 'selection))
                      (set! now deadline)
                      (channel-put gate #t)
                       (join submitter)
                       (when worker (join worker))
                       (await (lambda () (null? (senders host))))
                      (check establishments => 0)
                      (check preparations => 0)
                      (check publications => 0)
                       ;; Without another send to b, its released slot is reusable.
                      (set! phase 'fresh)
                      (ActorHost-send! ah
                        (Envelope source: (LocalActor (current-thread))
                                  dest: (Handle (fixture-did 3) "target") message: 'fresh
                                  protocol: "/application/allowed" expire: expiry))
                      (await (lambda () (= publications 1)))
                      (check establishments => 1)
                      (check preparations => 1))))))))
          '(admission selection)))

      (test-case "sender cleanup failure is shared by concurrent and repeated closers"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (let ((published (make-channel)) (closing (make-channel))
                 (shared-wait (make-channel))
                 (gate (make-channel)) (closes 0))
             (parameterize
                 ((f/test-establish fake-establish)
                  (f/test-close-wait (lambda () (channel-put shared-wait #t)))
                  (f/test-send
                   (lambda (output envelope key)
                     (channel-put published #t)
                     (values 'sent #f)))
                  (f/test-output-close
                   (lambda (output)
                     (set! closes (1+ closes))
                     (channel-put closing #t)
                     (take gate)
                     (with-catch
                      (lambda (e) (unless (io-closed-error? e) (raise e)))
                      (lambda () (actor-output-close! output)))
                     (raise 'sender-cleanup-failure))))
               (using (host (own-transport!
                            (f/new-host/with-address-book a context-a book-a config: (config))
                             Host-close '(failed sender-cleanup-failure)) : Host)
                 (ActorHost-send! (host.actor-host)
                   (Envelope source: (LocalActor (current-thread))
                             dest: (Handle b "target") message: 'first
                             protocol: "/application/allowed" expire: expiry))
                 (take published)
                 (def worker
                   (remember-worker! (f/host-sender-worker (sender-for host b))))
                 (def (close-result)
                   (with-catch (lambda (e) ['failed e])
                     (lambda () (Host-close host) 'closed)))
                 (def first (start-worker close-result))
                 (take closing)
                 (def second (start-worker close-result))
                 (check (take shared-wait) => #t)
                 (check (length (senders host)) => 1)
                 (channel-put gate #t)
                  (check (join first) => '(failed sender-cleanup-failure))
                  (check (join second) => '(failed sender-cleanup-failure))
                 (join worker)
                  (check (close-result) => '(failed sender-cleanup-failure))
                 (check closes => 1)))))))

      (test-case "peer stream closure wakes a parked sender and retires without redialing"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (let ((delivered (box [])) (established (box 0)) (closed-outputs (box 0)))
             (parameterize ((f/test-establish
                             (lambda (self record)
                               (set-box! established (1+ (unbox established)))
                               (fake-establish self record)))
                            (f/test-send
                             (lambda (output envelope key)
                               (set-box! delivered
                                 (cons (Envelope-message envelope) (unbox delivered)))
                               (actor-output-send! output envelope key)))
                            (f/test-output-close
                             (lambda (output)
                               (set-box! closed-outputs (1+ (unbox closed-outputs)))
                               (actor-output-close! output))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (def ah (host.actor-host))
                   (ActorHost-send! ah
                     (Envelope source: (LocalActor (current-thread))
                               dest: (Handle b "target")
                               message: 'only protocol: "/application/allowed"
                               expire: expiry))
                   (await (lambda () (member 'only (unbox delivered))))
                   (check (unbox established) => 1)
                   ;; Parked with a live cached output. Publish the registered
                   ;; stream identity, then deliver the close notification.
                   (def record (sender-for host b))
                   (check record ? host-sender?)
                    (def stream (host-sender-stream record))
                    ;; Same peer, different exact Stream: a late close must not
                    ;; retire the current sender or enqueue its terminal wake.
                    (NetworkMonitor-on-close-stream (monitor host) (new-fake-stream b))
                    (check (host-sender-stream-closed? record) => #f)
                    (check (length (senders host)) => 1)
                    (NetworkMonitor-on-close-stream (monitor host) stream)
                   (await (lambda () (null? (senders host))))
                   (check (unbox closed-outputs) => 1)
                   ;; No redialing without queued work.
                   (check (unbox established) => 1))))))))

      (test-case "closure between the open callback and open-stream! return is remembered"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           ;; B trusts A's transport credentials for the connection and stream.
           (for-each
            (lambda (protocol)
              (context-b.add-input-anchor! (context-a.grant! DELEGATE a b protocol expiry)))
            ["/network" "/ensemble/actor"])
            (context-a.add-input-anchor! (context-b.grant! DELEGATE b a "/network" expiry))
            (let ((outputs (box 0)) (sends (box 0)) (opens 0) (host-box (box #f)))
             (parameterize
                 ((f/test-open-output
                   (lambda (stream limit timeout)
                     (set-box! outputs (1+ (unbox outputs)))
                     (open-actor-output stream limit timeout)))
                  (f/test-send
                   (lambda (output envelope key)
                     (set-box! sends (1+ (unbox sends)))
                     (actor-output-send! output envelope key)))
                  (f/test-open-stream
                   (lambda (connection)
                     (let (stream
                           (Connection-open-stream! connection proto:/ensemble/actor
                                                   lease: 'connection))
                        ;; Close before returning: the registration made during
                        ;; the prompt callback retains the close notification.
                        (set! opens (1+ opens))
                        (Stream-close stream)
                       (await
                        (lambda ()
                          (let (record (sender-for (unbox host-box) b))
                            (and record (host-sender-stream-closed? record)))))
                       stream))))
               (using (host-b (own-transport!
                               (new-host b context-b book-b config: (config)
                                         listen: [(InetAddress localhost4 0)])
                               Host-close) : Host)
                 (let (address
                       (car (Network-listening (slot-ref (host-state host-b) 'network))))
                   (book-a.set-static-host-registration! b
                     (HostRegistration host: b addresses: [address] aliases: []
                                       issued-at: #f expire: #f))
                   (with-fixture-host a context-a book-a (config)
                     (lambda ((host-a : Host))
                       (set-box! host-box host-a)
                       (def ah (host-a.actor-host))
                       (def sender
                         (start-worker
                          (lambda ()
                            (ActorHost-send! ah
                              (Envelope source: (LocalActor (current-thread))
                                        dest: (Handle b "target")
                                        message: 'close-race protocol: "/application/allowed"
                                        continue: (Continue protocol: "/reply")
                                        expire: expiry))
                            (def failure (thread-receive 10 'error-timeout))
                            (thread-send parent failure)
                             (await (lambda () (null? (active-senders host-a))))
                            (thread-receive 0 'nothing))))
                       (def failure (thread-receive 15 'worker-timeout))
                       (check (!Error? (Envelope-message failure)) => #t)
                       (check (!Error-message (Envelope-message failure))
                              => "remote delivery unavailable")
                        ;; The remembered close retired the setup before an
                        ;; output was published on the dead stream.
                         (check opens => 3)
                        (check (unbox outputs) => 0)
                       (check (unbox sends) => 0)
                        (await (lambda () (null? (active-senders host-a))))
                       (check (join sender) => 'nothing))))))))))

      (test-case "close wakes blocked and parked senders and joins them before dependencies close"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           (def c (fixture-did 3))
           (let ((entered (make-channel)) (gate (make-channel))
                 (network-closed (make-channel))
                 (context-closed? #f) (output-closes (box 0))
                 (delivered (box [])) (host-box (box #f)))
             (parameterize ((f/test-establish fake-establish)
                            (f/test-send
                             (lambda (output envelope key)
                               ;; Sender workers are actor threads whose locals
                               ;; avoid the global table; close is forbidden.
                               (check (actor-thread? (current-thread)) => #t)
                               (check (thread-local-get host-thread-key) => 'sender)
                               (check (do-with-lock __thread-locals-mutex
                                        (hash-key? __thread-locals (current-thread)))
                                      => #f)
                               (check-exception
                                (Host-close (unbox host-box)) ContractViolation?)
                               (check (slot-ref (host-state (unbox host-box)) 'closed?)
                                      => #f)
                               (set-box! delivered
                                 (cons (Envelope-message envelope) (unbox delivered)))
                               (using (dest (Envelope-dest envelope) : Handle)
                                 (when (equal? dest.host b)
                                   (channel-put entered (Envelope-message envelope))
                                   (take gate)))
                               (actor-output-send! output envelope key)))
                            (f/test-context-close (lambda () (set! context-closed? #t)))
                            (f/test-network-close
                             (lambda (network)
                               (channel-put network-closed #t)
                               (Network-close network)))
                            (f/test-output-close
                             (lambda (output)
                               ;; Owned output cleanup precedes context close.
                               (check context-closed? => #f)
                               (set-box! output-closes (1+ (unbox output-closes)))
                               (actor-output-close! output))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (set-box! host-box host)
                   (def ah (host.actor-host))
                   (def sender
                     (start-worker
                      (lambda ()
                        (def (request (peer : :string) (n : :symbol))
                          (ActorHost-send! ah
                            (Envelope source: (LocalActor (current-thread))
                                      dest: (Handle peer "target")
                                      message: n protocol: "/application/allowed"
                                      continue: (Continue protocol: "/reply")
                                      expire: expiry)))
                         (request b 'blocked-1)
                         (thread-send parent 'sent-1)
                         (when (eq? (thread-receive 10 'go-timeout) 'go)
                           (request b 'blocked-2)
                           (request c 'parked)
                           (thread-send parent 'sent-rest)
                           ;; An early teardown stop also ends the preceding wait.
                           (let loop ()
                             (let (item (thread-receive 30 'gate-timeout))
                               (unless (eq? item 'stop) (loop))))))))
                    (on-fixture-stop! (lambda () (thread-send sender 'stop)))
                   (check (thread-receive 5 'sent-1) => 'sent-1)
                   (check (take entered) => 'blocked-1)
                   (thread-send sender 'go)
                   (check (thread-receive 5 'sent-rest) => 'sent-rest)
                   (await (lambda () (member 'parked (unbox delivered))))
                   ;; Two concurrent closers share one completion.
                   (def closers
                     (map (lambda (_) (start-worker (lambda () (Host-close host))))
                           '(1 2)))
                   (take network-closed)
                   ;; Release the blocked current; its successor is abandoned.
                   (channel-put gate #t)
                   (for-each join closers)
                   (check context-closed? => #t)
                   (check (unbox output-closes) => 2)
                   (check (null? (senders host)) => #t)
                   (check (member 'blocked-2 (unbox delivered)) => #f)
                   ;; Closed hosts reject new admission synchronously.
                   (check-exception
                    (ActorHost-send! ah
                      (Envelope source: (LocalActor (current-thread))
                                dest: (Handle b "target")
                                message: 'late protocol: "/application/allowed"))
                    Closed?)
                   (thread-send sender 'stop)
                   (join sender))))))))

      (test-case "close during setup abandons the cycle without late errors"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
            (let ((established (make-channel)) (establish-gate (make-channel))
                  (inspect (make-channel)))
             (parameterize ((f/test-establish
                             (lambda (self record)
                               (channel-put established #t)
                               (take establish-gate)
                               ;; The real establishment path rechecks close
                               ;; under the Host mutex before any dialing.
                               (f/host-sender-establish! self record))))
               (with-fixture-host a context-a book-a (config)
                 (lambda ((host : Host))
                   (def ah (host.actor-host))
                   (def sender
                     (start-worker
                      (lambda ()
                        (ActorHost-send! ah
                          (Envelope source: (LocalActor (current-thread))
                                    dest: (Handle b "target")
                                    message: 'in-setup protocol: "/application/allowed"
                                    continue: (Continue protocol: "/reply")
                                    expire: expiry))
                         ;; Inspect only after the Host closer has joined its sender.
                         (take inspect)
                         (thread-send parent (thread-receive 0 'nothing)))))
                    (take established)
                    (def closer (start-worker (lambda () (Host-close host))))
                    (await (lambda ()
                             (do-with-lock (slot-ref (host-state host) 'mutex)
                               (slot-ref (host-state host) 'closed?))))
                    (channel-put establish-gate #t)
                    (join closer)
                    (channel-put inspect #t)
                   (check (thread-receive 5 'sender-report) => 'nothing)
                   (check (null? (senders host)) => #t)
                   (join sender))))))))

      (test-case "listener failure joins admitted reader and early error-sender work"
        (with-components
         (lambda ((context-a : CapabilityContext) (context-b : CapabilityContext)
                  (book-a : AddressBook) (book-b : AddressBook)
                  (a : :string) (b : :string) (expiry : :integer))
           (def parent (current-thread))
           ;; The host under construction trusts A's request and continuation
           ;; credentials for the synthetic verified inbound stream.
           (for-each
            (lambda (protocol)
              (context-b.add-input-anchor! (context-a.grant! DELEGATE a b protocol expiry)))
            ["/application/allowed" "/reply"])
           (let ((connect-entered (make-channel)) (connect-gate (make-channel))
                 (listener-phase (make-channel))
                 (network-closed (make-channel))
                 (state-box (box #f)) (in-stream-box (box #f)) (calls 0))
             (parameterize
                 ((f/test-listen
                   (lambda (network address)
                     (set! calls (1+ calls))
                     (if (= calls 1)
                       (let* ((bound (Network-listen! network address))
                              (m (slot-ref (interface-instance-object network) 'monitor))
                              (request
                               (Envelope source: (Handle a "requester")
                                         dest: (Handle b "missing")
                                         message: 'probe protocol: "/application/allowed"
                                         continue: (Continue protocol: "/reply")
                                         expire: expiry))
                              (prepared
                               (begin
                                 (prepare-envelope-auth! context-a a request)
                                 request))
                              (raw-stream
                               (Stream
                                (FakeInStream
                                 (Connection (FakeConnection peer: a))
                                 (Reader (open-buffered-reader
                                          (compressed-envelope
                                           prepared
                                           (CapabilityContext-get-principal context-a a))))
                                 #f))))
                         (set-box! state-box
                           (slot-ref (interface-instance-object m) 'host))
                         (set-box! in-stream-box raw-stream)
                         (NetworkMonitor-on-open-stream m raw-stream)
                         bound)
                       (begin
                         (take listener-phase)
                         (raise 'listen-failure)))))
                  (f/test-book fake-book)
                  (f/test-connect
                    (lambda (network peer addrs)
                      (channel-put connect-entered #t)
                     (take connect-gate)
                     (Network-connect! network peer addrs lease: 'renewable)))
                  (f/test-network-close
                   (lambda (network)
                     (channel-put network-closed #t)
                     (Network-close network))))
               (def builder
                 (start-worker
                   (lambda ()
                     (with-catch (lambda (e) ['failed e])
                       (lambda ()
                         (f/new-host/with-address-book b context-b book-b config: (config)
                                     listen: [(InetAddress localhost4 0)
                                              (InetAddress localhost4 0)])
                         ['built])))))
               ;; The inbound reader dispatched the missing-actor error and its
               ;; sender worker is now blocked in establishment.
               (check (take connect-entered) => #t)
               (channel-put listener-phase #t)
               (take network-closed)
               ;; Releasing establishment lets the constructor finish joining it.
               (channel-put connect-gate #t)
               (check (join builder) => '(failed listen-failure))
               ;; Both owned workers removed their own records before the join
               ;; completed; the abandoned error reply settled without recursion.
               (check (hash-length (slot-ref (unbox state-box) 'readers)) => 0)
               (check (hash-length (slot-ref (unbox state-box) 'senders)) => 0)
               (check (FakeInStream-closed?
                       (interface-instance-object (unbox in-stream-box))) => #t)
               ;; Failed construction never closes the caller-owned components.
               (check (CapabilityContext-get-principal context-b b) ? PrivKey?)
               (check (AddressBook-host-addresses book-b b) => []))))))
))))
