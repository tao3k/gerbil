;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Tests for the local ensemble Host
(import :std/build-config)
(cond-expand
 (config-have-sqlite
(import (for-syntax (only-in :gerbil/expander core-resolve-path))
        :std/test
        (only-in :gerbil/runtime/thread
                 actor-thread? actor-thread-locals __thread-locals __thread-locals-mutex)
        :std/error
        :std/encoding/multibase
        :std/interface
        :std/io/interface
        :std/io/tempfile
        :std/net/address
        :std/time/time
        :std/actor
        :std/crypto/pkey
        :std/ensemble/keystore/interface
        :std/ensemble/keystore/memory
        :std/ensemble/ucan/interface
        :std/ensemble/ucan/context
        (only-in :std/ensemble/ucan/did private-key->did)
        :std/ensemble/host/addrbook
        :std/ensemble/network/config
        :std/ensemble/network/interface
        :std/ensemble/network/thread
        (only-in ./base spawn-host-thread)
        ./thread
        (only-in ./api Host Host? Host-close Host-actor-host current-host call-with-host)
        (rename-in (only-in ./host new-host/with-address-book)
                   (new-host/with-address-book new-host))
        ./config
        ./proto)
(export host-test)

;; Load the actual implementation with test-only scheduling and clock boundaries.
;; No private bindings or test hooks are added to the public Host API.
(defsyntax (host-test-module stx)
  (syntax-case stx ()
    ((_ name path base-path sender-path)
     (let ((joins 0) (closes 0) (routes 0) (clocks 0) (randoms 0)
           (cleanups 0) (waits 0) (shadow-joins 0) (error-checks 0) (book-opens 0))
       (def (instrument form)
         (cond
          ((and (pair? form) (eq? (car form) 'new-client-address-book) (pair? (cdr form)))
           (set! book-opens (1+ book-opens))
           `(let (book ,form) ((current-book-opened) book) book))
          ;; Legacy local-routing fixtures intentionally have no owned resolver.
          ((equal? form '(host-default-resolver-config address-book)) #f)
          ((equal? form '(thread-join! entry.thread (host-shadow-timeout) timed-out))
           (set! joins (1+ joins))
           '((current-join) entry.thread (host-shadow-timeout) timed-out))
          ((equal? form '(for-each
                         (lambda (shadow) (cleanup (lambda () (thread-join! shadow))))
                         shadows))
           (set! closes (1+ closes))
           `(begin ((current-close) shadows)
                   ,(cons (car form) (instrument (cdr form)))
                   ((current-cleanup) 'shadows)))
          ((equal? form '(thread-join! shadow))
           (set! shadow-joins (1+ shadow-joins))
           '(begin (thread-join! shadow) ((current-shadow-join) shadow)))
          ;; Fail after actual cleanup so injected errors cannot strand a Network.
          ((member form '((self.network.close) (self.address-book.close) (self.context.close)))
           (set! cleanups (1+ cleanups))
           `(begin ,form
                   ((current-cleanup)
                    ',(case (car form)
                        ((self.network.close) 'network)
                        ((self.address-book.close) 'address-book)
                        (else 'context)))))
          ((equal? form '(mutex-unlock! self.mutex self.close-cv))
           (set! waits (1+ waits))
           `(begin ((current-wait) self.close-cv) ,form))
          ((or (equal? form '(host-live-entry-by-name self dest.actor #t))
               (equal? form '(host-error-target self envelope.source)))
           (set! routes (1+ routes))
           `(begin ((current-route) ',(car form)) ,form))
          ((equal? form '(unless (envelope-expired? envelope)
                          (unless (thread-dead? target.thread)
                            (thread-send target.thread envelope))))
           (set! error-checks (1+ error-checks))
           `(begin ((current-error-boundary) envelope)
                   ,(cons (car form) (instrument (cdr form)))))
          ((equal? form '(envelope-expired? envelope))
           (set! clocks (1+ clocks))
           '(envelope-expired? envelope ((current-clock))))
          ((equal? form '(random-real))
           (set! randoms (1+ randoms))
           '((current-random)))
          ((and (pair? form) (eq? (car form) 'export)) '(begin))
          ((and (pair? form) (eq? (car form) 'import))
           (cons 'import
                 (map instrument
                      (filter (lambda (x) (not (memq x '(./base ./sender))))
                              (cdr form)))))
          ((and (pair? form) (eq? (car form) 'implement))
           ;; Support both single-interface and grouped implementations. Only
           ;; generated unchecked procedure bindings change in the fixture.
           (let checked ((node form))
             (cond
              ((pair? node) (cons (checked (car node)) (checked (cdr node))))
              ((symbol? node)
               (let (name (symbol->string node))
                 (if (and (>= (string-length name) 2)
                          (string=? (substring name 0 2) "__"))
                   (string->symbol (substring name 2 (string-length name)))
                   node)))
              (else node))))
          ((eq? form '../network/interface) ':std/ensemble/network/interface)
          ((eq? form '../network/error) ':std/ensemble/network/error)
          ((eq? form '../ucan/interface) ':std/ensemble/ucan/interface)
          ((eq? form './addrbook/interface) ':std/ensemble/host/addrbook/interface)
          ((eq? form './auth) ':std/ensemble/host/auth)
          ((eq? form './output) ':std/ensemble/host/output)
          ((eq? form '../ucan/did) ':std/ensemble/ucan/did)
          ((eq? form './interface) ':std/ensemble/host/interface)
          ((eq? form './input) ':std/ensemble/host/input)
           ((eq? form './proto) ':std/ensemble/host/proto)
           ((eq? form './config) ':std/ensemble/host/config)
           ((eq? form './base) ':std/ensemble/host/base)
           ((eq? form './thread) ':std/ensemble/host/thread)
           ((eq? form './sender) ':std/ensemble/host/sender)
           ((eq? form './resolver/interface) ':std/ensemble/host/resolver/interface)
           ((eq? form './resolver/util) ':std/ensemble/host/resolver/util)
           ((eq? form './resolver/resolver) ':std/ensemble/host/resolver/resolver)
           ((eq? form './publisher/interface) ':std/ensemble/host/publisher/interface)
           ((eq? form './publisher/publisher) ':std/ensemble/host/publisher/publisher)
          ((pair? form) (cons (instrument (car form)) (instrument (cdr form))))
          (else form)))
       (def (read-forms path)
         (call-with-input-file (core-resolve-path path (stx-source stx))
           (lambda (port)
             (let loop ((result []))
               (let (form (read port))
                 (if (eof-object? form) (reverse result)
                     (loop (cons (instrument form) result))))))))
       (let (forms (append (read-forms #'base-path)
                          (read-forms #'sender-path)
                          (read-forms #'path)))
         (unless (equal? [joins closes routes clocks randoms cleanups waits shadow-joins error-checks book-opens]
                          [1 1 2 8 2 3 1 1 1 1])
           (error "Host test source boundaries changed"
                  joins closes routes clocks randoms cleanups waits shadow-joins error-checks book-opens))
         (datum->syntax #'name
           `(module ,(stx-e #'name)
              (export #t)
              (import :std/time/time)
              (def current-book-opened (make-parameter (lambda (book) (void))))
               (def current-join (make-parameter thread-join!))
               (def current-shadow-join (make-parameter (lambda (shadow) (void))))
               (def current-close (make-parameter (lambda (shadows) (void))))
               (def current-cleanup (make-parameter (lambda (stage) (void))))
               (def current-wait (make-parameter (lambda (cv) (void))))
              (def current-route (make-parameter (lambda (stage) (void))))
              (def current-error-boundary (make-parameter (lambda (envelope) (void))))
              (def current-clock (make-parameter current-time-seconds))
              (def current-random (make-parameter random-real))
              ,@forms)))))))

;; Private concrete types and methods; production dispatch remains untouched.
(host-test-module instrumented "host.ss" "base.ss" "sender.ss")
(import (prefix-in instrumented fault/) (only-in instrumented local-host))

(def (test-did (seed : :fixnum))
  => :string
  (let (key (bytes->ed25519-private-key (make-u8vector 32 seed)))
    (unwind-protect (private-key->did key)
      (foreign-release! (PrivKey-key key)))))

(def test-host-did (test-did 1))
(def test-remote-did (test-did 2))

;; The context owns its cached keys; the fixture owns the borrowed keystore.
;; Nest finalizers so a failed constructor or cleanup cannot strand a resource.
(def (call-with-test-components (proc : :procedure)) => :void
  (using (store (make-memory-keystore #u8(1 2 3)) :- Keystore)
    (unwind-protect
      (begin
        (let (key (bytes->ed25519-private-key (make-u8vector 32 1)))
          (unwind-protect (store.put-private-key! key)
            (foreign-release! (PrivKey-key key))))
        (using (context (open-capability-context ":memory:" store) :- CapabilityContext)
          (unwind-protect
            (using (book (new-address-book ":memory:") :- AddressBook)
              (unwind-protect (proc context book store)
                (book.close)))
            (context.close))))
      (store.close)))
  (void))

(def (test-host-config) => HostConfig
  (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                         max-connections: 8 max-streams: 32))

(defrule (observed body ...)
  (with-catch (lambda (e) ['error e]) (lambda () body ...)))

(def (close-host! (host : Host))
  => :void
  (host.close))

(def current-test-workers (make-parameter #f))

(def (test-spawn (thunk : :procedure))
  => :thread
  (let (worker (spawn-thread thunk))
    (set-box! (current-test-workers) (cons worker (unbox (current-test-workers))))
    worker))

(def (test-shadows (host : Host))
  => :list
  (let (self (interface-instance-object host))
    (do-with-lock (slot-ref self 'mutex)
      (let (result (slot-ref self 'closing-shadows))
        (hash-for-each
         (lambda (_ entry) (set! result (cons (slot-ref entry 'shadow) result)))
         (slot-ref self 'entries))
        result))))

(defrule (with-test-host (host (constructor did)) body ...)
  (with-configured-test-host (host (constructor did) (test-host-config)) body ...))

(defrule (with-configured-test-host (host (constructor did) config) body ...)
  (call-with-test-components
   (lambda (context book store)
     (using (host (constructor did context book config: config resolver-config: #f) : Host)
       (parameterize ((current-test-workers (box [])))
         (unwind-protect
           (begin body ...)
           (let (workers (append (test-shadows host) (unbox (current-test-workers))))
             (for-each (lambda (worker) (thread-send worker 'release)) workers)
             (let ((results (map (lambda (worker) (observed (thread-join! worker 5 'cleanup-timeout))) workers))
                   (closer (spawn-thread (lambda () (close-host! host)))))
               (check (thread-join! closer 5 'close-timeout) ? void?)
               (check (memq 'cleanup-timeout results) => #f)))))))))

(def host-test
  (test-suite "test :std/ensemble/host"
    (test-case "public constructor releases its book on early and late startup failure"
      (call-with-test-components
       (lambda (context book store)
         (def opened #f)
         (parameterize ((fault/current-book-opened (lambda (value) (set! opened value))))
           (check-exception
            (fault/new-host "did:key:invalid" context config: (test-host-config) resolver-config: #f)
            ContractViolation?)
           (check-exception (AddressBook-limits opened) Closed?)
           (check (CapabilityContext-principals context) => [test-host-did])
           (set! opened #f)
           (let (address (UnixAddress (make-temporary-file-name "gerbil-host-owned-book-")))
             (check-exception
              (fault/new-host test-host-did context config: (test-host-config)
                              resolver-config: #f listen: [address address])
              Timeout?))
           (check-exception (AddressBook-limits opened) Closed?)
           (check (CapabilityContext-principals context) => [test-host-did])
           (check (Keystore-list-keys store) => [test-host-did])))))
    (test-case "Host workers use independent actor locals and debug-wrapped completion"
      (def key (gensym 'host-worker-local))
      (def worker
        (spawn-host-thread 'host-local-test
          (lambda ()
            (thread-local-set! key 'private)
            (let (child (spawn-host-thread 'host-child-test
                         (lambda () (thread-local-get key))))
              [(thread-local-get key) (thread-join! child 3 'child-timeout)]))))
      (check (thread-join! worker 3 'worker-timeout) => ['private #f])
      (check (actor-thread? worker) => #t)
      (check (hash-get (actor-thread-locals worker) key) => 'private)
      (check (do-with-lock __thread-locals-mutex
               (hash-key? __thread-locals worker)) => #f)
      (def cleaned? #f)
      (def failed
        (spawn-host-thread 'host-failure-test
          (lambda ()
            (unwind-protect!
              (error "test Host worker failure")
              (set! cleaned? #t)))))
      (check (thread-join! failed 3 'worker-timeout) ? void?)
      (check cleaned? => #t))
    (test-case "construction, facade and ambient bindings"
      (with-test-host (host (new-host test-host-did))
        (def actor-host (host.actor-host))
        (check (eq? actor-host (host.actor-host)) => #t)
        (check (ActorHost? actor-host) => #t)
        (check (Host? actor-host) => #f)
        (check (Closer? actor-host) => #f)
        (check (ActorHost-name actor-host) => test-host-did)
        (check (current-host) => #f)
        (check (current-actor-host) => #f)
        (check (call-with-host
                host
                (lambda ()
                  [(eq? (current-host) host)
                   (eq? (current-actor-host) actor-host)]))
               => [#t #t])
        (check (current-host) => #f)
        (check (current-actor-host) => #f)
        (host.close)
        (host.close)
        (check (ActorHost-name actor-host) => test-host-did)
        (check-exception (ActorHost-actors actor-host) Closed?))
       (call-with-test-components
        (lambda (context book store)
          (check-exception
           (new-host "did:key:invalid" context book config: (test-host-config))
           ContractViolation?))))

    (test-case "constructor defaults to no listeners and binds supplied addresses"
      (call-with-test-components
       (lambda (context book store)
         (using (host (new-host test-host-did context book config: (test-host-config)
                               listen: [(InetAddress localhost4 0)]) : Host)
           (unwind-protect
             (let* ((self (interface-instance-object host))
                    (network (slot-ref self 'network))
                    (bound (Network-listening network)))
               (check (length bound) => 1)
               (check (InetAddress? (car bound)) => #t)
               (check (> (InetAddress-port (car bound)) 0) => #t))
             (host.close))))))

    (test-case "later listener failure closes partial Network without taking components"
      (call-with-test-components
       (lambda (context book store)
         (def addr
           (UnixAddress (make-temporary-file-name "gerbil-host-constructor-partial-")))
         (def cleaned [])
         (parameterize ((fault/current-cleanup
                         (lambda (stage) (set! cleaned (cons stage cleaned)))))
           (check-exception
            (fault/new-host/with-address-book test-host-did context book config: (test-host-config)
                            listen: [addr addr])
            Timeout?))
          (check cleaned => '(shadows network))
         (check (CapabilityContext-principals context) => [test-host-did])
         (check (AddressBook-host-addresses book test-host-did) => [])
         (check (Keystore-list-keys store) => [test-host-did]))))

    (test-case "successful construction owns components and preserves input limits"
      (call-with-test-components
       (lambda (context book store)
         (using ((limits (NetworkLimits pending-connections: 3 election-history: 5
                                        total-connections: 4 inbound-connections: 0
                                        outbound-connections: 100 total-streams: 16
                                        inbound-streams: 100 outbound-streams: 0) :- NetworkLimits)
                 (raw (HostConfig memory-budget: (expt 2 28) network-limits: limits
                                  message-ttl: 17 actor-output-timeout: 3/2
                                  recovery-attempts: 7 retry-delay-initial: 1/8
                                  retry-delay-maximum: 3/2 cooldown-initial: 7/2
                                  cooldown-maximum: 41) :- HostConfig)
                 (config (normalize-host-config raw max-connections: 8 max-streams: 32) :- HostConfig)
                 (host (new-host test-host-did context book config: config) : Host))
           (unwind-protect
             (let* ((self (interface-instance-object host))
                    (network (slot-ref self 'network))
                    (impl (interface-instance-object network))
                    (owner (slot-ref impl 'owner))
                    (effective (slot-ref owner 'limits))
                    (fields '(total-connections inbound-connections outbound-connections
                              total-streams inbound-streams outbound-streams)))
               (check (eq? (slot-ref self 'context) context) => #t)
               (check (eq? (slot-ref self 'address-book) book) => #t)
               (check (eq? (slot-ref self 'config) config) => #f)
               (for-each
                (lambda (field)
                  (check (slot-ref (slot-ref self 'config) field) => (slot-ref config field)))
                (append fields '(memory-budget maximum-message-size message-ttl
                                 actor-output-timeout recovery-attempts retry-delay-initial
                                 retry-delay-maximum cooldown-initial cooldown-maximum
                                 message-buffer-size connection-memory stream-memory estimated-memory)))
               ;; Constructor revalidation must retain the supplied policy, not
               ;; merely agree with a potentially lossy first normalization.
               (using (actual (slot-ref self 'config) :- HostConfig)
                 (check actual.message-ttl => 17)
                 (check actual.actor-output-timeout => 3/2)
                 (check actual.recovery-attempts => 7)
                 (check actual.retry-delay-initial => 1/8)
                 (check actual.retry-delay-maximum => 3/2)
                 (check actual.cooldown-initial => 7/2)
                 (check actual.cooldown-maximum => 41))
               (check (eq? (slot-ref (slot-ref self 'config) 'network-config)
                           config.network-config) => #t)
               (check (eq? (slot-ref (slot-ref self 'config) 'network-limits) limits) => #t)
               (check (Network-host network) => test-host-did)
               (check (Network-listening network) => [])
               (check (eq? (slot-ref impl 'context) context) => #t)
               (check (eq? (slot-ref impl 'monitor) (slot-ref self 'monitor)) => #t)
               (check (eq? (slot-ref impl 'config) config.network-config) => #t)
               (check (eq? effective limits) => #f)
               (for-each
                (lambda (field)
                  (check (slot-ref effective field)
                         => (min (slot-ref config field) (slot-ref limits field))))
                fields)
               (for-each
                (lambda (capacity expected)
                  (check (map (lambda (field) (slot-ref capacity field))
                              '(limit inbound-limit outbound-limit))
                         => expected)
                  (check (map (lambda (field) (slot-ref capacity field))
                              '(total inbound outbound))
                         => [0 0 0]))
                [(slot-ref owner 'connections) (slot-ref owner 'streams)]
                [[4 0 8] [16 24 0]])
               (check (NetworkLimits-pending-connections effective) => 3)
               (check (NetworkLimits-election-history effective) => 5)
               (check (eq? (NetworkLimits-connection-limits effective) limits.connection-limits) => #t)
               (check (map (lambda (field) (slot-ref limits field)) fields) => [4 0 100 16 100 0])
               (check (map (lambda (field) (slot-ref config field)) fields) => [8 6 8 32 24 32])
               (check (map (lambda (field) (slot-ref raw field)) fields) => [0 0 0 0 0 0])
               (check (eq? config.network-limits limits) => #t)
               (check raw.message-buffer-size => 0)
               (host.close)
               (check-exception (Network-peers network) Closed?)
               (check-exception (CapabilityContext-principals context) Closed?)
               (check-exception (AddressBook-host-addresses book test-host-did) Closed?)
               (check (Keystore-list-keys store) => [test-host-did]))
             (host.close))))))

    (test-case "constructor failures leave supplied components open"
      (call-with-test-components
       (lambda (context book store)
         (def missing-did
           (let (key (bytes->ed25519-private-key (make-u8vector 32 2)))
             (unwind-protect (private-key->did key)
               (foreign-release! (PrivKey-key key)))))
         (for-each
          (lambda (did)
            (check-exception (new-host did context book config: (test-host-config)) ContractViolation?)
            (check (CapabilityContext-principals context) => [test-host-did])
            (check (AddressBook-host-addresses book test-host-did) => [])
            (check (Keystore-list-keys store) => [test-host-did]))
          ["did:key:invalid" missing-did]))))

    (test-case "raw and invalid Host configuration is rejected without ownership transfer"
      (call-with-test-components
       (lambda (context book store)
         (for-each
          (lambda (config)
            (check-exception (new-host test-host-did context book config: config) ContractViolation?)
            (check (CapabilityContext-principals context) => [test-host-did])
            (check (AddressBook-host-addresses book test-host-did) => []))
          [(HostConfig) (HostConfig memory-budget: (expt 2 28))
           (HostConfig memory-budget: (expt 2 28) total-connections: -1 total-streams: 4)
           (HostConfig memory-budget: (expt 2 28) total-connections: 2 total-streams: 0)
           (HostConfig memory-budget: 0 total-connections: 2 total-streams: 4)
           (HostConfig memory-budget: -1 total-connections: 2 total-streams: 4)
           (HostConfig memory-budget: 1 total-connections: 2 total-streams: 4)
           (HostConfig memory-budget: (expt 2 28) total-connections: 2 total-streams: 4
                       maximum-message-size: -1)
           (HostConfig memory-budget: (expt 2 28) total-connections: 2 total-streams: 4
                       message-ttl: 0)
           (HostConfig memory-budget: (expt 2 28) total-connections: 2 total-streams: 4
                       actor-output-timeout: 0)
           (HostConfig memory-budget: (expt 2 28) total-connections: 2 total-streams: 4
                       recovery-attempts: 0)
           (HostConfig memory-budget: (expt 2 28) total-connections: 2 total-streams: 4
                       retry-delay-initial: 2 retry-delay-maximum: 1)
           (HostConfig memory-budget: (expt 2 28) total-connections: 2 total-streams: 4
                       cooldown-initial: 61 cooldown-maximum: 60)]))))

    (test-case "owned cleanup order and exactly once completion"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def order [])
        (parameterize ((fault/current-cleanup (lambda (stage) (set! order (cons stage order)))))
          (host.close)
          (host.close)
          (check (reverse order) => '(network shadows address-book context)))
        (let (self (interface-instance-object host))
          (check (slot-ref self 'close-done?) => #t)
          (check (slot-ref self 'close-failed?) => #f)
          (check (slot-ref self 'close-owner) => #f))))

    (test-case "cleanup errors including raised false close remaining components and are shared"
      (for-each
       (lambda (failure)
         (for-each
          (lambda (failed-stage)
            (call-with-test-components
             (lambda (context book store)
               (using (host (fault/new-host/with-address-book test-host-did context book config: (test-host-config)) : Host)
                 (def order [])
                 (unwind-protect
                   (parameterize
                       ((fault/current-cleanup
                         (lambda (stage)
                           (set! order (cons stage order))
                           (when (eq? stage failed-stage) (raise failure))
                           (when (eq? stage 'context) (raise 'later-cleanup-failed)))))
                     (check (observed (host.close)) => ['error failure])
                     (check (observed (host.close)) => ['error failure])
                     (check (reverse order) => '(network shadows address-book context))
                     (check-exception (CapabilityContext-principals context) Closed?)
                     (check-exception (AddressBook-host-addresses book test-host-did) Closed?)
                     (check (Keystore-list-keys store) => [test-host-did])
                     (let (self (interface-instance-object host))
                       (check (slot-ref self 'close-done?) => #t)
                       (check (slot-ref self 'close-failed?) => #t)
                       (check (slot-ref self 'close-error) => failure)
                       (check (slot-ref self 'close-owner) => #f)))
                   (observed (host.close)))))))
          '(network shadows address-book context)))
       ['cleanup-failed #f]))

    (test-case "failed shadow joins do not skip remaining owned shadows"
      (for-each
       (lambda (failure)
         (call-with-test-components
          (lambda (context book store)
            (using (host (fault/new-host/with-address-book test-host-did context book config: (test-host-config)) : Host)
              (def parent (current-thread))
              (def actors [])
              (def shadows [])
              (def closing [])
              (def joined [])
              (def order [])
              (unwind-protect
                (begin
                  (for-each
                   (lambda (name)
                     (def actor
                       (parameterize
                           ((fault/current-join
                             (lambda (thread timeout sentinel)
                               (thread-send parent [(current-thread) thread])
                               (thread-receive 5 'gate-timeout)
                               sentinel)))
                         (call-with-host host
                           (lambda ()
                             (spawn-thread
                              (lambda ()
                                (register-actor! name)
                                (thread-receive 5 'gate-timeout)))))))
                     (set! actors (cons actor actors))
                     (with ([shadow tracked] (thread-receive 3 'shadow-timeout))
                       (set! shadows (cons shadow shadows))
                       (check (eq? tracked actor) => #t)))
                   ["/join/first" "/join/second"])
                  (check (length (test-shadows host)) => 2)
                  (parameterize
                      ((fault/current-close
                        (lambda (owned)
                          (set! closing owned)
                          (for-each (lambda (shadow) (thread-send shadow 'release)) owned)))
                       (fault/current-shadow-join
                        (lambda (shadow)
                          ;; The hook runs only after the real join has returned.
                          (check (thread-dead? shadow) => #t)
                          (set! joined (cons shadow joined))
                          (when (null? (cdr joined)) (raise failure))))
                       (fault/current-cleanup
                        (lambda (stage) (set! order (cons stage order)))))
                    (check (observed (host.close)) => ['error failure])
                    (check (observed (host.close)) => ['error failure]))
                  (check (length closing) => 2)
                  (check (reverse joined) => closing)
                  (check (reverse order) => '(network shadows address-book context))
                  (for-each (lambda (shadow) (check (thread-dead? shadow) => #t)) shadows)
                  (for-each (lambda (actor) (check (thread-dead? actor) => #f)) actors)
                  (check-exception (CapabilityContext-principals context) Closed?)
                  (check-exception (AddressBook-host-addresses book test-host-did) Closed?))
                (begin
                  (for-each (lambda (worker) (thread-send worker 'release)) (append actors shadows))
                  (for-each
                   (lambda (worker)
                     (check (eq? (observed (thread-join! worker 5 'cleanup-timeout))
                                 'cleanup-timeout) => #f))
                   (append actors shadows))
                  (observed (host.close))))))))
       ['shadow-join-failed #f]))

    (test-case "concurrent close waiters observe the same raised false cleanup failure"
      (call-with-test-components
       (lambda (context book store)
         (using (host (fault/new-host/with-address-book test-host-did context book config: (test-host-config)) : Host)
           (def parent (current-thread))
           (def workers [])
           (def order [])
           (unwind-protect
             (parameterize
                 ((fault/current-cleanup
                   (lambda (stage)
                     (set! order (cons stage order))
                     (when (eq? stage 'network)
                       (thread-send parent 'cleanup-paused)
                       (thread-receive 5 'gate-timeout)
                       (raise #f))))
                  (fault/current-wait
                   (lambda (cv) (thread-send parent [(current-thread) cv]))))
               (def owner (spawn-thread (lambda () (observed (host.close)))))
               (set! workers [owner])
               (check (thread-receive 3 'close-timeout) => 'cleanup-paused)
               (def waiters
                 (map (lambda (_)
                        (let (waiter (spawn-thread (lambda () (observed (host.close)))))
                          (set! workers (cons waiter workers))
                          waiter))
                      [0 1]))
               (def waiting [])
               (for-each
                (lambda (_)
                  (with ([waiter cv] (thread-receive 3 'wait-timeout))
                    (check (and (memq waiter waiters) #t) => #t)
                    (check (memq waiter waiting) => #f)
                    (set! waiting (cons waiter waiting))
                    (check (eq? cv (slot-ref (interface-instance-object host) 'close-cv)) => #t)))
                waiters)
               (for-each (lambda (worker) (check (thread-join! worker 0 'pending) => 'pending)) workers)
               (thread-send owner 'release)
               (for-each
                (lambda (worker) (check (thread-join! worker 3 'close-timeout) => ['error #f]))
                workers)
               (check (observed (host.close)) => ['error #f])
               (check (reverse order) => '(network shadows address-book context))
               (check-exception (CapabilityContext-principals context) Closed?)
               (check-exception (AddressBook-host-addresses book test-host-did) Closed?)
               (let (self (interface-instance-object host))
                 (check (slot-ref self 'close-done?) => #t)
                 (check (slot-ref self 'close-failed?) => #t)
                 (check (slot-ref self 'close-error) => #f)
                 (check (slot-ref self 'close-owner) => #f)))
             (begin
               (for-each (lambda (worker) (thread-send worker 'release)) workers)
               (for-each
                (lambda (worker)
                  (check (eq? (observed (thread-join! worker 5 'cleanup-timeout))
                              'cleanup-timeout) => #f))
                workers)
               (observed (host.close))))))))

    (test-case "same-thread reentrant close is rejected without disrupting owner cleanup"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def order [])
        (def reentrant-error #f)
        (def closer
          (parameterize
              ((fault/current-cleanup
                (lambda (stage)
                  (set! order (cons stage order))
                  (when (eq? stage 'network)
                    (with (['error failure] (observed (host.close)))
                      (set! reentrant-error failure))
                    (let (self (interface-instance-object host))
                      (check (eq? (slot-ref self 'close-owner) (current-thread)) => #t)
                      (check (slot-ref self 'close-done?) => #f))))))
            (test-spawn (lambda () (host.close)))))
        (check (thread-join! closer 3 'close-timeout) ? void?)
        (check (ContextError? reentrant-error) => #t)
        (check (reverse order) => '(network shadows address-book context))
        (check (host.close) ? void?)))

    (test-case "network worker close guard precedes closed state mutation"
      (with-test-host (host (new-host test-host-did))
        (def self (interface-instance-object host))
        (def worker
          (spawn-network-thread 'host-close-guard
            (lambda () (observed (host.close)))))
        (with (['error failure] (network-thread-join! worker 3 'worker-timeout))
          (check (ContractViolation? failure) => #t))
        (check (slot-ref self 'closed?) => #f)
        (check (slot-ref self 'close-owner) => #f)
        (check (slot-ref self 'close-done?) => #f)
        (check (ActorHost-actors (host.actor-host)) => [])
        (check (Network-peers (slot-ref self 'network)) => [])
        (host.close)))

     (test-case "scheduler close guard precedes mutation and is not inherited"
       (with-test-host (host (fault/new-host/with-address-book test-host-did))
         (def workers-mutex (make-mutex 'scheduler-guard-workers))
         (let (worker
               (spawn-host-thread 'scheduler-close-guard
                 (lambda ()
                   (thread-local-set! host-thread-key 'scheduler)
                   (let (child (spawn-host-thread 'scheduler-child
                                 (lambda () (thread-local-get host-thread-key))))
                     (do-with-lock workers-mutex
                       (set-box! (current-test-workers) (cons child (unbox (current-test-workers)))))
                     [(with-catch identity (lambda () (host.close)))
                      (thread-join! child 3 'child-timeout)]))))
           (do-with-lock workers-mutex
             (set-box! (current-test-workers) (cons worker (unbox (current-test-workers)))))
           (let (result (thread-join! worker 3 'worker-timeout))
             (check (car result) ? ContractViolation?)
             (check (cadr result) => #f))
           (check (slot-ref (interface-instance-object host) 'closed?) => #f)
           (check (actor-thread? (slot-ref (interface-instance-object host) 'scheduler-worker)) => #t))
         (host.close)))

     (test-case "Host monitor admits outgoing application streams and only inbound actor streams"
      (with-test-host (host (new-host test-host-did))
        (using (monitor (slot-ref (interface-instance-object host) 'monitor) : NetworkMonitor)
          (for-each
           (lambda (direction)
             (check (monitor.allow-connection? test-host-did direction) => #t)
             (for-each
              (lambda (protocol)
                (check (monitor.allow-stream? test-host-did protocol direction)
                       => (or (fx= direction DIRECTION-OUT)
                              (string=? protocol proto:/ensemble/actor))))
              ["" proto:/ensemble/host "/test/unknown" "/ensemble/actor/v0"]))
           [DIRECTION-IN DIRECTION-OUT])
          (host.close)
          (for-each
           (lambda (direction)
             (check (monitor.allow-connection? test-host-did direction) => #f)
             (check (monitor.allow-stream? test-host-did proto:/ensemble/host direction) => #f)
             (check (monitor.allow-stream? test-host-did "/ensemble/actor/v0" direction) => #f))
           [DIRECTION-IN DIRECTION-OUT]))))

    (test-case "registration, local delivery and completion cleanup"
      (with-test-host (host (new-host test-host-did))
        (def actor-host (host.actor-host))
        (def parent (current-thread))
        (def worker
          (call-with-host
           host
           (lambda ()
             (test-spawn
              (lambda ()
                (def canonical (actor-local-name))
                (def peer (actor-local-peer))
                (def alias (register-actor! "/test/worker"))
                (def same (register-actor! "/test/worker"))
                (thread-send parent [canonical peer alias same])
                (using (envelope (thread-receive 3 'delivery-timeout) :- Envelope)
                  (thread-send parent envelope)))))))
        (with ([canonical peer alias same] (thread-receive 3 'ready-timeout))
          (check alias => (Handle test-host-did canonical))
          (check same => alias)
          (check (eq? (ActorHost-lookup actor-host canonical) peer) => #t)
          (check (eq? (ActorHost-lookup actor-host "/test/worker") peer) => #t)
          (check (ActorHost-actors actor-host) => [peer])
          (def envelope
            (Envelope source: (LocalActor (current-thread))
                      dest: (Handle "" "/test/worker")
                      message: 'hello
                      protocol: "/test/v0"))
          (def sender
            (call-with-host
             host
             (lambda ()
               (test-spawn (lambda () (ActorHost-send! actor-host envelope))))))
          (check (thread-join! sender 3 'send-timeout) ? void?)
          (check (eq? (thread-receive 3 'delivery-timeout) envelope) => #t)
          (check (thread-join! worker 3 'worker-timeout) ? void?)
          (check (ActorHost-lookup actor-host canonical) => #f)
          (check (ActorHost-lookup actor-host "/test/worker") => #f)
          (check (ActorHost-actors actor-host) => []))
        (host.close)))

    (test-case "canonical-only and batched registration are idempotent"
      (with-test-host (host (new-host test-host-did))
        (def parent (current-thread))
        (def actor-host (host.actor-host))
        (def worker
          (call-with-host host
            (lambda ()
              (test-spawn
               (lambda ()
                 (def canonical (actor-local-name))
                 (def first (register-actor!))
                 (def batch (register-actor! "/batch/a" canonical "/batch/b" "/batch/a"))
                 (def again (register-actor! "/batch/b" "/batch/a"))
                 (thread-send parent [canonical (actor-local-peer) first batch again])
                 (thread-receive 5 'gate-timeout))))))
        (with ([canonical peer first batch again] (thread-receive 3 'ready-timeout))
          (check first => (Handle test-host-did canonical))
          (check batch => first)
          (check again => first)
          (for-each
           (lambda (name) (check (eq? (ActorHost-lookup actor-host name) peer) => #t))
           [canonical "/batch/a" "/batch/b"])
          (let (self (interface-instance-object host))
            (check (do-with-lock (slot-ref self 'mutex)
                     (slot-ref (hash-get (slot-ref self 'entries) worker) 'aliases))
                   => ["/batch/b" "/batch/a"]))
          (check (length (test-shadows host)) => 1)
          (check (andmap actor-thread? (test-shadows host)) => #t)
          (thread-send worker 'release)
          (check (thread-join! worker 3 'worker-timeout) => 'release)
          (for-each
           (lambda (name) (check (ActorHost-lookup actor-host name) => #f))
           [canonical "/batch/a" "/batch/b"]))
        (host.close)
        (check-exception (ActorHost-register! actor-host) Closed?)
        (check-exception (ActorHost-register! actor-host "/after" "/close") Closed?)))

    (test-case "invalid batches leave fresh and existing registrations unchanged"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def actor-host (host.actor-host))
        (ActorHost-register! actor-host "/owned")
        (def owner (ActorHost-lookup actor-host "/owned"))
        (for-each
         (lambda (invalid)
           (def worker
             (call-with-host host
               (lambda ()
                 (test-spawn
                  (lambda ()
                    (thread-send parent
                      [(actor-local-name) (observed (register-actor! "/pending" invalid))])
                    (thread-receive 5 'gate-timeout)
                    (register-actor! "/existing")
                    (thread-send parent (observed (register-actor! "/pending" invalid)))
                    (thread-receive 5 'gate-timeout))))))
           (with ([canonical failure] (thread-receive 3 'ready-timeout))
             (check (car failure) => 'error)
             (check (cadr failure) ? ContractViolation?)
             (using (self (interface-instance-object host) :- local-host)
               (do-with-lock self.mutex
                 (check (hash-get self.entries worker) => #f)
                 (check (hash-get self.names canonical) => #f)
                 (check (hash-get self.names "/pending") => #f)))
             (thread-send worker 'next)
             (def second (thread-receive 3 'ready-timeout))
             (check (car second) => 'error)
             (check (cadr second) ? ContractViolation?)
             (using (self (interface-instance-object host) :- local-host)
               (do-with-lock self.mutex
                 (def entry (hash-get self.entries worker))
                 (check (eq? (hash-get self.names canonical) entry) => #t)
                 (check (eq? (hash-get self.names "/existing") entry) => #t)
                 (check (slot-ref entry 'aliases) => ["/existing"])
                 (check (hash-get self.names "/pending") => #f)))
             (check (eq? (ActorHost-lookup actor-host "/owned") owner) => #t)
             (thread-send worker 'release)
             (check (thread-join! worker 3 'worker-timeout) => 'release)
             (check (ActorHost-lookup actor-host "/existing") => #f)))
         ["/owned" actor:/ensemble/host/root "1ec9414c-232a-6b00-b3c8-9f6bdeced846" 42])
        (host.close)))

    (test-case "remote admission canonicalizes destination and preserves lifetime policy"
      (with-configured-test-host
       (host (new-host test-host-did)
             (normalize-host-config
               (HostConfig memory-budget: (expt 2 28) message-ttl: 17
                           cooldown-initial: .01 cooldown-maximum: .01)
              max-connections: 8 max-streams: 32))
        (def parent (current-thread))
        (def worker
          (call-with-host
           host
           (lambda ()
             (test-spawn
              (lambda ()
                (def source (LocalActor (current-thread)))
                (def noncanonical
                  (string-append "did:key:"
                    (multibase-encode multibase-base58-btc
                      (multibase-decode
                       (substring test-remote-did 8 (string-length test-remote-did))))))
                (def destination (Handle noncanonical "/target"))
                (def request
                  (Envelope source: source dest: destination
                            message: 'request protocol: "/request"
                            continue: (Continue protocol: "/reply")))
                (def before (current-time-seconds))
                (ActorHost-send! (host.actor-host) request)
                (def failure (thread-receive 3 'delivery-timeout))
                (def explicit-expiration (+ before 120))
                (def explicit
                  (Envelope source: source dest: destination
                            message: 'explicit protocol: "/request"
                            expire: explicit-expiration
                            continue: (Continue protocol: "/reply")))
                (ActorHost-send! (host.actor-host) explicit)
                (def explicit-failure (thread-receive 3 'delivery-timeout))
                (thread-send parent
                  [before source destination request failure
                   explicit-expiration explicit explicit-failure]))))))
        (with ([before source destination request failure
                explicit-expiration explicit explicit-failure]
               (thread-receive 8 'worker-timeout))
          (check (Handle? (Envelope-source request)) => #t)
          (check (Handle-host (Envelope-source request)) => test-host-did)
          (check (eq? source (Envelope-source request)) => #f)
          (check (Envelope-dest request) => (Handle test-remote-did "/target"))
          (check (equal? (Handle-host destination) test-remote-did) => #f)
          (check (string-ref (Handle-host destination) 8) => #\z)
          (check (eq? destination (Envelope-dest request)) => #f)
          (check (Handle-actor destination) => "/target")
          (check (<= (+ before 17) (Envelope-expire request) (+ (current-time-seconds) 17)) => #t)
          (check (Envelope-expire explicit) => explicit-expiration)
          (check (Envelope-dest explicit) => (Handle test-remote-did "/target"))
          (check (Envelope-source explicit) => (Envelope-source request))
          (for-each
           (lambda (reply)
             (check (!Error? (Envelope-message reply)) => #t)
             (check (!Error-code (Envelope-message reply)) => host-error-remote-unavailable))
           [failure explicit-failure]))
        (check (thread-join! worker 3 'worker-timeout) ? void?)))

    (test-case "remote source preparation initializes and registers only the current actor"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def self (interface-instance-object host))
        (def actor-host (host.actor-host))
        (def worker
          (test-spawn
           (lambda ()
             (check (thread-local-get 'actor-state) => #f)
             (def source (LocalActor (current-thread)))
             (def request (Envelope source: source dest: (Handle "remote" "/target")
                                    message: 'request protocol: "/request"))
             (fault/host-normalize-source! self request)
             (def canonical (actor-local-name))
             (def second (Envelope source: source dest: (Handle "remote" "/target")
                                   message: 'second protocol: "/request"))
             (fault/host-normalize-source! self second)
             (thread-send parent [canonical (actor-local-peer) request second source])
             (thread-receive 5 'gate-timeout))))
        (with ([canonical peer request second source] (thread-receive 3 'ready-timeout))
          (check (Envelope-source request) => (Handle test-host-did canonical))
          (check (Envelope-source second) => (Handle test-host-did canonical))
          (check (eq? (LocalActor-thread source) worker) => #t)
          (check (eq? (ActorHost-lookup actor-host canonical) peer) => #t)
          (check (length (test-shadows host)) => 1)
          (thread-send worker 'release)
          (check (thread-join! worker 3 'worker-timeout) => 'release)
          (check (ActorHost-lookup actor-host canonical) => #f))))

    (test-case "registered non-current source uses its canonical name, never an alias or caller"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def self (interface-instance-object host))
        (def actor-host (host.actor-host))
        (def worker
          (test-spawn
           (lambda ()
             (ActorHost-register! actor-host "/reply-alias")
             (thread-send parent [(actor-local-name) (actor-local-peer)])
             (thread-receive 5 'gate-timeout))))
        (with ([canonical peer] (thread-receive 3 'ready-timeout))
          (for-each
           (lambda (source)
             (def request (Envelope source: source dest: (Handle "remote" "/target")
                                    message: 'request protocol: "/request"))
             (fault/host-normalize-source! self request)
             (check (Envelope-source request) => (Handle test-host-did canonical)))
           [(LocalActor worker) peer])
          (check (eq? (ActorHost-lookup actor-host "/reply-alias") peer) => #t)
          (check (ActorHost-actors actor-host) => [peer])
          (check (length (test-shadows host)) => 1))
        (thread-send worker 'release)
        (check (thread-join! worker 3 'worker-timeout) => 'release)))

    (test-case "all unregistered non-current LocalActor sources are rejected"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def self (interface-instance-object host))
        (def worker
          (test-spawn
           (lambda ()
             ;; An initialized peer is still insufficient without Host registration.
             (thread-send parent (actor-local-peer))
             (thread-receive 5 'gate-timeout))))
        (def peer (thread-receive 3 'ready-timeout))
        (for-each
         (lambda (source)
           (def request (Envelope source: source dest: (Handle "remote" "/target")
                                  message: 'request protocol: "/request"))
           (check-exception (fault/host-normalize-source! self request) ContractViolation?)
           (check (eq? (Envelope-source request) source) => #t))
         [peer (LocalActor worker)])
        (check (ActorHost-actors (host.actor-host)) => [])
        (check (test-shadows host) => [])
        (thread-send worker 'release)
        (check (thread-join! worker 3 'worker-timeout) => 'release)))

    (test-case "explicit Handle sources preserve names without registration and close rejects"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def self (interface-instance-object host))
        (def source (Handle "other-host" "/unregistered-alias"))
        (def request (Envelope source: source dest: (Handle "remote" "/target")
                               message: 'request protocol: "/request"))
        (fault/host-normalize-source! self request)
        (check (Envelope-source request) => (Handle test-host-did "/unregistered-alias"))
        (check source => (Handle "other-host" "/unregistered-alias"))
        (check (ActorHost-actors (host.actor-host)) => [])
        (host.close)
        (check-exception (fault/host-normalize-source! self request) Closed?)))

    (test-case "dead LocalActor sources reject before publication"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def self (interface-instance-object host))
        (def actor-host (host.actor-host))
        (def worker
          (test-spawn
           (lambda ()
             (ActorHost-register! actor-host "/departed")
             (actor-local-peer))))
        (def peer (thread-join! worker 3 'worker-timeout))
        (for-each
         (lambda (source)
           (def request (Envelope source: source dest: (Handle "remote" "/target")
                                  message: 'request protocol: "/request"))
           (check-exception (fault/host-normalize-source! self request) Closed?)
           (check (eq? (Envelope-source request) source) => #t))
         [peer (LocalActor worker)])))

    (test-case "registration reservations and collisions"
      (with-test-host (host (new-host test-host-did))
        (def parent (current-thread))
        (def owner
          (call-with-host
           host
           (lambda ()
             (test-spawn
              (lambda ()
                (register-actor! "/test/owned")
                (thread-send parent 'owner-ready)
                (thread-receive 5 'gate-timeout))))))
        (check (thread-receive 3 'owner-timeout) => 'owner-ready)
        (def contender
          (call-with-host
           host
           (lambda ()
             (test-spawn
              (lambda ()
                (def canonical (actor-local-name))
                [canonical
                 (register-actor! canonical)
                 (observed (register-actor! "/test/owned"))
                 (observed (register-actor! actor:/ensemble/host/root))
                 (observed (register-actor!
                            "1ec9414c-232a-6b00-b3c8-9f6bdeced846"))])))))
        (with ([canonical own collision root-reserved uuid-reserved]
               (thread-join! contender 3 'contender-timeout))
          (check own => (Handle test-host-did canonical))
          (check (and (eq? (car collision) 'error)
                      (ContractViolation? (cadr collision))) => #t)
          (check (and (eq? (car root-reserved) 'error)
                      (ContractViolation? (cadr root-reserved))) => #t)
          (check (and (eq? (car uuid-reserved) 'error)
                      (ContractViolation? (cadr uuid-reserved))) => #t)
          (check (ActorHost-lookup (host.actor-host) canonical) => #f))
        (thread-send owner 'release)
        (check (thread-join! owner 3 'owner-timeout) => 'release)
        (def replacement
          (call-with-host
           host
           (lambda ()
             (test-spawn
              (lambda () [(actor-local-name) (register-actor! "/test/owned")])))))
        (with ([canonical handle] (thread-join! replacement 3 'replacement-timeout))
          (check handle => (Handle test-host-did canonical)))
        (host.close)))

    (test-case "delivery failures use the reserved root Handle"
      (with-test-host (host (new-host test-host-did))
        (def actor-host (host.actor-host))
        (def parent (current-thread))
        (def source (LocalActor parent))
        (def request
          (Envelope source: source
                    dest: (Handle "" "/missing")
                    message: 'request
                    protocol: "/test/request/v0"
                    continue: (Continue protocol: "/test/reply/v0" auth: 'grant)
                    auth: (Auth auth: 'request-proof)))
        (def sender
          (call-with-host
           host
           (lambda ()
             (test-spawn (lambda () (ActorHost-send! actor-host request))))))
        (check (thread-join! sender 3 'send-timeout) ? void?)
        (using (reply (thread-receive 3 'reply-timeout) :- Envelope)
          (check reply.source => (Handle test-host-did actor:/ensemble/host/root))
          (check (eq? reply.dest source) => #t)
          (check reply.protocol => "/test/reply/v0")
          (check reply.continue => #f)
          (check reply.auth.auth => 'grant)
          (using (failure reply.message :- !Error)
            (check failure.message => "unknown actor")
            (check failure.code => host-error-unknown-actor)
            (check failure.protocol => proto:/ensemble/host)))
        (host.close)))

    (test-case "close abandons live actors and stops their shadows"
      (with-test-host (host (new-host test-host-did))
        (def parent (current-thread))
        (def worker
          (call-with-host
           host
           (lambda ()
             (test-spawn
              (lambda ()
                (register-actor! "/test/live")
                (thread-send parent 'ready)
                (thread-receive 5 'gate-timeout))))))
        (check (thread-receive 3 'ready-timeout) => 'ready)
        (host.close)
        (check (thread-dead? worker) => #f)
        (thread-send worker 'release)
        (check (thread-join! worker 3 'worker-timeout) => 'release)))

    (test-case "shadows independently reap normal, exceptional and rejected actors"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def actor-host (host.actor-host))
        (def owner
          (call-with-host host
            (lambda ()
              (test-spawn
               (lambda ()
                 (register-actor! "/owned")
                 (thread-send parent 'ready)
                 (thread-receive 5 'gate-timeout))))))
        (check (thread-receive 3 'ready-timeout) => 'ready)
        (for-each
         (lambda (finish)
           (def worker
             (parameterize ((fault/current-join
                             (lambda (thread timeout sentinel)
                               (thread-send parent [thread (current-thread)])
                               (thread-join! thread timeout sentinel))))
               (call-with-host host
                 (lambda ()
                   (test-spawn
                    (lambda ()
                      (thread-send parent (actor-local-name))
                      (thread-receive 5 'gate-timeout)
                      (register-actor!)
                      (finish)))))))
           (def canonical (thread-receive 3 'ready-timeout))
           (thread-send worker 'release)
           (def outcome (observed (thread-join! worker 3 'worker-timeout)))
           (check (eq? outcome 'worker-timeout) => #f)
           ;; A rejected later registration must not lose existing tracking.
           ;; Receiving this proves the canonical entry owned a real shadow.
           (with ([tracked shadow] (thread-receive 3 'tracking-timeout))
             (check (eq? tracked worker) => #t)
             (check (thread-join! shadow 3 'shadow-timeout) ? void?))
           ;; Raw tables, before lookup/actors: foreground lazy cleanup cannot
           ;; satisfy these assertions.
           (using (self (interface-instance-object host) :- local-host)
             (check (do-with-lock self.mutex (hash-get self.entries worker)) => #f)
             (check (do-with-lock self.mutex (hash-get self.names canonical)) => #f)
             (check (do-with-lock self.mutex (hash-get self.names "/ephemeral")) => #f)))
         [(lambda () (register-actor! "/ephemeral") (void))
          (lambda () (register-actor! "/ephemeral") (raise 'failure))
          (lambda () (register-actor! "/ephemeral") (raise #f))
          (lambda () (register-actor! "/owned"))
          (lambda () (register-actor! actor:/ensemble/host/root))
          (lambda () (register-actor! "1ec9414c-232a-6b00-b3c8-9f6bdeced846"))])
        (check (thread-dead? owner) => #f)
        (check (ActorHost-actors actor-host) => [(ActorHost-lookup actor-host "/owned")])))

    (test-case "one shadow and identity-fenced delayed cleanup after alias reuse"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def actor-host (host.actor-host))
        (def old
          (parameterize ((fault/current-join
                          (lambda (thread timeout sentinel)
                            (thread-send parent (current-thread))
                            (thread-receive 5 'gate-timeout)
                            (thread-join! thread timeout sentinel))))
            (call-with-host host
              (lambda ()
                (test-spawn
                 (lambda ()
                   (register-actor! "/reused")
                   (register-actor! "/second")
                   (register-actor! "/reused")
                   (ActorHost-send! actor-host
                     (Envelope source: (actor-local-peer) dest: (Handle "" "/missing")
                               message: 'ignored protocol: "/test"))
                   (thread-receive 5 'gate-timeout)))))))
        (def shadow (thread-receive 3 'shadow-timeout))
        (check (test-shadows host) => [shadow])
        (thread-send old 'release)
        (check (thread-join! old 3 'old-timeout) => 'release)
        (check (test-shadows host) => [shadow])
        ;; A reusable dead alias must not be detached during batch validation.
        (check-exception
         (ActorHost-register! actor-host "/reused" actor:/ensemble/host/root)
         ContractViolation?)
        (using (self (interface-instance-object host) :- local-host)
          (do-with-lock self.mutex
            (def old-entry (hash-get self.entries old))
            (check (eq? (hash-get self.names "/reused") old-entry) => #t)
            (check (eq? (hash-get self.names "/second") old-entry) => #t)
            (check (hash-get self.entries parent) => #f)))
        (def replacement
          (call-with-host host
            (lambda ()
              (test-spawn
               (lambda ()
                 (register-actor! "/reused")
                 (thread-send parent (actor-local-peer))
                 (thread-receive 5 'gate-timeout))))))
        (def peer (thread-receive 3 'ready-timeout))
        (thread-send shadow 'release)
        (check (thread-join! shadow 3 'shadow-timeout) ? void?)
        (check (eq? (ActorHost-lookup actor-host "/reused") peer) => #t)
        (check (ActorHost-lookup actor-host "/second") => #f)
        (check (length (test-shadows host)) => 1)))

    (test-case "concurrent close has one cleanup owner and shares the completion barrier"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def worker
          (parameterize ((fault/current-join
                          (lambda (thread timeout sentinel)
                            (thread-send parent (current-thread))
                            (thread-receive 5 'gate-timeout)
                            sentinel)))
            (call-with-host host
              (lambda ()
                (test-spawn
                 (lambda ()
                   (register-actor! "/live")
                   (thread-receive 5 'gate-timeout)))))))
        (def shadow (thread-receive 3 'shadow-timeout))
        (def (closer)
          (parameterize ((fault/current-close
                          (lambda (shadows) (thread-send parent shadows))))
            (test-spawn (lambda () (host.close)))))
        (def first (closer))
        (check (thread-receive 3 'close-timeout) => [shadow])
        (def second
          (parameterize ((fault/current-wait
                          (lambda (cv) (thread-send parent [(current-thread) cv]))))
            (closer)))
        (check (thread-receive 3 'close-timeout)
               => [second (slot-ref (interface-instance-object host) 'close-cv)])
        (check (thread-join! first 0 'pending) => 'pending)
        (check (thread-join! second 0 'pending) => 'pending)
        (thread-send shadow 'release)
        (check (thread-join! first 3 'close-timeout) ? void?)
        (check (thread-join! second 3 'close-timeout) ? void?)
        ;; FIFO marker after both joins catches any duplicate cleanup notification.
        (thread-send parent 'close-complete)
        (check (thread-receive 3 'close-timeout) => 'close-complete)
        (check (thread-dead? shadow) => #t)
        (check (thread-dead? worker) => #f)
        (check (test-shadows host) => [])))

    (test-case "timed joins distinguish completed Timeout, false and timeout-like values"
      (for-each
       (lambda (increment)
         (parameterize ((fault/current-random (lambda () increment)))
           (let (timeout (fault/host-shadow-timeout))
             (check timeout => (+ 1 increment))
             (check (<= 1 timeout 2) => #t))))
       [0 1/2 1])
      (for-each
       (lambda (finish)
         (with-test-host (host (fault/new-host/with-address-book test-host-did))
           (def parent (current-thread))
           (def waits [])
           (def increments [0 1/2])
           (def worker
             (parameterize
                 ((fault/current-random
                   (lambda ()
                     (let (next (car increments))
                       (set! increments (cdr increments))
                       next)))
                  (fault/current-join
                   (lambda (thread timeout sentinel)
                     (set! waits (cons timeout waits))
                     (if (null? (cdr waits))
                       (begin
                         (let (result (thread-join! thread 0 sentinel))
                           (thread-send parent [(current-thread) (eq? result sentinel)])
                           (thread-receive 5 'gate-timeout)
                           result))
                       (thread-join! thread timeout sentinel)))))
               (call-with-host host
                 (lambda ()
                   (test-spawn
                    (lambda ()
                      (register-actor! "/timed")
                      (thread-receive 5 'gate-timeout)
                      (finish)))))))
           (with ([shadow timed-out?] (thread-receive 3 'shadow-timeout))
             (check timed-out? => #t)
             (thread-send worker 'release)
             (check (eq? (observed (thread-join! worker 3 'worker-timeout)) 'worker-timeout) => #f)
             (thread-send shadow 'release)
             (check (thread-join! shadow 3 'shadow-timeout) ? void?))
           (check (reverse waits) => [1 3/2])
           (check increments => [])
           (check (test-shadows host) => [])))
       [(lambda () '#(timeout))
        (lambda () (raise (Timeout)))
        (lambda () (raise #f))]))

    (test-case "known dead targets differ from absent names"
      (with-test-host (host (fault/new-host/with-address-book test-host-did))
        (def parent (current-thread))
        (def actor-host (host.actor-host))
        (def dead
          (parameterize ((fault/current-join
                          (lambda (thread timeout sentinel)
                            (thread-send parent (current-thread))
                            (thread-receive 5 'gate-timeout)
                            (thread-join! thread timeout sentinel))))
            (call-with-host host
              (lambda ()
                (test-spawn
                 (lambda () [(actor-local-name) (register-actor! "/dead")]))))))
        (def shadow (thread-receive 3 'shadow-timeout))
        (with ([canonical handle] (thread-join! dead 3 'worker-timeout))
          (check handle => (Handle test-host-did canonical)))
        (for-each
         (lambda (dest expected)
           (def sender
             (call-with-host host
               (lambda ()
                 (test-spawn
                  (lambda ()
                    (ActorHost-send! actor-host
                      (Envelope source: (LocalActor parent) dest: dest
                                message: 'request protocol: "/request"
                                continue: (Continue protocol: "/reply"))))))))
           (check (thread-join! sender 3 'send-timeout) ? void?)
           (using (reply (thread-receive 3 'reply-timeout) :- Envelope)
             (using (failure reply.message :- !Error)
               (check failure.message => expected)
               (check failure.code => host-error-unknown-actor))))
         [(LocalActor dead) (Handle "" "/dead") (Handle "" "/dead")]
         ["dead actor" "dead actor" "unknown actor"])))

    (test-case "expiration is rechecked after delayed destination and reply resolution"
      (for-each
       (lambda (destination)
         (with-test-host (host (fault/new-host/with-address-book test-host-did))
           (def parent (current-thread))
           (def actor-host (host.actor-host))
           (def now 0)
           (def final-checks [])
           (def receiver
             (call-with-host host
               (lambda ()
                 (test-spawn
                  (lambda ()
                    (register-actor! "/receiver")
                    (thread-send parent 'ready)
                    (thread-receive 5 'gate-timeout))))))
           (check (thread-receive 3 'ready-timeout) => 'ready)
           (def request
             (Envelope source: (Handle "" "/receiver")
                       dest: (Handle "" (if (eq? destination 'host-error-target)
                                         "/missing" "/receiver"))
                       message: 'request protocol: "/request" expire: 1
                       continue: (Continue protocol: "/reply")))
           (check (envelope-expired? request now) => #f)
           (def sender
             (parameterize ((fault/current-clock (lambda () now))
                            (fault/current-error-boundary
                             (lambda (envelope)
                               (set! final-checks
                                 (cons (envelope-expired? envelope now) final-checks))))
                            (fault/current-route
                             (lambda (stage)
                               (when (eq? stage destination)
                                 (check (< now 1) => #t)
                                 (thread-send parent 'resolving)
                                 (thread-receive 5 'gate-timeout)))))
               (call-with-host host
                 (lambda ()
                   (test-spawn
                    (lambda ()
                      (ActorHost-send! actor-host request)))))))
           (check (thread-receive 3 'route-timeout) => 'resolving)
           (set! now 1)
           (thread-send sender 'release)
           (check (thread-join! sender 3 'send-timeout) ? void?)
           (check final-checks => (if (eq? destination 'host-error-target) [#t] []))
           ;; A FIFO marker after sender completion proves no expired request or
           ;; failure was enqueued; no timing-only mailbox emptiness assertion.
           (thread-send receiver 'release)
           (check (thread-join! receiver 3 'receiver-timeout) => 'release)))
        ['host-live-entry-by-name 'host-error-target]))))
 ))
