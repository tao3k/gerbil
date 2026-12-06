;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Accepted-stream parent and fixed transport lifetime
(import
        :std/error
        :std/interface
        :std/io/interface
        :std/iter
        :std/net/address
        :std/number/misc
        :std/struct/queue
        :std/sync/mutex-guard
        :std/time/time
        :std/time/timeout
        :std/vector/u8vector
        ../../ucan/interface
        ../interface
        ../auth
        ../handshake
        ../log
        ../config
        ../wire
        ../renewal
        ../thread
        ../stream
        ./types
        ./scheduler)
(export #t)

(def (make-connection-parent (limits       : ConnectionLimits)
                             (peer-data    : :integer)
                             (peer-control : :integer))
  => ConnectionParent
  (using (self (ConnectionParent scheduler: (make-connection-scheduler limits peer-data peer-control))
               :- ConnectionParent)
    ;; Set the private cleanup owner before the service can reserve any control.
    (set! self.scheduler.parent-owned? #t)
    (set! self.scheduler.parent self)
    (with-stream-io-lock self.mx
      (set! self.worker (spawn-network-thread 'connection-parent-service
                         (lambda () (connection-parent-service-thread self)))))
    self))

;; Trusted establishment handoff, not authentication: caller has completed CONFIRM
;; and stopped ALL handshake IO/ownership, including ownership of any pre-TLS view.
;; Consume a separately owned socket even on rejection. Configure it before taking
;; parent locks; no worker may use it until this call succeeds. Retain the view and
;; fixed expire after close, both for one-time attachment and idempotent close retry.
;; expire is deliberately :t so malformed metadata also reaches socket cleanup.
(def (connection-parent-attach! (self   : ConnectionParent)
                                (socket : StreamSocket)
                                (expire : :t))
  => :void
  (let (attached? #f)
    (try
      (unless (uint64? expire)
        (raise-io-error connection-parent-attach! "Invalid connection expiration" expire))
      (socket.set-input-timeout! !NoTimeout)
      (socket.set-output-timeout! !NoTimeout)
      (with-stream-io-lock self.mx
        (with-stream-io-lock self.wake.mx
          (connection-parent-check-live! self)
          (when self.socket
            (raise-io-error connection-parent-attach! "Transport already attached"))
          (unless (> expire (current-time-seconds))
            (raise-io-closed connection-parent-attach! "Connection authorization expired"))
          (set! self.socket socket)
          (set! self.expire expire)
          (set! attached? #t)
          (stream-wake-signal-locked! self.wake #t)))
      (catch (failure)
        (try
          (unless attached? (connection-transport-close! socket))
          (finally
            (when (or attached? (with-stream-io-lock self.mx self.closed?))
              (connection-parent-close! self failure))))
        (raise failure)))))

;; Caller holds mx. Expiry closes admission atomically, without stream cleanup or
;; socket IO under the lock. The enclosing boundary closes the socket after unwind.
;; Fatal paths publish scheduler.error with closed? under mx BEFORE unwinding.
;; closed?, not error truthiness, distinguishes a failure (which may be #f).
;; expired? carries an authoritative stream-lock observation across lock release;
;; even a backwards clock adjustment must not undo that observed expiration.
;; An unattached parent remains useful for standalone accepted-IO scheduling.
(def (connection-parent-check-live! (self     : ConnectionParent)
                                    (expired? : :boolean := #f))
  => :void
  (when (and (not self.closed?)
             (or self.scheduler.closed? expired?
                 (and self.expire (>= (current-time-seconds) self.expire))))
    (set! self.error (if self.scheduler.closed?
                         self.scheduler.error
                         (Closed "Connection authorization expired"
                                 where: 'connection-parent-check-live!)))
    (set! self.closed? #t)
    (set! self.scheduler.error self.error)
    (set! self.scheduler.closed? #t))
  (when self.closed? (raise self.error)))

;; Register an already accepted IO exactly once. Hold BOTH stream locks so neither
;; direction can see a partial attachment. Acquire the leaf before publication;
;; rejection/interrupted acquisition leaves the IO untouched, including IO owned
;; by another parent. No blocking operation follows the enqueue/attachment pair.
(def (connection-parent-register! (self : ConnectionParent)
                                  (id   : :integer)
                                  (io   : StreamIO))
  => :void
  (try
    (with-stream-io-lock self.mx
      (when self.started?
        (raise-io-error connection-parent-register! "Accepted setup is already sealed" id))
      (with-stream-io-lock io.input-mx
        (with-stream-io-lock io.output-mx
          (when io.wake
            (raise-io-error connection-parent-register! "Stream already attached" id))
          (with-stream-io-lock self.wake.mx
            (connection-parent-check-live! self)
            (connection-scheduler-register! self.scheduler id io)
            (set! io.wake self.wake)
            (stream-wake-signal-locked! self.wake #t)))))
    (catch (failure)
      ;; Ordinary registry rejection still leaves a healthy parent and IO alone.
      (when (with-stream-io-lock self.mx self.closed?)
        (connection-parent-close! self failure))
      (raise failure))))

;; The bounded registry is not mutated during iteration. Ordinary sweeps are O(N)
;; observations/admissions via entries; cancellation can additionally traverse the
;; bounded control queue. Retirement is explicit, not an implicit protocol-ID policy.
(def (connection-parent-service-thread (self : ConnectionParent))
  => :void
  (try
    (let loop ((deadline #f))
      (stream-wake-take! self.wake #t deadline)
      (let ((conn (with-stream-io-lock self.mx self.connection)))
        (when conn (%call-conn-op &%ConnectionOps-renewal-reap! conn)))
      (let ((next #f) (closed? #f) (conn #f))
        (with-stream-io-lock self.mx
          (set! closed? self.scheduler.closed?)
          (set! conn self.connection)
          (unless closed?
            (connection-parent-check-live! self)
            (set! next (and self.expire (seconds->time self.expire)))
            (when conn
              (set! next (%call-conn-op &%ConnectionOps-service-openings! conn next))
              (set! next (%call-conn-op &%ConnectionOps-renewal-service! conn next)))
            (for (entry (in-queue self.scheduler.streams))
              (using (entry :- ConnectionStream)
                (let-values (((aborted? active) (stream-io-status entry.io)))
                  (connection-parent-check-live! self)
                  (if aborted?
                    (unless entry.reset?
                      (connection-stream-reset! self.scheduler entry reason-closed #t))
                    (begin
                      (connection-stream-control! self.scheduler entry #t)
                      (connection-stream-control! self.scheduler entry #f)))
                  (when (and active (or (not next) (< (time->seconds active) (time->seconds next))))
                    (set! next active)))))
            (connection-parent-check-live! self)
            ;; Output may have consumed its own wake before these admissions.
            (stream-wake-signal! self.wake #f)))
        ;; Service may cancel the last stale credit/FIN retaining a completed
        ;; opening. Reap after that scan rather than wait for unrelated traffic.
        (when conn (%call-conn-op &%ConnectionOps-reap-openings! conn))
        (unless closed? (loop next))))
    (catch (failure)
      (connection-parent-close! self failure)
      (raise failure))))

;; Blocking single-consumer selection. Clear output readiness before each scan;
;; service cannot consume this bit, nor can output consume the timer's bit.
(def (connection-parent-next! (self : ConnectionParent))
  => ConnectionWork
  (let (work #f)
    (try
      (let loop ((wait? #f))
        (stream-wake-take! self.wake #f #f wait?)
        (with-stream-io-lock self.mx
          (connection-parent-check-live! self)
          (let (borrowed self.scheduler.in-flight)
            (try
              (set! work (connection-scheduler-next! self.scheduler))
              (finally
                ;; A raising selection can retain provisional DATA or promoted FIN/
                ;; credit. Never claim a work item already borrowed by the consumer.
                (unless borrowed (set! work self.scheduler.in-flight)))))
          ;; Selection can wait for stream locks. Do not hand newly selected work
          ;; to the consumer if the lease expired during that wait.
          (connection-parent-check-live! self))
        (or work (loop #t)))
      (catch (failure)
        (try
          (connection-parent-close! self failure)
          (finally
            ;; Only this call's untransferred work, NEVER an earlier consumer borrow.
            (when work (connection-parent-release-owned! self work))))
        (raise failure)))))

;; The caller has already attempted socket-first close/abort and ended the borrow.
;; Never re-enter close or retry a failed release. Notify outside the release lock.
(def (connection-parent-release-owned! (self : ConnectionParent)
                                       (work : ConnectionWork))
  => :void
  (try
    (with-stream-io-lock self.mx
      (connection-work-release! work))
    (finally (stream-wake-signal! self.wake))))

;; Call only after the real output borrow ends, including on shutdown. Failure
;; closes the socket before abort/release; cleanup remains mandatory on every path.
(def (connection-parent-release! (self : ConnectionParent)
                                 (work : ConnectionWork))
  => :void
  (when
      (try
        (with-stream-io-lock self.mx
          (unless self.closed? (connection-parent-check-live! self))
          (if self.closed?
              #t
              (begin
                (connection-parent-check-live! self (not (connection-work-release! work self.expire)))
                (stream-wake-signal! self.wake)
                #f)))
        (catch (failure)
          ;; Mandatory cleanup after any failed operation, not an operation retry.
          (try
            (connection-parent-close! self failure)
            (finally (connection-parent-release-owned! self work)))
          (raise failure)))
    ;; Outside the operation catch: a close that rethrows must not be closed again.
    (try
      (connection-parent-close! self)
      (finally (connection-parent-release-owned! self work)))))

;; A remote RESET must use send? = #f here, not abort the IO first outside mx.
(def (connection-parent-reset! (self   : ConnectionParent)
                               (id     : :integer)
                               (reason : :integer)
                               (send?  : :boolean := #t))
  => (Maybe ConnectionWork)
  (try
    (with-stream-io-lock self.mx
      (connection-parent-check-live! self)
      (let (work (connection-scheduler-reset! self.scheduler id reason send?))
        (connection-parent-check-live! self)
        work))
    (catch (failure)
      (connection-parent-close! self failure)
      (raise failure))))

;; Retains the one-time attachment; an IO cannot be recycled into another parent.
(def (connection-parent-remove! (self : ConnectionParent)
                                (id   : :integer))
  => :void
  (with-stream-io-lock self.mx
    (unless self.closed?
      (let (entry (connection-scheduler-find self.scheduler id))
        (when entry
          (using (entry :- ConnectionStream)
            (let-values (((aborted? active) (stream-io-status entry.io)))
              ;; Require a terminal snapshot, not merely the absence of an abort:
              ;; active IO could abort before the raw scheduler's retirement check.
              (when active
                (raise-io-error connection-parent-remove! "Stream not retired" id))
              (when (and aborted? (not entry.reset?))
                (raise-io-error connection-parent-remove! "Stream RESET pending service" id)))))))
    (connection-scheduler-remove! self.scheduler id)))

;; Stop admission, then close the retained native view OUTSIDE every parent/stream/
;; wake lock, BEFORE wake/abort cleanup can block or raise. Native close is idempotent
;; (including TLS native-state release), so concurrent/repeated close has one owner.
;; NEVER release an external borrow or join here. Each cleanup phase is attempted once.
(def (connection-parent-close! (self    : ConnectionParent)
                               (failure : :t := (Closed "Connection parent closed" where: 'connection-parent-close!)))
  => :void
  (let ((sock #f))
    (try
      (with-stream-io-lock self.mx
        ;; Failure values need not be truthy or even exception objects.
        ;; A fatal scheduler transition already won over this explicit close.
        (unless self.closed?
          (set! self.error (if self.scheduler.closed? self.scheduler.error failure))
          (set! self.closed? #t))
        (set! self.scheduler.error self.error)
        (set! self.scheduler.closed? #t)
        (set! sock self.socket)
        (void))
      (finally
        ;; Preserve socket-before-abort ordering even when native close or wake fails.
        (try
          (when sock (connection-transport-close! (:- sock StreamSocket)))
          (finally
            (try
              (stream-wake-signal! self.wake)
              (finally
                (with-stream-io-lock self.mx
                  (connection-scheduler-close! self.scheduler)
                  (when self.connection
                    (for-each
                      (lambda ((opening :- ConnectionOpening))
                        (%call-conn-op &%ConnectionOps-opening-cancel! opening self.error reason-closed #f))
                      self.connection.openings)
                    (%call-conn-op &%ConnectionOps-renewal-close! self.connection self.error)))))))))))

;; The retained high-level view owns native close; never close a raw pre-TLS alias.
(def (connection-transport-close! (socket : StreamSocket))
  => :void
  (socket.close))

;; Join every published worker even if an earlier worker failed. Capture relative
;; timeout once for the entire join, and skip the caller rather than self-joining.
;; Snapshot under mx so partial startup cannot hide an already started worker.
;; The same deadline bounds snapshot acquisition; either wait raises Timeout when
;; no explicit timeout value was supplied. Caller cancellation remains unchanged.
;; Call outside all parent/stream/wake locks, normally after close!.
(def (connection-parent-join! (self          : ConnectionParent)
                              (timeout       : :t := absent-obj)
                              (timeout-value : :t := absent-obj))
  => :t
  (let* ((deadline (if (real? timeout)
                     (seconds->time (+ (##current-time-point) timeout))
                     timeout))
         (workers
          (with-owned-mutex-timed self.mx deadline
            [self.worker self.reader-worker self.writer-worker]))
         (marker (box #f)) (failed? #f) (failure #f))
    (if (not workers)
      (if (eq? timeout-value absent-obj)
        (raise-timeout connection-parent-join! "Worker snapshot timed out" timeout)
        timeout-value)
      (let loop ((rest workers))
        (if (null? rest)
          (if failed? (raise failure) (void))
          (let (worker (car rest))
            (if (or (not worker) (eq? worker (current-thread)))
              (loop (cdr rest))
              (let (result
                    (try
                      (thread-join! worker deadline
                                    (if (eq? timeout-value absent-obj) absent-obj marker))
                      ;; Only this wrapper proves the worker terminated. A join
                      ;; timeout or other join-operation failure is NOT
                      ;; worker completion and must escape without being hidden.
                      (catch (uncaught-exception? e)
                        (unless failed?
                          (set! failed? #t)
                          (set! failure (uncaught-exception-reason e))))
                      (catch (join-timeout-exception? e)
                        (raise-timeout connection-parent-join! "Thread join timed out" worker timeout))))
                ;; Marked workers return failures after unwinding. Inspect the
                ;; result here, not a catch-all around join: a worker may itself
                ;; raise Timeout, and we must still join the remaining workers.
                (when (and (NetworkThreadError? result) (not failed?))
                  (set! failed? #t)
                  (set! failure (NetworkThreadError-exception result)))
                (if (eq? result marker) timeout-value (loop (cdr rest)))))))))))
