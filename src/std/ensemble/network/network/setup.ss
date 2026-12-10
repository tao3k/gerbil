;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Candidate handshake setup, publication, cleanup, and connection worker drivers
(import :std/error
        :std/interface
        :std/io
        :std/net/address
        :std/net/ssl
        :std/sync/mutex-guard
        :std/time/time
        :std/time/timeout
        (only-in :std/os/socket
                 AF_UNIX)
        ../connection
        ../connector
        ../handshake
        ../interface
        ../log
        ../wire
        ./owner
        ./types)
(export #t)

(def (network-setup-connecting! (setup   : NetworkSetup)
                                (address : Address)
                                (start   : :integer))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (do-with-lock self.mutex
      (network-check-open! self)
      (unless (eq? setup.session.state 'pending)
        (raise-io-closed network-connect! "Establishment already resolved" setup.session.peer))
      (set! setup.reservation
        (network-reserve! self.owner setup.session.work setup.session.deadline))
      (unless setup.reservation
        (raise-io-error network-connect! "Pending connection capacity exhausted")))))

(def (network-setup-attach! (setup  : NetworkSetup)
                            (socket : StreamSocket))
  => :void
  (network-attach! setup.network.owner setup.reservation socket))

(def (network-setup-connected! (setup     : NetworkSetup)
                               (candidate : Handshake))
  => :void
  (network-setup-attach! setup candidate.socket))

(def (network-setup-identified! (setup     : NetworkSetup)
                                (candidate : Handshake))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (do-with-lock self.mutex
      (network-check-open! self)
      (network-identify! self.owner setup.reservation candidate.peer)
      ;; Resolving this identity can release another peer's committed history.
      ;; Wake that peer before any later credential work or callback can stall.
      (%cv-broadcast! self.cv)
      (unless setup.session
        (using (old (self.sessions.ref candidate.peer #f) :? NetworkSession)
          (when (and old
                     (or (memq old.state '(aborting failed))
                         (and (eq? old.state 'ready)
                              (not (network-connection-live? old.connection))
                              (or (not old.work) old.work.finished?))))
            (set! old #f))
          (let (session
                (or old
                    (let (session (NetworkSession peer: candidate.peer deadline: candidate.deadline))
                      (self.sessions.set! candidate.peer session)
                      session)))
            (set! setup.session session)
            (set! setup.session.active (fx+ setup.session.active 1))))))))

(def (network-setup-admit! (setup     : NetworkSetup)
                           (candidate : Handshake))
  => :boolean
  (network-allow-connection? setup.network candidate.peer DIRECTION-IN))

;; Called under the public mutex before retirement or failed publication can
;; expose a new election to identity registration and waiting callers.
;; Only one failing setup owns terminal completion; losing candidates cannot turn
;; a published winner into a failed session or replace a sealed session's error.
(def (network-seal-session! (setup : NetworkSetup))
  => :void
  (when (and setup.session (eq? setup.session.state 'pending))
    (set! setup.terminal? #t)
    (set! setup.session.state 'aborting)
    ;; Earlier, nonselected candidate failures are not this committed failure.
    (set! setup.session.failed? #f)
    (set! setup.session.error #f)))

;; Both serialized publication boundaries use the original operation budget and
;; authenticated lease. Passing CONFIRM does not grant extra scheduling headroom.
(def (network-setup-check-live! (candidate : Handshake)
                                (expire    : :integer))
  => :void
  (let (now (current-time-seconds))
    (when (>= now candidate.deadline)
      (raise-timeout network-connect! "Establishment deadline expired" candidate.peer))
    (when (>= now expire)
      (raise-io-closed network-connect! "Connection authorization expired" candidate.peer))))

(def (network-setup-open! (setup     : NetworkSetup)
                          (candidate : Handshake))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (let (decision
          (with-network-wait-lock self
            (network-ready! self.owner setup.reservation candidate.expire)
            (let loop ()
              (network-check-open! self)
              (unless (eq? setup.session.state 'pending)
                (raise-io-closed network-connect! "Establishment already resolved" candidate.peer))
              (let (decision (network-claim-opening! self.owner setup.reservation
                                                     (current-time-seconds)))
                (if (eq? decision 'wait)
                  (begin
                    ;; A preference expiry is a wakeup, not this candidate's
                    ;; operation timeout. Raw CV timeout returns normally.
                    (%cv-wait-relock! self.mutex self.cv
                                      (seconds->time
                                       (network-opening-deadline self.owner setup.reservation)))
                    (loop))
                  decision)))))
      (when (eq? decision 'duplicate)
        (handshake-reject! candidate reason-duplicate)
        (raise-io-closed network-connect! "Duplicate connection" candidate.peer)))
    (try
      (using (conn (make-network-connection self.this self.monitor candidate self.config
                                            self.owner.limits.connection-limits)
                   :- NetworkConnection)
        ;; Construction already owns a parent worker. Until the job accepts it,
        ;; a cancelled lock acquisition must close/join that unregistered parent.
        (unwind-protect
          (with-network-wait-lock self
            (set! setup.job.connection conn)
            (network-check-open! self))
          (unless (eq? setup.job.connection conn)
            (connection-shutdown! conn)))
        (try
          (self.monitor.on-open-connection conn.this)
          (catch (e)
            (unless (Closed? e)
              (log.error "Connection open callback failed"
                         peer: candidate.peer exception: (exception->string e)))
            (raise e)))
        ;; Only this setup worker reads/writes eligibility. Record normal return
        ;; before the next interruptible lock acquisition, not inside that lock.
        (set! setup.opened? #t)
        (with-network-wait-lock self
          (network-check-open! self)
          (when (do-with-lock conn.parent.mx conn.parent.closed?)
            (raise-io-closed network-connect! "Connection closed by open callback" candidate.peer))
          (when candidate.smaller?
            (network-commit! self.owner setup.reservation (current-time-seconds)))))
      (catch (e)
        ;; Final admission is terminal for the cohort, never an address retry.
        ;; Waiters are released only after the affected object's cleanup finishes.
        (do-with-lock self.mutex
          (network-seal-session! setup)
          (when setup.terminal?
            (set! setup.session.failed? #t)
            (set! setup.session.error e))
          (%cv-broadcast! self.cv))
        (raise e)))))

(def (network-setup-complete! (setup     : NetworkSetup)
                              (candidate : Handshake))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (using (conn setup.job.connection :- NetworkConnection)
      (do-with-lock self.mutex
        (network-check-open! self)
        (unless (and (eq? setup.session.state 'pending) setup.opened?)
          (raise-io-closed network-connect! "Establishment no longer owns publication" candidate.peer))
        (when (do-with-lock conn.parent.mx conn.parent.closed?)
          (raise-io-closed network-connect! "Connection closed before handoff" candidate.peer))
        ;; No handshake IO remains after CONFIRM. The job now owns the dormant
        ;; concrete parent even if activation or the final publication check fails.
        (do-with-lock self.owner.mutex
          (network-setup-check-live! candidate (connection-expiration conn))
          (set! setup.reservation.socket #f))
        ;; Cut over every session, including a currently fixed one, before framed
        ;; activation. Later renewable joiners must use this parent's real allowance.
        (when setup.session.renewable?
          (connection-enable-renewable! conn setup.session.seed))
        (set! setup.session.policy-owner conn))
      (connection-activate! conn)
      (do-with-lock self.mutex
        (try
          (network-check-open! self)
          (unless (eq? setup.session.state 'pending)
            (raise-io-closed network-connect! "Establishment no longer owns publication" candidate.peer))
          (do-with-lock self.owner.mutex
            (do-with-lock conn.parent.mx
              (when (or self.owner.closed? setup.reservation.retired?
                        (not conn.ready?) conn.parent.closed?)
                (raise-io-closed network-connect! "Connection closed during activation" candidate.peer))
              ;; Check after every lock wait; retirement and publication share
              ;; these locks so failure cannot release pending cleanup capacity.
              (network-setup-check-live! candidate conn.parent.expire)
              (network-retire-locked! self.owner setup.reservation)
              (set! setup.reservation #f)
              (set! setup.session.connection conn)
              (set! setup.session.state 'ready)
              (set! setup.published? #t)))
          (%cv-broadcast! self.cv)
          (catch (e)
            ;; Keep the reservation through cleanup, and seal before unlocking
            ;; so a new identity cannot attach to these old waiters.
            (network-seal-session! setup)
            (when setup.terminal?
              (set! setup.session.failed? #t)
              (set! setup.session.error e))
            (%cv-broadcast! self.cv)
            (raise e)))))))

;; Both failed setup and lifetime reaping close before joining. The connection
;; helper finishes all stream callbacks; only then can this owner pair connection
;; notification. A normally returning callback that closed conn is still eligible.
;; connection-shutdown! finishes owned joins before reporting recorded worker
;; failures. Do not retry that whole operation here after it completed.
(def (network-setup-cleanup! (setup : NetworkSetup))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (unwind-protect
      (let (conn setup.job.connection)
        (when conn
          (using (conn :- NetworkConnection)
            (unwind-protect
              (connection-shutdown! conn)
              (when setup.opened?
                (set! setup.opened? #f)
                (try (self.monitor.on-close-connection conn.this)
                     (catch (e)
                       (log.error "Connection close callback failed"
                                  peer: conn.candidate.peer exception: (exception->string e)))))))))
      (do-with-lock self.mutex
        ;; Clear before reservation retirement can allow a precommit fallback.
        ;; Its next cutover inherits the accepted session policy/seed unchanged.
        (when (and setup.session
                   (eq? setup.session.policy-owner setup.job.connection))
          (set! setup.session.policy-owner #f))
        (set! setup.job.connection #f)
        (when setup.reservation
          (network-retire! self.owner setup.reservation)
          (set! setup.reservation #f))
        (%cv-broadcast! self.cv)))))

(def (network-setup-closed! (setup     : NetworkSetup)
                            (candidate : Handshake))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (do-with-lock self.mutex
      (when (and setup.session (eq? setup.session.state 'pending)
                 (or candidate.committed?
                     (and setup.reservation
                          (do-with-lock self.owner.mutex
                            (using (entry (self.owner.peers.ref candidate.peer #f) :? NetworkPeer)
                              (and entry entry.commit-cutoff
                                   (eq? entry.opening setup.reservation)))))))
        (network-seal-session! setup)
        (%cv-broadcast! self.cv))))
  (network-setup-cleanup! setup))

(def (network-setup-failed! (setup   : NetworkSetup)
                            (address : Address)
                            (error   : :t))
  => :void
  (network-setup-cleanup! setup))

;; Lifetime join observes the parent terminal transition without initiating it.
;; Swallow only its exact recorded close failure, including a recorded #f.
(def (network-connection-thread (setup : NetworkSetup))
  => :void
  (using (conn setup.job.connection :- NetworkConnection)
    (try
      (connection-parent-join! conn.parent)
      (catch (e)
        (unless (do-with-lock conn.parent.mx
                  (and conn.parent.closed? (eq? e conn.parent.error)))
          (raise e))))))

;; Finish session bookkeeping after candidate cleanup, keeping the first failure
;; (even #f). Compute and return rethrow? atomically under the public mutex so
;; caller workers never read shared `session.error` unlocked.
(def (network-session-finished! (setup   : NetworkSetup)
                                (failed? : :boolean)
                                (error   : :t))
  => :boolean
  (using (self setup.network :- EnsembleNetwork)
    (do-with-lock self.mutex
      (let (session setup.session)
        (when session
          (using (session :- NetworkSession)
            (set! session.active (fx- session.active 1))
            (when (and failed? (not session.failed?)
                       (or setup.terminal? (eq? session.state 'pending)))
              (set! session.failed? #t)
              (set! session.error error))
            (when (or setup.terminal?
                      (and (eq? session.state 'pending) (fxzero? session.active)))
              (set! session.state 'failed))
            (when (and (fxzero? session.active)
                       (eq? (self.sessions.ref session.peer #f) session))
              (self.sessions.delete! session.peer))))
        (let (rethrow?
              (and failed?
                   (or setup.published?
                       (and setup.terminal? session
                            (using (session :- NetworkSession)
                              (not (eq? error session.error)))))))
          (%cv-broadcast! self.cv)
          rethrow?)))))

(def (network-outgoing-thread (setup  : NetworkSetup)
                              (addrs  : :list)
                              (start  : :integer)
                              (target : :integer))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (let ((failed? #f) (failure #f) (rethrow? #f))
      (try
        (unwind-protect
          (begin
            (unless (network-allow-connection? self setup.session.peer DIRECTION-OUT)
              (raise-io-error network-connect! "Connection admission refused" setup.session.peer))
            (unless (connector-connect! (ConnectorMonitor setup) self.context self.tls
                                        self.owner.host setup.session.peer addrs setup.session.credentials
                                        start setup.session.deadline target adaptive?: (zero? target)
                                        config: self.config
                                        limits: self.owner.limits.connection-limits)
              (raise-io-error network-connect! "Connection handshake rejected" setup.session.peer)))
          (begin
            (connector-close-credentials! setup.session.credentials)
            (do-with-lock self.mutex
              (network-finish-outgoing! self.owner setup.session.work)
              (%cv-broadcast! self.cv))))
        (network-connection-thread setup)
        (catch (e) (set! failed? #t) (set! failure e))
        (finally
          (unwind-protect
            (network-setup-cleanup! setup)
            (set! rethrow? (network-session-finished! setup failed? failure)))))
      (when rethrow?
        (raise failure)))))

(def (network-incoming-thread (setup    : NetworkSetup)
                              (socket   : StreamSocket)
                              (start    : :integer)
                              (deadline : :integer))
  => :void
  (using (self setup.network :- EnsembleNetwork)
    (let ((handed? #f) (failed? #f) (failure #f) (rethrow? #f))
      (try
        (unless (fx= (socket.domain) AF_UNIX)
          (set! socket (ssl-server-upgrade socket self.tls timeout: (IOTimeout (seconds->time deadline))))
          (network-setup-attach! setup socket))
        (using (candidate (make-handshake socket self.context self.owner.host #f DIRECTION-IN
                                          start deadline 0 config: self.config
                                          limits: self.owner.limits.connection-limits)
                          :- Handshake)
          (unless (run-handshake! candidate (HandshakeMonitor setup))
            (raise-io-error network "Incoming handshake rejected" candidate.reason))
          (set! handed? #t))
        (network-connection-thread setup)
        (catch (e) (set! failed? #t) (set! failure e))
        (finally
          (unwind-protect
            (unless handed? (ignore-errors (socket.close)))
            (unwind-protect
              (network-setup-cleanup! setup)
              (set! rethrow? (network-session-finished! setup failed? failure))))))
      (when rethrow?
        (raise failure)))))

(implement HandshakeMonitor NetworkSetup
  (connected! __network-setup-connected!)
  (identified! __network-setup-identified!)
  (admit! __network-setup-admit!)
  (open! __network-setup-open!)
  (complete! __network-setup-complete!)
  (closed! __network-setup-closed!))

(implement ConnectorMonitor NetworkSetup
  (connecting! __network-setup-connecting!)
  (attach! __network-setup-attach!)
  (failed! __network-setup-failed!))
