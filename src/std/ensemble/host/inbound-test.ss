;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Real inbound delivery plus deterministic Host ownership boundaries
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import (for-syntax (only-in :gerbil/expander core-resolve-path))
          :std/test
          (only-in :gerbil/runtime/thread
                   actor-thread? actor-thread-locals __thread-locals __thread-locals-mutex)
          :std/error
          :std/interface
          :std/io
          :std/actor
          :std/sync/channel
          :std/time/time
          :std/net/address
          :std/crypto/pkey
          :std/encoding/zlib
          :std/vector/u8vector
          :std/ensemble/network
          (only-in :std/ensemble/network/error AdmissionRefused?)
          :std/ensemble/ucan/interface
          :std/ensemble/ucan/context
          :std/ensemble/ucan/ext
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          :std/ensemble/host/addrbook
          (only-in ./api Host Host? Host-close Host-actor-host current-host call-with-host)
        (rename-in (only-in ./host new-host/with-address-book)
                   (new-host/with-address-book new-host))
          ./config
          ./thread
          ./proto
          ./auth
          ./codec
          ./input
          ./output)
  (export inbound-test)

  ;; Actual Host source, with exact-count boundary substitutions. The real-network
  ;; case below uses the production new-host, not this instrumented module.
  (defsyntax (inbound-fixture-module stx)
    (syntax-case stx ()
      ((_ name path base-path sender-path)
       (let ((counts (make-vector 13 0)))
         (def (hook index replacement)
           (vector-set! counts index (1+ (vector-ref counts index)))
           replacement)
          (def (walk x)
            (cond
             ((equal? x '(host-default-resolver-config address-book)) #f)
             ((equal? x '(exact (##current-time-point)))
              (hook 9 '((test-recovery-clock))))
             ((and (pair? x) (eq? (car x) 'when)
                   (equal? (cadr x) '(and (null? streams) (null? connections) (null? senders)
                                         (null? readers) (null? tasks))))
              (hook 10 `(begin ((test-scan) self now) ,(cons (car x) (walk (cdr x))))))
             ((equal? x '(stream.close))
              (hook 11 '((test-idle-close) stream)))
             ((equal? x '(seconds->time deadline))
              (hook 12 '(test-wait-time deadline)))
            ((equal? x '(open-actor-input reader.stream self.config.maximum-message-size self.context self.name))
             (hook 0 '((test-open) reader.stream self.config.maximum-message-size self.context self.name)))
            ((equal? x '(actor-input-receive! input)) (hook 1 '((test-receive) input)))
            ((equal? x '(actor-input-close! input)) (hook 2 '((test-close) input)))
            ((equal? x '(self.network.close)) (hook 3 '((test-network-close) self.network)))
            ((equal? x '(self.network.listen! address)) (hook 4 '((test-listen) self.network address)))
            ((equal? x '(envelope-expired? envelope))
             (hook 5 '(envelope-expired? envelope ((test-clock)))))
            ((equal? x '(host-dispatch-input! self value))
             (hook 6 '(begin ((test-dispatch) self value) (host-dispatch-input! self value))))
            ((equal? x '(self.context.close)) (hook 7 '(begin ((test-context-close)) (self.context.close))))
            ((equal? x '(do-with-lock self.mutex
                          (and (not self.closed?)
                               (using (dest envelope.dest : Handle)
                                 (cond
                                  ((hash-get self.names dest.actor)
                                   => (lambda ((entry :- host-entry))
                                        (and (not (host-detach-dead-entry! self entry)) entry)))
                                  (else #f))))))
             (hook 8 `(begin ((test-dispatch-lock) self envelope) ,x)))
            ((and (pair? x) (eq? (car x) 'export)) '(begin))
            ((and (pair? x) (eq? (car x) 'import))
             (cons 'import
                   (map walk (filter (lambda (x) (not (memq x '(./base ./sender))))
                                     (cdr x)))))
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
         (let (forms (append (read-forms #'base-path) (read-forms #'sender-path)
                            (read-forms #'path)))
            (unless (equal? counts '#(1 1 1 1 1 8 1 1 1 1 1 1 2))
             (error "Host inbound fixture boundaries changed" counts))
           (datum->syntax #'name
             `(module ,(stx-e #'name)
                (export #t)
                ,@forms
                (def test-open (make-parameter open-actor-input))
                (def test-dispatch-lock (make-parameter (lambda args (void))))
                (def test-receive (make-parameter actor-input-receive!))
                (def test-close (make-parameter actor-input-close!))
                (def test-network-close (make-parameter Network-close))
                (def test-listen (make-parameter Network-listen!))
                 (def test-clock (make-parameter current-time-seconds))
                 (def test-recovery-clock (make-parameter (lambda () (exact (##current-time-point)))))
                 (def test-scan (make-parameter (lambda (self now) (void))))
                 (def test-idle-close (make-parameter Stream-close))
                 (def (test-wait-time (deadline : :real)) => :time
                   (seconds->time (+ (##current-time-point)
                                     (max 0 (- deadline ((test-recovery-clock)))))))
                (def test-dispatch (make-parameter (lambda args (void))))
                (def test-context-close (make-parameter void)))))))))

  ;; Isolated concrete types: fixture methods never replace production methods.
  (inbound-fixture-module fixture "host.ss" "base.ss" "sender.ss")
  (import (prefix-in fixture f/))

  ;; One owner outlives every observation and finalizer in a component fixture.
  ;; A timed-out join keeps both the handle and its borrowed resources reachable.
  (defstruct fixture-owner
    ((mutex : :mutex)
     (workers : HashTable)
     (gates : HashTable)
     (transports : HashTable)
     (releases : :list)
     (resources : :list)
     (stopping? : :boolean)))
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

  ;; Repeated cleanup joins the same closer, including after an observation timed
  ;; out. Deliberate concurrent-closer tests still create independently owned workers.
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
          (when (eq? value 'gate-timeout) (error "inbound fixture gate timeout"))
          value))))

  (def (join (worker : :thread) (timeout : :real := 8)) => :t
    (remember-worker! worker)
    (let (result (thread-join! worker timeout 'join-timeout))
      (when (eq? result 'join-timeout) (error "inbound worker join timeout; handle retained"))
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
      ;; Release cooperative gates before starting transport close/join work.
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
                    ;; An uncaught worker exception is join completion, not a
                    ;; running worker. Other join failures do not prove completion.
                    (if (thread-dead? worker)
                      (unless failure (set! failure e))
                      (set! incomplete? #t)))
                  (lambda ()
                    (when (eq? (thread-join! worker deadline timeout) timeout)
                      (set! incomplete? #t))))
                 (hash-put! joined worker #t))
               pending)
              ;; A worker can have spawned a child before completing its join.
              (unless incomplete? (loop))))))
      (when incomplete?
        ;; Do not dispose of a context/book/store still borrowed by a worker.
        ;; Keep the entire owner for diagnosis; never replace or terminate workers.
        (set! retained-fixtures (cons owner retained-fixtures))
        (error "Fixture workers did not finish; handles and resources retained"))
      (hash-for-each
       (lambda (_ (transport : fixture-transport))
         (attempt (lambda () (check (thread-join! transport.worker) => transport.expected))))
       owner.transports)
      (for-each attempt owner.resources)
      (when failure (raise failure))))

  (def (await (predicate : :procedure)) => :void
    (let (end (+ (##current-time-point) 5))
      (let loop ()
        (unless (predicate)
          (when (> (##current-time-point) end) (error "inbound observation timeout"))
          (thread-sleep! .001)
          (loop)))))

  (def (readers (host : Host)) => :list
    (let (self (interface-instance-object host))
      (do-with-lock (slot-ref self 'mutex) (hash-values (slot-ref self 'readers)))))

  (def (config) => HostConfig
    (normalize-host-config
     (HostConfig memory-budget: (expt 2 28) maximum-message-size: 1020)
     max-connections: 8 max-streams: 4))

  ;; Generate keys after opening contexts, then trust only the local root. Real
  ;; transport anchors are installed independently of application authority.
  (def (with-components (proc : :procedure)) => :void
    (let (owner (fixture-owner (make-mutex) (make-hash-table-eq)
                              (make-hash-table-eq) (make-hash-table-eq) [] [] #f))
      (parameterize ((current-fixture-owner owner))
        (unwind-protect!
          (using ((store (own-resource! (make-memory-keystore #u8(1 2 3)) Keystore-close) : Keystore)
                  (sender (own-resource! (open-capability-context ":memory:" store)
                                        CapabilityContext-close) : CapabilityContext)
                  (receiver (own-resource! (open-capability-context ":memory:" store)
                                          CapabilityContext-close) : CapabilityContext)
                  (book (own-resource! (new-address-book ":memory:") AddressBook-close) : AddressBook))
            (let ((a (store.generate-key!)) (b (store.generate-key!)))
              (sender.add-root! a)
              (receiver.add-root! b)
              (proc sender receiver book a b (+ (current-time-seconds) 300))))
          (finish-fixture! owner)))))

  (defclass SenderMonitor () final: #t)
  (implement NetworkMonitor SenderMonitor
    (allow-connection? (lambda args #t))
    (on-open-connection (lambda args (void)))
    (on-close-connection (lambda args (void)))
    (allow-stream? (lambda args #t))
    (on-open-stream (lambda args (void)))
    (on-close-stream (lambda args (void))))

  (defclass FakeConnection ((peer : :string) (closed? : :boolean := #f)) final: #t)
  (def (unexpected . args) (error "unexpected fixture operation"))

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

  ;; Distinct connections deliberately reuse numeric stream ID 1. The reader can
  ;; hold an unfinished compressed prefix until Stream.close cooperatively wakes it.
  (defstruct FakeStream
    ((connection : Connection)
     (direction : :fixnum)
     (protocol : :string)
     (source : Reader)
     (closed? : :boolean)
     (closes : :fixnum)
     (reader-closes : :fixnum)
     (entered : Channel)
     (release : Channel)
     (wake :? :symbol)))
  (defstruct FakeReader ((stream : FakeStream)))
  (implement
   (Closer
    (FakeReader
     (close (lambda (self)
              (set! self.stream.reader-closes (1+ self.stream.reader-closes))
              (self.stream.source.close)))))
   (Reader
    (FakeReader
     (read (lambda (self bytes start end need)
             (using (stream self.stream : FakeStream)
               (when stream.closed? (raise-io-closed 'fake-read "aborted"))
               (let (n (stream.source.read bytes start end need))
                 (if (positive? n) n
                     (begin
                       (channel-put stream.entered #t)
                       ;; Preserve the actual wake reason even if input catches
                       ;; this failure and subsequently closes the Stream itself.
                       (set! stream.wake (channel-get stream.release 5 'watchdog))
                       (when (eq? stream.wake 'watchdog)
                         (raise-timeout 'fake-read "fixture read watchdog"))
                       (raise-io-closed 'fake-read "aborted"))))))))))
  (implement
   (Closer
    (FakeStream
     (close (lambda (self)
              (unless self.closed?
                (set! self.closed? #t)
                (set! self.closes (1+ self.closes))
                (channel-put self.release 'stream-close))))))
   (NetworkTimeout
    (FakeStream
     (set-input-timeout! unexpected)
     (set-output-timeout! unexpected)))
   (Stream
    (FakeStream
     (connection (lambda (self) self.connection))
     (id (lambda (_) 1))
     (direction (lambda (self) self.direction))
     (protocol (lambda (self) self.protocol))
     (expire (lambda (_) 0))
     (reader (lambda (self) (Reader (FakeReader self))))
     (writer unexpected))))

  (def (fake-stream (peer : :string) (bytes : :u8vector := #u8())) => Stream
    (let (stream (Stream (FakeStream (Connection (FakeConnection peer: peer)) DIRECTION-IN "/ensemble/actor/v0"
                                    (Reader (open-buffered-reader bytes)) #f 0 0 (make-channel) (make-channel) #f)))
      (on-fixture-stop! (lambda () (Stream-close stream)))
      stream))

  (def (partial-frame (size : :fixnum)) => :u8vector
    (let (prefix (make-u8vector 4))
      (u8vector-u32-set! prefix 0 size big)
      (using (sink (open-buffered-writer #f) : BufferedWriter)
        (using (writer (open-deflate-writer sink) : DeflateWriter)
          (unwind-protect!
            (begin (writer.write prefix) (writer.flush) (get-memory-output-u8vector sink #f))
            (writer.close))))))

  (def fixture-context (make-parameter (lambda (ctx) ctx)))
  (def fixture-close-result (make-parameter 'closed))

  (defstruct GatedContext ((base : CapabilityContext) (hook : :procedure)))
  (implement
   (Closer
    (GatedContext
     (close (lambda (self) (self.base.close)))))
   (CapabilityContext
    (GatedContext
     (normalize-did unexpected)
     (add-principal! unexpected)
     (principals unexpected)
     (sign! unexpected)
     (save-token! unexpected)
     (list-tokens unexpected)
     (add-output-anchor! unexpected)
     (remove-output-anchor! unexpected)
     (output-anchors unexpected)
     (add-input-anchor! unexpected)
     (remove-input-anchor! unexpected)
     (input-anchors unexpected)
     (add-root! unexpected)
     (remove-root! unexpected)
     (roots unexpected)
     (public-key (lambda (self did) (self.base.public-key did)))
     (get-principal (lambda (self did) (self.base.get-principal did)))
     (verify (lambda (self token) (self.hook) (self.base.verify token))))))

  (def (compressed-envelope (e : Envelope) (key : PrivKey)) => :u8vector
    (using (sink (open-buffered-writer #f) : BufferedWriter)
      (using (zip (open-deflate-writer sink) : DeflateWriter)
        (using (messages (open-message-writer zip 1020) : MessageWriter)
          (unwind-protect!
            (begin
              (encode-envelope-frame! messages e key)
              (messages.flush)
              (zip.flush)
              (get-memory-output-u8vector sink #f))
            (messages.close))))))

  ;; Register synthetic upstream streams for cooperative Network-close simulation.
  ;; Real ActorInput is the default; hooks replace only explicitly tested boundaries.
  (def (with-fixture (proc : :procedure)) => :void
    (with-components
     (lambda (sender receiver book a b expiry)
       (let ((streams []) (host #f))
         (def (new-stream (bytes : :u8vector := #u8())) => Stream
           (let (s (fake-stream a bytes)) (set! streams (cons s streams)) s))
         (let (network-close (lambda (network)
                               (for-each Stream-close streams)
                               (Network-close network)))
           (parameterize ((f/test-network-close network-close))
             (set! host (own-transport!
                         (f/new-host/with-address-book b ((fixture-context) receiver) book config: (config))
                         (lambda (host)
                           (parameterize ((f/test-network-close network-close)) (Host-close host)))
                         (fixture-close-result)))
             (proc host new-stream sender receiver a b expiry)))))))

  (def (monitor (host : Host)) => NetworkMonitor
    (slot-ref (interface-instance-object host) 'monitor))

  (def (set-clock! (host : Host) (clock :~ box?) (now : :real)) => :void
    (do-with-lock (slot-ref (interface-instance-object host) 'mutex)
      (set-box! clock now)
      (condition-variable-broadcast! (slot-ref (interface-instance-object host) 'scheduler-cv))))

  (def (await-scan (scans : Channel) (now : :real)) => :void
    (let loop ()
      (when (< (take scans) now) (loop))))

  (def (envelope (sender : CapabilityContext) (a : :string) (b : :string)
                 (expiry : :integer) (message : :t)
                 (protocol : :string := "/application/allowed")) => Envelope
    (let (e (Envelope source: (Handle a "sender") dest: (Handle b "target")
                       message: message protocol: protocol expire: expiry))
      (prepare-envelope-auth! sender a e)
      e))

  (def inbound-test
    (test-suite "Host inbound integration"
      (test-case "idle retirement aborts header and rejected-drain waits without activity refresh"
        (for-each
         (lambda (mode)
           (let* ((start (exact (##current-time-point))) (clock (box start))
                  (scans (make-channel)))
             (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                            (f/test-scan (lambda (self now) (channel-put scans now))))
               (with-fixture
                (lambda ((host : Host) new-stream (sender : CapabilityContext) (receiver : CapabilityContext) a b expiry)
                  (let* ((stream
                          (new-stream
                           (case mode
                             ((drain) (partial-frame 1021))
                             ((rejected)
                              (compressed-envelope (envelope sender a b expiry 'invalid-signature)
                                                   (receiver.get-principal b)))
                             (else #u8()))))
                         (raw (interface-instance-object stream))
                         (connection (Stream-connection stream)))
                    (NetworkMonitor-on-open-connection (monitor host) connection)
                    (NetworkMonitor-on-open-stream (monitor host) stream)
                    (take (FakeStream-entered raw))
                    (set-clock! host clock (+ start 299))
                    (await-scan scans (+ start 299))
                    (check (FakeStream-closed? raw) => #f)
                    (set-clock! host clock (+ start 300))
                    (await (lambda () (null? (readers host))))
                    (check (FakeStream-wake raw) => 'stream-close)
                    (check (FakeStream-closes raw) => 1)
                    (check (FakeConnection-closed? (interface-instance-object connection)) => #t)
                    (check (thread-receive 0 'nothing) => 'nothing)))))))
         '(header drain rejected)))

      (test-case "valid dispatch pins its resources and activity does not save an idle sibling"
        (let* ((start (exact (##current-time-point))) (clock (box start))
               (scans (make-channel)) (entered (make-channel)) (gate (make-channel)))
          (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                         (f/test-scan (lambda (self now) (channel-put scans now)))
                         (f/test-dispatch (lambda (self value) (channel-put entered #t) (take gate))))
            (with-fixture
             (lambda ((host : Host) new-stream (sender : CapabilityContext) (receiver : CapabilityContext) a b expiry)
               (let* ((expire (+ expiry 3600))
                      (_ (receiver.add-input-anchor! (sender.grant! DELEGATE a b "/application/allowed" expire)))
                      (idle (new-stream))
                      (connection (Stream-connection idle))
                      (valid (new-stream (compressed-envelope (envelope sender a b expire 'valid)
                                                             (sender.get-principal a))))
                      (idle-raw (interface-instance-object idle))
                      (valid-raw (interface-instance-object valid)))
                 (set! (FakeStream-connection valid-raw) connection)
                 (ActorHost-register! (host.actor-host) "target")
                 (NetworkMonitor-on-open-connection (monitor host) connection)
                 (NetworkMonitor-on-open-stream (monitor host) idle)
                 (take (FakeStream-entered idle-raw))
                 (NetworkMonitor-on-open-stream (monitor host) valid)
                 (take entered)
                 ;; Validated dispatch pins only its own stream and the shared
                 ;; connection. Its waiting sibling remains independently idle.
                 (set-clock! host clock (+ start 301))
                 (await-scan scans (+ start 301))
                 (await (lambda () (FakeStream-closed? idle-raw)))
                 (check (FakeStream-closed? valid-raw) => #f)
                 (check (FakeConnection-closed? (interface-instance-object connection)) => #f)
                 (channel-put gate #t)
                 (check (Envelope-message (thread-receive 5 'delivery-timeout)) => 'valid)
                 (take (FakeStream-entered valid-raw))
                 (set-clock! host clock (+ start 600))
                 (await-scan scans (+ start 600))
                 (check (FakeStream-closed? valid-raw) => #f)
                 (check (FakeConnection-closed? (interface-instance-object connection)) => #f)
                 (set-clock! host clock (+ start 601))
                 (await (lambda () (null? (readers host))))
                 (check (FakeStream-wake valid-raw) => 'stream-close)
                 (check (FakeConnection-closed? (interface-instance-object connection)) => #t)))))))

      (test-case "idle cleanup attempts every resource and shares the first failure at Host close"
        (let* ((start (exact (##current-time-point))) (clock (box start))
               (idle-closes 0) (context-closes 0) (failure (Error "idle cleanup failed")))
          (parameterize ((f/test-recovery-clock (lambda () (unbox clock)))
                         (fixture-close-result ['failed failure])
                         (f/test-context-close (lambda () (set! context-closes (1+ context-closes))))
                         (f/test-idle-close
                          (lambda (stream)
                            (Stream-close stream)
                            (set! idle-closes (1+ idle-closes))
                            (when (= idle-closes 1) (raise failure)))))
            (with-fixture
             (lambda ((host : Host) new-stream sender receiver a b expiry)
               (let ((streams [(new-stream) (new-stream)]))
                 (for-each
                  (lambda (stream)
                    (NetworkMonitor-on-open-stream (monitor host) stream)
                    (take (FakeStream-entered (interface-instance-object stream))))
                  streams)
                 (set-clock! host clock (+ start 300))
                 (await (lambda () (null? (readers host))))
                 (check idle-closes => 2)
                 (check context-closes => 0)
                 (check (slot-ref (interface-instance-object host) 'worker-failure) => failure)
                 (check (slot-ref (interface-instance-object host) 'scheduler-failed?) => #f)
                 (let (closers
                       (map (lambda (_)
                              (start-worker
                               (lambda ()
                                 (with-catch (lambda (e) ['failed e])
                                   (lambda () (Host-close host) 'closed)))))
                            '(first second)))
                   (for-each (lambda (worker) (check (join worker) => ['failed failure])) closers))
                 (check context-closes => 1)
                 (check (slot-ref (interface-instance-object host) 'close-failed?) => #t)
                 (for-each
                  (lambda (stream)
                    (let (raw (interface-instance-object stream))
                      (check (FakeStream-closes raw) => 1)
                      (check (FakeStream-reader-closes raw) => 1)))
                  streams)
                 (close-owned! host)
                 (check idle-closes => 2)))))))

      (test-case "timed-out observation retains the cached closer and its borrowed resources"
        (let ((entered (make-channel)) (gate (make-channel)) (worker #f)
              (closes 0) (completed? #f) (disposed? #f))
          (let (result
                (with-catch (lambda (e) ['failed e])
                  (lambda ()
                    (with-components
                     (lambda (sender (receiver : CapabilityContext) book a b expiry)
                       (own-resource! 'disposal-marker
                         (lambda (_)
                           (check completed? => #t)
                           (check (thread-dead? worker) => #t)
                           (set! disposed? #t)))
                       (let (value
                             (own-transport! (box 'test-transport)
                               (lambda (_)
                                 (set! closes (1+ closes))
                                 (channel-put entered #t)
                                 (take gate)
                                 (check disposed? => #f)
                                 (check (receiver.get-principal b) ? PrivKey?)
                                 (set! completed? #t))))
                         (using (owner (current-fixture-owner) :- fixture-owner)
                           (set! worker (transport-worker (hash-ref owner.transports value))))
                         (take entered)
                         ;; No check assertion runs inside this catch. A successful
                         ;; join is a distinct outcome, never an expected-exception pass.
                         (let (observation
                               (with-catch (lambda (e) ['failed e])
                                 (lambda () ['joined (join worker 0)])))
                           (check (car observation) => 'failed))
                         (raise 'observation-failure))))
                    'unexpected-success)))
            (check result => '(failed observation-failure))
            (check closes => 1)
            (check completed? => #t)
            (check disposed? => #t)
            (check (thread-dead? worker) => #t))))

      (test-case "real authenticated Network to production Host: ordered delivery and rejection recovery"
        (with-components
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) book a b expiry)
           (for-each
            (lambda (protocol)
              (receiver.add-input-anchor! (sender.grant! DELEGATE a b protocol expiry)))
            ["/network" "/ensemble/actor" "/application/allowed" "/unsupported"])
           (sender.add-input-anchor! (receiver.grant! DELEGATE b a "/network" expiry))
           (using (host (own-transport!
                         (new-host b receiver book config: (config) resolver-config: #f
                                   listen: [(InetAddress localhost4 0)]) Host-close) : Host)
             (unwind-protect!
               (using (network (own-transport!
                                (new-network a sender (NetworkMonitor (SenderMonitor))) Network-close) : Network)
                 (unwind-protect!
                   (let* ((host-network (slot-ref (interface-instance-object host) 'network))
                          (address (car (Network-listening host-network)))
                          (parent (current-thread))
                          (actor (start-worker
                                  (lambda ()
                                    (ActorHost-register! (host.actor-host) "target")
                                    (thread-send parent 'ready)
                                    (let loop ()
                                      (let (item (thread-receive 10 'actor-timeout))
                                        (cond
                                         ((eq? item 'stop) (void))
                                         ((Envelope? item) (thread-send parent item) (loop))
                                         (else (error "actor receive timed out")))))))))
                     (on-fixture-stop! (lambda () (thread-send actor 'stop)))
                     (unwind-protect!
                       (begin
                         (check (thread-receive 5 'ready-timeout) => 'ready)
                         (using (connection (network.connect! b [address] ttl: 120) : Connection)
                           ;; Authority covers this protocol; refusal must come
                           ;; from the Host monitor, not earlier authorization.
                           (check-exception (connection.open-stream! "/unsupported" ttl: 60) AdmissionRefused?)
                           (let (output (open-actor-output
                                         (connection.open-stream! "/ensemble/actor/v0" ttl: 60) 1020 5))
                             (unwind-protect!
                               (begin
                                 (def (send e key)
                                   (let-values (((status value) (actor-output-send! output e key)))
                                     (check status => 'sent)))
                                 ;; Transport permission cannot authorize this application path.
                                 (send (envelope sender a b expiry 'denied "/application/denied") (sender.get-principal a))
                                 (let (e (envelope sender a b expiry 'missing))
                                   ;; Nonempty wire credentials, but no invocation
                                   ;; matching this envelope's application protocol.
                                   (set! (Auth-auth (Envelope-auth e))
                                     [(sender.grant! INVOKE a b "/application/denied" expiry)])
                                   (send e (sender.get-principal a)))
                                 (send (envelope sender a b expiry 'bad-signature) (receiver.get-principal b))
                                 (let (e (envelope sender a b expiry 'wrong-source))
                                   (set! (Envelope-source e) (Handle b "sender"))
                                   (send e (sender.get-principal a)))
                                 (let (e (envelope sender a b expiry 'wrong-dest))
                                   (set! (Envelope-dest e) (Handle a "target"))
                                   (send e (sender.get-principal a)))
                                 (for-each (lambda (n) (send (envelope sender a b expiry n) (sender.get-principal a))) [1 2 3])
                                 (for-each
                                  (lambda (n)
                                    (let (received (thread-receive 5 'delivery-timeout))
                                      (check (Envelope? received) => #t)
                                      (check (Envelope-message received) => n))) [1 2 3])
                                 (check (length (ActorHost-actors (host.actor-host))) => 1)
                                 (close-owned! host)
                                 (check (thread-dead? actor) => #f))
                               ;; Abort-before-finalize can report Closed from
                               ;; the real Network writer; other failures propagate.
                               (with-catch
                                (lambda (e) (unless (io-closed-error? e) (raise e)))
                                (lambda () (actor-output-close! output)))))))
                       (thread-send actor 'stop)
                       (join actor)))
                   (close-owned! network)))
               (close-owned! host))))))

      (test-case "final admission is bounded; reused stream IDs and close notifications retain exact ownership"
        (let ((entered (make-channel)) (gate (make-channel)) (start (make-channel)))
          (parameterize ((f/test-open (lambda (s limit ctx did)
                                       (channel-put entered (current-thread)) (take gate) s))
                         (f/test-receive (lambda (_) (values 'eof #f)))
                         (f/test-close Stream-close))
            (with-fixture
             (lambda (host new-stream sender receiver a b expiry)
               (using (m (monitor host) : NetworkMonitor)
                 (let* ((limit (HostConfig-inbound-streams (config)))
                        (streams (map (lambda (_) (new-stream)) (iota (+ limit 2))))
                        (workers []))
                   (unwind-protect!
                     (begin
                       (let (openers
                             (map (lambda (s)
                                    (start-worker
                                     (lambda ()
                                       (take start)
                                       (with-catch
                                        (lambda (e) (check (IOError? e) => #t) 'refused)
                                        (lambda () (m.on-open-stream s) 'accepted)))))
                                  streams))
                         (for-each (lambda (_) (channel-put start #t)) streams)
                         (check (length (filter (lambda (x) (eq? x 'accepted)) (map join openers))) => limit))
                       (for-each (lambda (_) (set! workers (cons (take entered) workers))) (iota limit))
                       (check (length (readers host)) => limit)
                       (for-each (lambda (s) (m.on-close-stream s)) streams)
                       (check (length (readers host)) => limit)
                       (check-exception (m.on-open-stream (new-stream)) IOError?)
                       (check (ActorHost-actors (Host-actor-host host)) => [])
                       ;; Release one exact record. Others with id 1 remain charged.
                       (channel-put gate #t)
                       (await (lambda () (= (length (readers host)) (- limit 1))))
                       (for-each (lambda (s) (m.on-close-stream s)) streams)
                       (check (length (readers host)) => (- limit 1)))
                     (for-each (lambda (_) (channel-put gate #t)) streams)
                     (for-each join workers)))))))))

      (test-case "unsupported protocol policy and outbound/closed final admission create no input"
        (parameterize ((f/test-open (lambda args (error "must not construct input"))))
          (with-fixture
           (lambda (host new-stream sender receiver a b expiry)
             (using (m (monitor host) : NetworkMonitor)
               (let* ((s (new-stream)) (raw (interface-instance-object s)))
                 (set! (FakeStream-direction raw) DIRECTION-OUT)
                 (check-exception (m.on-open-stream s) IOError?)
                 (set! (FakeStream-direction raw) DIRECTION-IN)
                 ;; Network invokes on-open only after allow-stream? accepts.
                 (check (m.allow-stream? a "/unsupported" DIRECTION-IN) => #f)
                 (check (readers host) => [])
                 (close-owned! host)
                 (set! (FakeStream-protocol raw) "/ensemble/actor/v0")
                 (check (m.allow-stream? a "/ensemble/actor/v0" DIRECTION-IN) => #f)
                 (check-exception (m.on-open-stream s) Closed?)
                 (check (readers host) => [])))))))

      (test-case "terminal real context verification failure retires input and exact reader record"
        (let ((entered (make-channel)) (gate (make-channel)))
          (parameterize ((fixture-context
                          (lambda (base)
                            (CapabilityContext
                             (GatedContext base (lambda ()
                                                  (channel-put entered (current-thread))
                                                  (take gate)
                                                  (raise 'context-failure)))))))
            (with-fixture
             (lambda (host new-stream sender receiver a b expiry)
               (let* ((s (new-stream (compressed-envelope
                                      (envelope sender a b expiry 'failed)
                                      (CapabilityContext-get-principal sender a))))
                      (raw (interface-instance-object s)))
                 (NetworkMonitor-on-open-stream (monitor host) s)
                 (let (worker (take entered))
                   (unwind-protect!
                     (check (length (readers host)) => 1)
                      (channel-put gate #t)
                      (join worker)))
                  (await (lambda () (null? (readers host))))
                 (check (FakeStream-closes raw) => 1)
                 (check (FakeStream-reader-closes raw) => 1)))))))

      (test-case "real ActorInput header wait and oversized drain abort before dependency close"
        (for-each
         (lambda (bytes)
           (with-fixture
            (lambda (host new-stream sender receiver a b expiry)
              (let* ((s (new-stream bytes)) (raw (interface-instance-object s)))
                (NetworkMonitor-on-open-stream (monitor host) s)
                (take (FakeStream-entered raw))
                 (let (worker (remember-worker! (slot-ref (car (readers host)) 'thread)))
                  (close-owned! host)
                  (check (thread-dead? worker) => #t)
                  (check (FakeStream-wake raw) => 'stream-close)
                  (check (readers host) => [])
                  (check (FakeStream-closes raw) => 1)
                  (check (FakeStream-reader-closes raw) => 1))))))
         [#u8() (partial-frame 2048)]))

      (test-case "constructor failure retires its transferred stream and record"
        (let ((entered (make-channel)) (gate (make-channel)))
          (parameterize ((f/test-open
                          (lambda (s limit ctx did)
                            (channel-put entered (current-thread))
                            (take gate)
                            ;; Actual constructor acquires the peer key, then the
                            ;; invalid configured limit fails after inflater ownership.
                            (open-actor-input s -1 ctx did))))
            (with-fixture
             (lambda (host new-stream sender receiver a b expiry)
               (let* ((s (new-stream)) (raw (interface-instance-object s)))
                 (NetworkMonitor-on-open-stream (monitor host) s)
                 (let (worker (take entered))
                    (channel-put gate #t)
                    (join worker)
                    (await (lambda () (null? (readers host))))
                   (check (FakeStream-closes raw) => 1)
                   (check (FakeStream-reader-closes raw) => 1))))))))

      (test-case "gated context work owns capacity through shared close; reader close is forbidden"
        (let ((entered (make-channel)) (gate (make-channel)) (network-stopped (make-channel))
              (context-closed? #f) (host #f))
          (parameterize ((fixture-context
                          (lambda ((base : CapabilityContext))
                            (CapabilityContext
                             (GatedContext base
                              (lambda ()
                                (check (actor-thread? (current-thread)) => #t)
                                (check (thread-local-get host-thread-key) => 'reader)
                                (check (do-with-lock __thread-locals-mutex
                                         (hash-key? __thread-locals (current-thread))) => #f)
                                (check-exception (Host-close host) ContractViolation?)
                                (check (slot-ref (interface-instance-object host) 'closed?) => #f)
                                (check (join (start-worker (lambda () (thread-local-get host-thread-key)))) => #f)
                                (channel-put entered (current-thread))
                                (take gate)
                                (check context-closed? => #f)
                                (check (base.get-principal (ActorHost-name (Host-actor-host host))) ? PrivKey?))))))
                         (f/test-context-close (lambda () (set! context-closed? #t))))
            (with-fixture
             (lambda (h new-stream sender receiver a b expiry)
               (set! host h)
               (CapabilityContext-add-root! receiver a)
               (let ((s (new-stream (compressed-envelope
                                     (envelope sender a b expiry 'gated)
                                     (CapabilityContext-get-principal sender a))))
                     (closers []) (worker #f)
                     (upstream-close (f/test-network-close)))
                 (parameterize ((f/test-network-close
                                 (lambda (net) (upstream-close net) (channel-put network-stopped #t))))
                   (unwind-protect!
                     (begin
                       (NetworkMonitor-on-open-stream (monitor host) s)
                        (set! worker (take entered))
                        (set! closers (map (lambda (_) (start-worker (lambda () (Host-close host)))) [1 2]))
                       (take network-stopped)
                       (check (length (readers host)) => 1)
                       (check context-closed? => #f)
                       (for-each (lambda (t) (check (thread-dead? t) => #f)) closers))
                     (channel-put gate #t)
                     (for-each join closers)
                     (when worker (join worker)))
                   (check context-closed? => #t)
                   (check (readers host) => []))))))))

      (test-case "cleanup remains charged; concurrent closers share the original cleanup exception"
        (let ((entered (make-channel)) (gate (make-channel)) (stopped (make-channel))
              (failure (Error "reader cleanup failed")))
          (parameterize ((fixture-close-result ['failed failure])
                         (f/test-receive (lambda (_) (values 'eof #f)))
                         (f/test-close
                          (lambda (input)
                            (actor-input-close! input)
                            (channel-put entered #t)
                            (take gate)
                            (raise failure))))
            (with-fixture
             (lambda (host new-stream sender receiver a b expiry)
               (let ((s (new-stream)) (closers []) (upstream-close (f/test-network-close)))
                 (parameterize ((f/test-network-close
                                 (lambda (net) (upstream-close net) (channel-put stopped #t))))
                   (unwind-protect!
                     (begin
                       (NetworkMonitor-on-open-stream (monitor host) s)
                       (take entered)
                       (NetworkMonitor-on-close-stream (monitor host) s)
                       (check (length (readers host)) => 1)
                       (set! closers
                         (map (lambda (_)
                                (start-worker
                                 (lambda ()
                                   (with-catch (lambda (e) ['failed e])
                                     (lambda () (Host-close host) 'closed))))) [1 2]))
                       (take stopped)
                       (check (length (readers host)) => 1))
                     (channel-put gate #t)
                     (for-each (lambda (t) (check (join t) => ['failed failure])) closers))
                 (check-exception (Host-close host) (lambda (e) (eq? e failure)))
                 (check (readers host) => []))))))))

      (test-case "later listener failure joins admitted reader but retains caller dependencies"
        (with-components
         (lambda (sender (receiver : CapabilityContext) (book : AddressBook) a b expiry)
           (let ((entered (make-channel)) (s (fake-stream a)) (worker #f) (calls 0) (partial #f))
             (parameterize
                 ((f/test-listen
                   (lambda (network addr)
                     (set! calls (1+ calls))
                     (if (= calls 1)
                       (let* ((bound (Network-listen! network addr))
                              (m (slot-ref (interface-instance-object network) 'monitor))
                              (self (slot-ref (interface-instance-object m) 'host)))
                          (set! partial self)
                          (NetworkMonitor-on-open-stream m s)
                          (set! worker (remember-worker! (take entered)))
                         bound)
                       (raise 'listen-failure))))
                  (f/test-receive (lambda (input)
                                    (channel-put entered (current-thread))
                                    (take (slot-ref (interface-instance-object s) 'release))
                                    (check (receiver.get-principal b) ? PrivKey?)
                                    (values 'eof #f)))
                  (f/test-network-close (lambda (net) (Stream-close s) (Network-close net))))
               (check-exception
                (f/new-host/with-address-book b receiver book config: (config)
                            listen: [(InetAddress localhost4 0) (InetAddress localhost4 0)])
                (lambda (e) (eq? e 'listen-failure)))
               (check (thread-dead? worker) => #t)
               (check (hash-length (slot-ref partial 'readers)) => 0)
               (check (receiver.get-principal b) ? PrivKey?)
               (check (book.host-addresses b) => []))))))

      (test-case "registry-lock expiry and missing/dead destinations drop without registering the reader"
        (with-fixture
         (lambda (host new-stream sender receiver a b expiry)
           (let* ((self (interface-instance-object host))
                  (ah (Host-actor-host host))
                  (ready (make-channel)) (release (make-channel))
                  (actor (start-worker (lambda () (ActorHost-register! ah "target")
                                                  (channel-put ready #t) (take release)
                                                  (thread-receive .05 'empty))))
                  (e (envelope sender a b expiry 'expired))
                  (worker #f) (clock (box (- expiry 1))))
             (take ready)
             (unwind-protect!
               (parameterize ((f/test-clock (lambda () (unbox clock))))
                 (parameterize ((f/test-dispatch-lock
                                 (lambda (host envelope)
                                   (check (eq? host self) => #t)
                                   (check (envelope-expired? envelope (unbox clock)) => #f)
                                   (channel-put ready 'dispatch-live))))
                   (do-with-lock (slot-ref self 'mutex)
                     (set! worker (start-worker (lambda () (f/host-dispatch-input! self e))))
                     (check (take ready) => 'dispatch-live)
                     ;; The exact dispatch lock boundary has been reached while
                     ;; live; registry access stays blocked until after expiry.
                     (set-box! clock expiry)))
                 (join worker)
                 (set-box! clock (- expiry 1))
                 (set! (Envelope-dest e) (Handle b "missing"))
                 (f/host-dispatch-input! self e)
                 (channel-put release #t)
                 (check (join actor) => 'empty)
                 (set! (Envelope-dest e) (Handle b "target"))
                 (f/host-dispatch-input! self e)
                 (check (ActorHost-actors ah) => []))
               (channel-put release #t)
               (join actor))))))))))
