;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Renewable authorization state, protected quota slots, and work selection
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
        ./scheduler
        ./parent
        ./lease)
(export #t)

;;; Renewable authorization: parent-serialized protocol and existing transport

;; Called under parent mx. Protect capacity atomically, without revoking an
;; existing borrow or increasing the configured aggregate limits.
(def (connection-protect-renewal-locked! (self : NetworkConnection))
  => :boolean
  (using (scheduler self.parent.scheduler :- ConnectionScheduler)
    (or scheduler.protected?
        (and (>= scheduler.limits.pending-control-frames 4)
             (>= scheduler.limits.pending-control-bytes (renewal-protected-bytes scheduler.limits))
             (<= scheduler.control-frames (fx- scheduler.limits.pending-control-frames 4))
             (<= scheduler.control-bytes (- scheduler.limits.pending-control-bytes
                                            (renewal-protected-bytes scheduler.limits)))
             (begin (set! scheduler.protected? #t) #t)))))

(def (connection-protect-renewal! (self : NetworkConnection))
  => :void
  (try
    (with-stream-io-lock self.parent.mx
      (connection-parent-check-live! self.parent)
      (unless (connection-protect-renewal-locked! self)
        (raise-io-error connection-protect-renewal! "Renewal protection capacity unavailable")))
    (catch (failure)
      (when (with-stream-io-lock self.parent.mx self.parent.closed?)
        (connection-parent-close! self.parent failure))
      (raise failure))))

(def (connection-enable-renewable! (self :  NetworkConnection)
                                   (seed :? Token := #f))
  => :void
  (when (and seed (not (token-chain-acyclic? seed)))
    (raise-bad-argument connection-enable-renewable! "acyclic seed token chain" seed))
  (try
    (with-stream-io-lock self.parent.mx
      (connection-parent-check-live! self.parent)
      (unless (connection-protect-renewal-locked! self)
        (raise-io-error connection-enable-renewable! "Renewal protection capacity unavailable"))
      (set! self.renewal.automatic? #t)
      (when seed (set! self.renewal.seed seed))
      (stream-wake-signal! self.parent.wake))
    (catch (failure)
      (when (with-stream-io-lock self.parent.mx self.parent.closed?)
        (connection-parent-close! self.parent failure))
      (raise failure))))

;; Finite callers own their waiting record, not the shared round/encoder. The
;; Network calls outside its mutex. A timed-out waiter cannot revoke other callers.
(def (connection-request-renewal! (self     :  NetworkConnection)
                                  (required :  :integer)
                                  (deadline :  :integer)
                                  (auth     :? Token := #f))
  => :void
  (when (and auth (not (token-chain-acyclic? auth)))
    (raise-bad-argument connection-request-renewal! "acyclic authorization token chain" auth))
  (using (request (RenewalRequest target: required deadline: deadline auth: auth scope: self.renewal)
                  :- RenewalRequest)
    (try
      (with-stream-io-lock self.parent.mx
        (connection-parent-check-live! self.parent)
        (unless self.ready?
          (raise-io-closed connection-request-renewal! "Connection is not established"))
        (when (> required self.parent.expire)
          (unless (connection-protect-renewal-locked! self)
            (raise-io-error connection-request-renewal! "Renewal protection capacity unavailable"))
          (when (or (and self.renewal.operation self.renewal.operation.finished?)
                    (and self.renewal.wire-request
                         (not self.renewal.wire-request.settled?)
                         (memq self.renewal.wire-request.state '(succeeded failed))))
            (%call-conn-op &%ConnectionOps-renewal-settle! self self.renewal))
          (set! self.renewal.request-order (+ self.renewal.request-order 1))
          (set! request.order self.renewal.request-order)
          (set! self.renewal.requests (cons request self.renewal.requests))
          (when self.renewal.operation
            (renewal-add-parent! self.renewal.operation auth))
          (stream-wake-signal! self.parent.wake)
          (let loop ()
            (connection-parent-check-live! self.parent)
            (case request.state
              ((succeeded) (void))
              ((failed)
               (raise request.error))
              (else
               (when (>= (current-time-seconds) deadline)
                 (set! request.state 'failed)
                 (set! request.error (Timeout "Renewal request timed out" where: 'connection-request-renewal!
                                              irritants: [required]))
                 (raise request.error))
               (%cv-wait-relock! self.parent.mx self.renewal-cv
                                 (seconds->time (min deadline self.parent.expire)))
               (loop))))))
      (catch (failure)
        (when (with-stream-io-lock self.parent.mx self.parent.closed?)
          (connection-parent-close! self.parent failure))
        (raise failure))
      (finally
        (with-stream-io-lock self.parent.mx
          (set! self.renewal.requests (remq1 request self.renewal.requests)))))))

(def (connection-renewal-entry (self  : NetworkConnection)
                               (scope : RenewalScope))
  => (Maybe ConnectionOpening)
  (and (> scope.id 0)
       (find (lambda ((entry :- ConnectionOpening)) (= entry.id scope.id)) self.openings)))

;; Parent lease is checked separately. No class predicate can establish liveness
;; of a nullable IO: branch on the actual live entry before accessing it. Graceful
;; retirement stops new work, not a transaction already owned by this scope.
(def (connection-renewal-expire (self      : NetworkConnection)
                                (scope     : RenewalScope)
                                (existing? : :boolean := #f))
  => :integer
  (if (zero? scope.id)
    (or self.parent.expire self.candidate.expire)
    (let (entry (connection-renewal-entry self scope))
      (if entry
        (using (entry :- ConnectionOpening)
          (if (and entry.io (not entry.cancelled?) (or existing? (not entry.done?)))
            (let-values (((aborted? active) (stream-io-status entry.io)))
              (if (and (not aborted?) (or active existing?)) entry.io.expire 0))
            0))
        0))))

(def (connection-renewal-scopes (self : NetworkConnection))
  => :list
  (cons self.renewal
        (map cdr
             (list-sort (lambda (a
                                 b)
                          (< (car a) (car b)))
                        (filter-map (lambda ((entry :- ConnectionOpening))
                                      (and entry.renewal
                                           (cons (if entry.io entry.io.expire 0) entry.renewal))) self.openings)))))

(def (connection-renewal-workers (self : NetworkConnection))
  => :list
  (foldl (lambda ((scope :- RenewalScope)
                  result)
           (foldl (lambda ((round :- RenewalRound)
                           result)
                    (if round.worker (cons round.worker result) result)) result scope.owned))
         [] (connection-renewal-scopes self)))

(def (connection-work-network (work : ConnectionWork))
  => NetworkConnection
  (using (parent work.owner.parent :? ConnectionParent)
    (if parent
      (or parent.connection
          (raise-context-error connection-work-network "Renewal work has no connection"))
      (raise-context-error connection-work-network "Renewal work has no parent"))))

;; Round/control owners are explicit fields on scheduler work. This helper never
;; writes a socket, and its caller holds parent mx through admission/publication.
(def (connection-renewal-send! (self       :  NetworkConnection)
                               (round      :? RenewalRound)
                               (request    :? RenewalRequest)
                               (type       :  :fixnum)
                               (id         :  :integer)
                               (fields     :  :list)
                               (mandatory? :  :boolean := #t))
  => ConnectionWork
  (using (scheduler self.parent.scheduler :- ConnectionScheduler)
    (let* ((size (frame-payload-size type fields scheduler.limits))
           (protected? (and (renewal-connection-frame? type) scheduler.protected?))
           (work (connection-control-reserve! scheduler type id size mandatory? #t protected?)))
      (unless work
        (raise-io-error connection-renewal-send! "Renewal control capacity unavailable"))
      (using (work :- ConnectionWork)
        ;; Reservation precedes owner-list allocation; retain local cleanup until
        ;; publication completes so a failed attachment cannot strand a FIFO head.
        (let (fill-owned? #f)
          (try
            (set! work.renewal round)
            (set! work.request request)
            (when round (set! round.controls (cons work round.controls)))
            (when request (set! request.control work))
            (set! fill-owned? #t)
            (connection-control-fill! work fields)
            (set! fill-owned? #f)
            (stream-wake-signal! self.parent.wake)
            work
            (catch (failure)
              (if fill-owned?
                ;; Fill already attempted cancellation on codec failure. A still
                ;; owned reservation means cleanup failed: close, never retry it.
                (unless (or (eq? work.state 'released) scheduler.closed?)
                  (set! scheduler.error failure)
                  (set! scheduler.closed? #t))
                (try
                  (connection-control-cancel! work)
                  (catch (cleanup)
                    ;; Failed cancellation may leave an unpublished reservation
                    ;; in the FIFO; socket-first close retains its ownership.
                    (unless scheduler.closed?
                      (set! scheduler.error cleanup)
                      (set! scheduler.closed? #t))
                    (raise cleanup))))
              (raise failure))))))))

(def (connection-renewal-request-select! (work : ConnectionWork))
  => :boolean
  (using (request work.request :- RenewalRequest)
    (cond
     ((fx= work.type frame-renew-result) #t)
     ((or (not (eq? request.state 'pending)) (>= (current-time-seconds) request.deadline))
      (set! request.state 'failed)
      (set! request.error (Timeout "Renewal request timed out" where: 'connection-renewal-request-select!))
      #f)
     (else (set! request.state 'sent) #t))))

;; Caller supplies parent serialization. Protocol retirement does not return
;; staging/in-flight ownership; reaping waits for the actual worker and controls.
(def (connection-renewal-fail! (self    : NetworkConnection)
                               (round   : RenewalRound)
                               (failure : :t)
                               (reason  : :fixnum)
                               (notify? : :boolean := #t))
  => :void
  (unless round.retired?
    (set! round.failed? #t)
    (set! round.error failure)
    (set! round.reason reason)
    (set! round.retired? #t)
    (set! round.phase 'failed)
    (when (eq? round.scope.active round) (set! round.scope.active #f))
    (for-each
      (lambda ((work :- ConnectionWork))
        (unless (eq? work.state 'staging) (connection-control-cancel! work)))
      round.controls)
    (cond
     (round.committed?
      (if (zero? round.scope.id)
        (unless self.parent.scheduler.closed?
          (set! self.parent.scheduler.error failure)
          (set! self.parent.scheduler.closed? #t))
        (let (entry (connection-renewal-entry self round.scope))
          (when entry (connection-opening-cancel! entry failure reason #t)))))
     ((and notify? round.visible? (not self.parent.scheduler.closed?))
      (connection-renewal-send! self round #f
                                (if (zero? round.scope.id) frame-renew-abort frame-stream-renew-abort)
                                round.scope.id [round.id reason])))
    (when round.operation
      (set! round.operation.error failure)
      (set! round.operation.reason reason)
      (set! round.operation.retry?
        (and round.coordinator? (not round.committed?) round.peer-failure?
             (or (fx= reason reason-auth-failed) (fx= reason reason-lifetime))))
      (set! round.operation.finished? (not round.operation.retry?)))
    (%cv-broadcast! round.cv)
    (%cv-broadcast! self.renewal-cv)
    (stream-wake-signal! self.parent.wake)))

(def (connection-renewal-live? (self  : NetworkConnection)
                               (round : RenewalRound))
  => :boolean
  (connection-parent-check-live! self.parent)
  (unless round.retired?
    (let (expire (connection-renewal-expire self round.scope #t))
      ;; Looking up stream life can wait for directional locks. Observe the cutoff
      ;; afterward; ordinary stream retirement is a handled transition, not bad wire.
      (connection-parent-check-live! self.parent)
      (when (or (>= (current-time-seconds) round.deadline) (>= (current-time-seconds) expire))
        (connection-renewal-fail! self round
                                  (Timeout "Renewal operation expired" where: 'connection-renewal-live?) reason-timeout))))
  (connection-parent-check-live! self.parent)
  (not round.retired?))

;; Worker checks may throw to unwind preparation. Reader installation uses the
;; boolean observer, never a blanket catch that hides genuine protocol errors.
(def (connection-renewal-check! (self  : NetworkConnection)
                                (round : RenewalRound))
  => :void
  (unless (connection-renewal-live? self round)
    (if round.failed?
      (raise round.error)
      (raise-io-closed connection-renewal-check! "Renewal round has completed"))))

;; No callbacks or crypto under publication locks. The receiving stream lock gate
;; must recheck the parent lease after waiting; it cannot resurrect expired state.
(def (connection-renewal-install! (self  : NetworkConnection)
                                  (round : RenewalRound))
  => :boolean
  (and (connection-renewal-live? self round)
       (let (now (current-time-seconds))
         (unless (and (> round.expire round.old-expire) (>= round.expire round.target)
                      (> round.expire now) (>= round.expire round.headroom))
           (raise-io-error connection-renewal-install! "Invalid renewal installation lifetime"))
         (if (zero? round.scope.id)
           (begin
             (set! self.parent.expire round.expire)
             (set! round.installed? #t)
             (for-each
               (lambda ((entry :- ConnectionOpening))
                 (when entry.renewal (set! entry.renewal.desired round.expire))
                 (%cv-broadcast! entry.cv))
               self.openings)
             #t)
           (let (entry (connection-renewal-entry self round.scope))
             (and entry
                  (using (entry :- ConnectionOpening)
                    (and entry.io (not entry.cancelled?)
                         (with-stream-io-lock entry.io.input-mx
                           (with-stream-io-lock entry.io.output-mx
                             (connection-parent-check-live! self.parent)
                             (and (not round.retired?) (< (current-time-seconds) round.deadline)
                                  (stream-io-install-lease-locked! entry.io round.expire round.committed?)
                                  (begin (set! round.installed? #t) #t))))))))))))

(def (connection-renewal-complete! (self  : NetworkConnection)
                                   (round : RenewalRound))
  => :void
  (set! round.retired? #t)
  (set! round.phase 'complete)
  (when (eq? round.scope.active round) (set! round.scope.active #f))
  (when round.operation (set! round.operation.finished? #t))
  (%cv-broadcast! round.cv)
  (%cv-broadcast! self.renewal-cv)
  (stream-wake-signal! self.parent.wake))

(def (connection-renewal-select! (work : ConnectionWork))
  => :boolean
  (using ((self (connection-work-network work) :- NetworkConnection)
          (round work.renewal :- RenewalRound))
    (cond
     ((renewal-abort? work.type) #t)
     (round.retired? #f)
     (else
      (and (connection-renewal-live? self round)
           (begin
             (case (ConnectionWork-type work)
               ((#x22 #x30) (set! round.phase 'offered) (set! round.visible? #t))
               ((#x23 #x31) (set! round.phase 'auth-sent))
               ((#x24 #x32) (set! round.phase 'commit-sent) (set! round.committed? #t))
               ((#x25 #x33) (set! round.phase 'ack-sent)))
             #t))))))

(def (connection-renewal-released! (work : ConnectionWork))
  => :void
  (using (round work.renewal :- RenewalRound)
    (when (and (not round.retired?) (or (fx= work.type frame-renew-ack) (fx= work.type frame-stream-renew-ack)))
      (let (self (connection-work-network work))
        (when (connection-renewal-live? self round)
          (connection-renewal-complete! self round))))))

;; Fixed operation choice ordering stays local; the peer only sees opaque grants.
(def (connection-renewal-operation (self      :  NetworkConnection)
                                   (scope     :  RenewalScope)
                                   (target    :  :integer)
                                   (deadline  :  :integer)
                                   (adaptive? :  :boolean)
                                   (request   :? RenewalRequest := #f))
  => RenewalOperation
  (using (operation (RenewalOperation target: target deadline: deadline adaptive?: adaptive? request: request
                                      provide?: (or adaptive? (not (and request request.auth)))) :- RenewalOperation)
    (when request (renewal-add-parent! operation request.auth))
    (renewal-add-parent! operation scope.seed)
    (for-each (lambda ((q :- RenewalRequest)) (renewal-add-parent! operation q.auth)) scope.requests)
    operation))

(def (connection-renewal-slot? (self  : NetworkConnection)
                               (scope : RenewalScope))
  => :boolean
  (and (null? scope.owned)
       (using (scheduler self.parent.scheduler :- ConnectionScheduler)
         (let* ((protected? (zero? scope.id))
                (used (if protected? scheduler.renewal-frames (fx- scheduler.control-frames scheduler.renewal-frames)))
                (limit (if protected? 4 (fx- scheduler.limits.pending-control-frames (if scheduler.protected? 4 0))))
                (minimum (if scope.coordinator? (if protected? 29 28) (if protected? 16 12)))
                (allowance (if (and (not scope.coordinator?) (not protected?)) minimum scheduler.control-limit)))
           (and (< used limit) (>= scheduler.control-limit minimum)
                ;; No token has been serialized yet. Admit a full per-frame
                ;; allowance, not a tiny currently free prefix that would turn
                ;; transient contention into a failed automatic credential round.
                (>= (connection-control-available scheduler protected?) (+ frame-header-size allowance)))))
       (or (zero? scope.id)
           (< (foldl
                (lambda ((entry :- ConnectionOpening)
                         n)
                  (if (and entry.renewal (eq? entry.renewal.coordinator? scope.coordinator?))
                    (+ n (length entry.renewal.owned)) n)) 0 self.openings)
              self.parent.scheduler.limits.renewing-streams))))

;; Caller has already observed/allocated the correlation ID and owns a worker slot.
(def (connection-renewal-start! (self  : NetworkConnection)
                                (round : RenewalRound))
  => :void
  ;; Stage capacity is part of admission, before consuming the automatic attempt
  ;; or starting credential work. A stalled ordinary encoder leaves wanted work
  ;; pending rather than turning temporary pressure into a terminal attempt.
  (try
    (unless (and (not round.coordinator?) (> round.scope.id 0))
      (let* ((scheduler self.parent.scheduler)
             (protected? (zero? round.scope.id))
             (type (if round.coordinator?
                     (if protected? frame-renew-offer frame-stream-renew-offer) frame-renew-auth))
             (allowance (min (ConnectionScheduler-control-limit scheduler)
                             (- (connection-control-available scheduler protected?) frame-header-size)))
             (work (connection-control-reserve! scheduler type round.scope.id allowance #f #f protected?)))
        (unless work
          (raise-io-error connection-renewal-start! "Renewal staging admission failed"))
        (using (work :- ConnectionWork) (set! work.renewal round))
        (set! round.staging-work work)
        (set! round.controls (cons work round.controls))))
    (set! round.scope.active round)
    (set! round.scope.owned (cons round round.scope.owned))
    (set! round.worker (spawn-network-thread 'connection-renewal-round (cut (&%ConnectionOps-renewal-thread (%connection-ops)) self round)))
    (catch (failure)
      (when round.staging-work (connection-control-cancel! round.staging-work))
      (set! round.worker-done? #t)
      (connection-renewal-fail! self round failure reason-internal))))

;; One bounded input descriptor may wait for local ACK release. Deferred OFFERs
;; retain their original deadline and correlation, never a preparation worker.
(def (connection-renewal-new-offer! (self   : NetworkConnection)
                                    (scope  : RenewalScope)
                                    (id     : :integer)
                                    (fields : :vector))
  => :void
  (let* ((now (current-time-seconds))
         (target (##vector-ref fields 1))
         (deadline (min (##vector-ref fields 2) (operation-deadline now self.config.renewal-timeout)))
         (adaptive? (and (zero? scope.id) (fx= (##vector-ref fields 4) lease-mode-adaptive)))
         (old (connection-renewal-expire self scope)))
    (unless (> target 0)
      (raise-io-error connection-renewal-new-offer! "Zero renewal target"))
    (using (round (RenewalRound scope: scope id: id target: target deadline: deadline
                                headroom: (auth-headroom now self.config.renewal-timeout)
                                old-expire: old adaptive?: adaptive? coordinator?: #f
                                visible?: #t peer-fields: fields) :- RenewalRound)
      (cond
       (scope.deferred
        (raise-io-error connection-renewal-new-offer! "Overlapping deferred renewal offers"))
       ((or (>= now deadline) (>= now old))
        (connection-renewal-fail! self round (Timeout "Expired renewal offer" where: 'connection-renewal-new-offer!)
                                  reason-timeout))
       ((or (< old round.headroom) (< self.parent.expire round.headroom))
        (connection-renewal-fail! self round (Closed "Insufficient renewal headroom" where: 'connection-renewal-new-offer!)
                                  reason-headroom))
       ((and scope.active (eq? scope.active.phase 'ack-sent))
        (set! round.phase 'deferred)
        (set! scope.deferred round))
       (scope.active
        (raise-io-error connection-renewal-new-offer! "Overlapping renewal offers"))
       ((or (not (connection-protect-renewal-locked! self)) (not (connection-renewal-slot? self scope)))
        (connection-renewal-fail! self round (Closed "Renewal capacity unavailable" where: 'connection-renewal-new-offer!)
                                  reason-limit))
       (else
        (set! round.operation
          (connection-renewal-operation self scope target deadline adaptive? scope.wire-request))
        (set! scope.operation round.operation)
        (connection-renewal-start! self round))))))
