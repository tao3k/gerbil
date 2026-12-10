;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public Network facade operations, supervisor loop, and Network implementation
(import :std/error
        :std/interface
        :std/io
        :std/net/address
        :std/number/misc
        :std/sync/mutex-guard
        :std/sync/threads
        :std/time/time
        ../../ucan/interface
        ../../ucan/did
        ../auth
        ../config
        ../connection
        ../connector
        ../interface
        ../listener
        (only-in ../renewal
                 renewal-check-capacity!)
        ../tls
        ../thread
        ./owner
        ./types
        ./setup
        ./accept)
(export #t)

;; Borrow the context, its cached principal and the supplied monitor. Only the
;; freshly created TLS context belongs to this constructor and its supervisor.
(def (new-network (host           : :string)
                  (context        : CapabilityContext)
                  (monitor        : NetworkMonitor)
                  limits: (limits : NetworkLimits := (NetworkLimits))
                  config: (config : NetworkConfig := (NetworkConfig)))
  => Network
  (using (owner (make-network-owner host limits) :- NetworkOwner)
    (let (tls (make-tls-context (context.get-principal owner.host)))
      (try
        (using (self (EnsembleNetwork context monitor owner config tls) :- EnsembleNetwork)
          (do-with-lock self.mutex
            (set! self.worker (spawn-network-thread 'network (lambda () (network-thread self)))))
          self.this)
        (catch (e)
          (foreign-release! tls)
          (raise e))))))

(def (network-host (self : EnsembleNetwork))
  => :string
  self.owner.host)

(def (network-connections (self : EnsembleNetwork))
  => :list
  (do-with-lock self.mutex
    (network-check-open! self)
    (let (result [])
      (self.sessions.for-each
       (lambda ((peer    :- :string)
                (session :- NetworkSession))
         (when (and (eq? session.state 'ready)
                    (network-connection-live? session.connection))
           (set! result (cons session.connection.this result)))))
      result)))

(def (network-peers (self : EnsembleNetwork))
  => :list
  (map (lambda ((conn :- Connection)) (conn.peer)) (network-connections self)))

(def (network-listening (self : EnsembleNetwork))
  => :list
  (do-with-lock self.mutex
    (network-check-open! self)
    (filter-map
     (lambda ((job :- NetworkJob))
       (and job.listener (not job.done?) (not (listener-closed? job.listener))
            job.listener.address))
     self.jobs)))

;; Policy attachment is serialized with the pre-activation owner cutover. A waiter
;; owns only its wait: accepted intent and shared work survive its timeout/failure.
;; Selection, policy attachment, and delivery/wait execute under one wait-lock so
;; ready reuse avoids redundant mutex acquisitions and unlock/relock race windows.
;; Uncovered finite requirements wait on the parent only after releasing our lock.
(def (network-connect! (self           :  EnsembleNetwork)
                       (peer           :  :string)
                       (addrs          :~ (list-of? Address?) :- :list)
                       (auth           :? Token := #f)
                       ttl: (ttl       :~ (? (or not positive-integer?)) := #f)
                       expire: (expire :~ (? (or not uint64?))           := #f)
                       lease: (lease   :~ (one-of #f renewable) := #f))
  => Connection
  (when (and lease (or ttl expire))
    (raise-io-error network-connect! "Lease policy cannot be combined with ttl or expire"))
  (when (and auth (not (token-chain-acyclic? auth)))
    (raise-bad-argument network-connect! "acyclic authorization token chain" auth))
  (let* ((start (current-time-seconds))
         (peer (normalize-did peer))
         (required (and (or ttl expire)
                        (resolve-auth-expiration start self.config.connection-ttl
                                                 ttl: ttl expire: expire)))
         (deadline (operation-deadline start self.config.handshake-timeout)))
    (let-values (((conn wait-deadline)
                  (with-network-wait-lock self
                    (network-check-open! self)
                    ;; Validate before creating logical work. A cut-over parent
                    ;; additionally checks its real available allowance below.
                    (when lease (renewal-check-capacity! self.owner.limits.connection-limits))
                    (using (session
                            (let select ()
                              (network-check-open! self)
                              (when (equal? peer self.owner.host)
                                (raise-io-error network-connect! "Self connection" peer))
                              (using (old (self.sessions.ref peer #f) :? NetworkSession)
                                (cond
                                 ((and old
                                       (or (and (eq? old.state 'ready)
                                                (network-connection-live? old.connection))
                                           (and (eq? old.state 'pending)
                                                (< (current-time-seconds) old.deadline))))
                                  old)
                                 ((null? addrs)
                                  (raise-io-error network-connect! "No live connection or pending establishment" peer))
                                 (else
                                  (when (>= (current-time-seconds) deadline)
                                    (raise-timeout network-connect! "Establishment deadline expired" peer))
                                  (let* ((target (if lease 0
                                                     (or required
                                                         (resolve-auth-expiration start self.config.connection-ttl))))
                                         ;; Check owner.peers[peer].work directly so an incoming
                                         ;; session displacing an aborting outgoing session cannot
                                         ;; spawn a second concurrent driver on the same NetworkOutgoing.
                                         (work (and (not (and old old.work (not old.work.finished?)))
                                                    (not (network-owner-work? self.owner peer))
                                                    (network-outgoing! self.owner peer deadline target))))
                                    (if (not work)
                                      (begin
                                        ;; A committed cohort is not an address retry.
                                        (network-wait! self (seconds->time deadline))
                                        (select))
                                      (using (session (NetworkSession peer: peer deadline: deadline work: work
                                                                      credentials: (make-connector-credentials auth)
                                                                      active: 1)
                                                      :- NetworkSession)
                                        (try
                                          (let* ((job (NetworkJob))
                                                 (setup (NetworkSetup network: self job: job session: session)))
                                            (network-start-job! self job
                                              (lambda () (network-outgoing-thread setup addrs start target))))
                                          (catch (e)
                                            (network-finish-outgoing! self.owner work)
                                            (raise e)))
                                        (self.sessions.set! peer session)
                                        session)))))))
                            :- NetworkSession)
                      (let (already-ready? (eq? session.state 'ready))
                        (when (and lease (memq session.state '(pending ready)))
                          ;; This helper obtains the parent lock itself. Publish the
                          ;; fallback copy only after actual parent admission succeeds.
                          (when session.policy-owner
                            (connection-enable-renewable! session.policy-owner auth))
                          (set! session.renewable? #t)
                          (when auth (set! session.seed auth)))
                        (when (and (eq? session.state 'pending) auth session.credentials)
                          ;; Serialize contribution with publication: a blocked loser
                          ;; can retain its open queue after another candidate wins.
                          ;; Exhaustion is advisory; it cannot replace the shared result.
                          (try (connector-add-credential! session.credentials auth)
                               (catch (Closed? e) (void))))
                        (if already-ready?
                          (begin
                            ;; Liveness was verified in `select` under this continuous lock;
                            ;; recheck after optional lease upgrade on the parent.
                            (when (and lease (not (network-connection-live? session.connection)))
                              (raise-io-closed network-connect! "Connection closed before delivery" peer))
                            (values session.connection #f))
                          (let (wait-deadline (min deadline session.deadline))
                            (let loop ()
                              (network-check-open! self)
                              (case session.state
                                ((ready)
                                 (unless (network-connection-live? session.connection)
                                   (raise-io-closed network-connect! "Connection closed before delivery" peer))
                                 (values session.connection wait-deadline))
                                ((failed)
                                 (raise session.error))
                                (else
                                 (when (>= (current-time-seconds) wait-deadline)
                                   (raise-timeout network-connect! "Establishment deadline expired" peer))
                                 (network-wait! self (seconds->time wait-deadline))
                                 (loop)))))))))))
      (using (conn :- NetworkConnection)
        ;; Default/renewable reuse and covered finite requests never queue behind
        ;; a longer round. The parent rechecks coverage/liveness on admission;
        ;; ready reuse derives its deadline from start, never from delivery time.
        (when (and required (> required (connection-expiration conn)))
          (let (request-deadline
                (if wait-deadline
                  (operation-deadline (current-time-seconds) self.config.renewal-timeout
                                      deadline: wait-deadline)
                  (operation-deadline start self.config.renewal-timeout)))
            (connection-request-renewal! conn required request-deadline auth)))
        conn.this))))

(def (network-listen! (self : EnsembleNetwork)
                      (addr : Address))
  => Address
  (using (job (NetworkJob) :- NetworkJob)
    (with-network-wait-lock self
      (network-check-open! self)
      (network-start-job! self job (lambda () (network-listener-thread self job addr)))
      (let loop ()
        (network-check-open! self)
        (case job.status
          ((ready) job.listener.address)
          ((failed) (raise job.error))
          (else (network-wait! self) (loop)))))))

;; The supervisor is the sole TLS cleanup owner and joins completed job handles
;; continuously, rather than retaining an unbounded history until Network.close.
;; Closing every native resource precedes any shutdown join. Late constructors
;; observe closed? and clean up in their already registered jobs.
(def (network-thread (self : EnsembleNetwork))
  => :void
  (let ((closing? #f) (failed? #f) (failure #f))
    (def (attempt (proc : :procedure))
      => :void
      (try (proc)
           (catch (e)
             (unless failed? (set! failed? #t) (set! failure e))))
      (void))
    (unwind-protect
      (let loop ()
        (let-values (((shutdown? jobs)
                      (with-network-wait-lock self
                        (let wait ()
                          (let (done (filter (lambda ((job :- NetworkJob)) job.done?) self.jobs))
                            (cond
                             ((and self.closed? (not closing?)) (values #t self.jobs))
                             ((or (pair? done) (and closing? (null? self.jobs))) (values #f done))
                             (else (network-wait! self) (wait))))))))
          (if shutdown?
            (begin
              (set! closing? #t)
              (attempt (lambda () (network-shutdown! self.owner)))
              (for-each
                (lambda ((job :- NetworkJob))
                  (let-values (((listener conn)
                                (do-with-lock self.mutex
                                  (values job.listener job.connection))))
                    (when listener
                      (using (listener :- Listener)
                        (do-with-lock listener.mutex (set! listener.closed? #t))
                        (attempt (lambda () (listener.socket.close)))))
                    (when conn
                      (using (conn :- NetworkConnection)
                        (attempt (lambda () (conn.this.close)))))))
                jobs)
              (loop))
            (begin
              (for-each
                (lambda ((job :- NetworkJob))
                  (unless (eq? job.worker (current-thread))
                    (attempt (lambda () (network-thread-join! job.worker)))))
                jobs)
              (unless (do-with-lock self.mutex
                        (for-each (lambda ((job :- NetworkJob))
                                    (set! self.jobs (remq1 job self.jobs)))
                                  jobs)
                        (and closing? (null? self.jobs)))
                (loop))))))
      (foreign-release! self.tls))
    (when failed? (raise failure))))

(def (network-close (self : EnsembleNetwork))
  => :void
  (when (thread-local-get network-thread-key)
    (raise-contract-violation network-close
      "Network.close requires an application thread, not a network worker"
      host: self.owner.host worker: (current-thread)))
  (do-with-lock self.mutex
    (set! self.closed? #t)
    (%cv-broadcast! self.cv))
  (network-thread-join! self.worker)
  (void))

(implement Network EnsembleNetwork
  (host __network-host)
  (connect! __network-connect!)
  (listen! __network-listen!)
  (peers __network-peers)
  (connections __network-connections)
  (listening __network-listening)
  (close __network-close))
