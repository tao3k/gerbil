;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public original-lease connection and bounded stream admission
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
        ./transport)
(export #t)

(defmethod {:init! NetworkConnection}
  (lambda (self
           (network   : Network)
           (monitor   : NetworkMonitor)
           (candidate : Handshake)
           (config    : NetworkConfig)
           (limits    : ConnectionLimits))
    (set! self.network network)
    (set! self.monitor monitor)
    (set! self.candidate candidate)
    (set! self.config config)
    (set! self.address (candidate.socket.address))
    (set! self.peer-address (candidate.socket.peer-address))
    (set! self.openings [])
    (set! self.renewal (RenewalScope coordinator?: candidate.initiator?))
    (set! self.renewal-cv (make-condition-variable 'connection-renewal))
    (set! self.timeout-mx (make-mutex 'connection-timeouts))
    (set! self.input-timeout config.connection-input-timeout)
    (set! self.output-timeout config.connection-output-timeout)
    ;; Complete fallible view allocation before creating the owned service thread.
    (set! self.this (Connection self))
    (set! self.parent (make-connection-parent limits candidate.output-limits.data-payload
                                              candidate.output-limits.control-payload))))

(def (make-network-connection (network   : Network)
                              (monitor   : NetworkMonitor)
                              (candidate : Handshake)
                              (config    : NetworkConfig)
                              (limits    : ConnectionLimits))
  => NetworkConnection
  (NetworkConnection network monitor candidate config limits))

;; Consume the final socket only after all handshake IO and ownership has ended.
;; Timeout serialization is separate from parent/stream locks and never used by IO.
(def (connection-activate! (self : NetworkConnection))
  => :void
  (unless (eq? self.candidate.phase 'confirmed)
    (raise-context-error connection-activate! "Connection has not completed CONFIRM"))
  (when self.candidate.adaptive? (%call-conn-op &%ConnectionOps-protect-renewal! self))
  ;; Attach and start each own their failure cleanup. Do not catch their rethrows
  ;; in the timeout-configuration boundary and replay an already attempted close.
  (connection-parent-attach! self.parent self.candidate.socket self.candidate.expire)
  (try
    (with-stream-io-lock self.timeout-mx
      (self.candidate.socket.set-input-timeout! self.input-timeout)
      (self.candidate.socket.set-output-timeout! self.output-timeout)
      (with-stream-io-lock self.parent.mx
        (connection-parent-check-live! self.parent)
        (set! self.parent.connection self)
        (set! self.ready? #t)
        ;; Wake the already-running parent service thread after publishing
        ;; self.parent.connection; under true-multicore SMP it may have run on
        ;; connection-parent-attach!'s signal before self.parent.connection was
        ;; set and parked until raw parent.expire without scheduling renewal.
        (stream-wake-signal! self.parent.wake #t)))
    (catch (failure)
      (connection-parent-close! self.parent failure)
      (raise failure)))
  (connection-parent-start! self.parent self.candidate.initiator? 0 0))

(def (network-connection-network (self : NetworkConnection))
  => Network
  self.network)

(def (network-connection-address (self : NetworkConnection))
  => Address
  self.address)

(def (network-connection-peer-address (self : NetworkConnection))
  => Address
  self.peer-address)

(def (network-connection-peer (self : NetworkConnection))
  => :string
  ;; Published connections have completed peer authentication.
  (:- self.candidate.peer :string))

(def (network-connection-expire (self : NetworkConnection))
  => :integer
  (connection-expiration self))

(def (connection-expiration (self : NetworkConnection))
  => :integer
  (with-stream-io-lock self.parent.mx
    (or self.parent.expire self.candidate.expire)))

(def (network-connection-direction (self : NetworkConnection))
  => :fixnum
  (if self.candidate.initiator? DIRECTION-OUT DIRECTION-IN))

(def (network-connection-close (self : NetworkConnection))
  => :void
  (connection-parent-close! self.parent))

(def (network-connection-set-input-timeout! (self    : NetworkConnection)
                                            (timeout : IOTimeout))
  => :void
  (connection-set-timeout! self timeout #t))

(def (network-connection-set-output-timeout! (self    : NetworkConnection)
                                             (timeout : IOTimeout))
  => :void
  (connection-set-timeout! self timeout #f))

(def (connection-set-timeout! (self    : NetworkConnection)
                              (timeout : IOTimeout)
                              (input?  : :boolean))
  => :void
  (try
    (with-stream-io-lock self.timeout-mx
      (with-stream-io-lock self.parent.mx
        (connection-parent-check-live! self.parent)
        (if input? (set! self.input-timeout timeout) (set! self.output-timeout timeout)))
      (when self.ready?
        (if input?
          (self.candidate.socket.set-input-timeout! timeout)
          (self.candidate.socket.set-output-timeout! timeout))))
    (catch (failure)
      ;; A live check can publish expiry; this operation owns socket-first cleanup.
      (connection-parent-close! self.parent failure)
      (raise failure))))

(implement Connection NetworkConnection
  (network __network-connection-network)
  (address __network-connection-address)
  (peer-address __network-connection-peer-address)
  (peer __network-connection-peer)
  (direction __network-connection-direction)
  (expire __network-connection-expire)
  (close __network-connection-close)
  (set-input-timeout! __network-connection-set-input-timeout!)
  (set-output-timeout! __network-connection-set-output-timeout!)
  (open-stream! __connection-open-stream!))

;; Admission calls hold parent mx. Slots count preparation and notification work,
;; not just accepted IO. Reaping is done outside locks before reserving locally.
(def (connection-opening-capacity? (self : NetworkConnection))
  => :boolean
  (and (fx< (length self.openings) self.parent.scheduler.limits.total-streams)
       (fx< (foldl (lambda ((entry :- ConnectionOpening)
                            (n     :- :fixnum))
                     (if entry.pending? (fx1+ n) n)) 0 self.openings)
            self.parent.scheduler.limits.pending-streams)))

(def (connection-open-stream! (self           :  NetworkConnection)
                              (protocol       :  :string)
                              (auth           :? Token := #f)
                              ttl: (ttl       :~ (? (or not positive-integer?)) := #f)
                              expire: (expire :~ (? (or not uint64?))           := #f)
                              lease: (lease   :~ (one-of #f connection) := #f))
  => Stream
  (when (and lease (or ttl expire))
    (raise-bad-argument connection-open-stream! "Lease policy excludes ttl/expire overrides"))
  (when lease (%call-conn-op &%ConnectionOps-protect-renewal! self))
  (let* ((now (current-time-seconds))
         (required (if lease (connection-expiration self)
                       (resolve-auth-expiration now self.config.stream-ttl ttl: ttl expire: expire)))
         (deadline (operation-deadline now self.config.stream-open-timeout)))
    (using (entry (ConnectionOpening owner: self direction: DIRECTION-OUT deadline: deadline
                                     protocol: protocol required: required auth: auth) :- ConnectionOpening)
      (set! entry.linked? (not (not lease)))
      (try
        (connection-reap-openings! self)
        (with-stream-io-lock self.parent.mx
          (connection-parent-check-live! self.parent)
          (unless self.ready?
            (raise-io-closed connection-open-stream! "Connection is not established"))
          (unless (connection-opening-capacity? self)
            (raise-io-error connection-open-stream! "Stream admission capacity exhausted"))
          (set! self.openings (cons entry self.openings))
          (try
            (set! entry.worker (spawn-network-thread 'connection-opening (cut connection-opening-thread entry)))
            (catch (failure)
              (set! self.openings (remq1 entry self.openings))
              (raise failure))))
        (with-stream-io-lock self.parent.mx
          (let loop ()
            (connection-opening-check! entry)
            (if entry.success?
              ;; Successful admission has installed the public stream view.
              (:- entry.stream Stream)
              (begin
                (%cv-wait-relock! self.parent.mx entry.cv
                                  (seconds->time (min deadline (connection-opening-expiration entry) self.parent.expire)))
                (loop)))))
        (catch (failure)
          (if (with-stream-io-lock self.parent.mx (or self.parent.closed? self.parent.scheduler.closed?))
            (connection-parent-close! self.parent failure)
            (try
              (with-stream-io-lock self.parent.mx
                (connection-opening-cancel! entry failure reason-cancelled #t))
              (catch (cleanup)
                (connection-parent-close! self.parent cleanup)
                (raise cleanup))))
          (raise failure))))))

;; Caller holds parent mx. Before credential selection a linked OPEN's captured
;; target is only a coverage requirement, not the renewed parent's liveness bound.
(def (connection-opening-expiration (entry : ConnectionOpening))
  => :integer
  (cond
   (entry.io entry.io.expire)
   ((> entry.expire 0) entry.expire)
   ;; Linked openings belong to an attached, established parent.
   (entry.linked? (:- entry.owner.parent.expire :integer))
   (else entry.required)))

;; Call under parent mx, including after every asynchronous result and wait.
(def (connection-opening-check! (entry : ConnectionOpening))
  => :void
  (when entry.cancelled?
    (raise entry.error))
  (connection-parent-check-live! entry.owner.parent)
  (let (now (current-time-seconds))
    (when (and entry.pending? (>= now entry.deadline))
      (raise-timeout connection-opening-check! "Stream opening timed out" entry.protocol))
    (when (>= now (connection-opening-expiration entry))
      (raise-io-closed connection-opening-check! "Stream authorization expired"))))

;; Reserve before serializing. OPEN carries id=0 until selection commits the next
;; ID in actual writer order. All other controls already have a wire-observed ID.
(def (connection-opening-control! (entry      : ConnectionOpening)
                                  (type       : :fixnum)
                                  (fields     : :list)
                                  (mandatory? : :boolean))
  => ConnectionWork
  (using (p entry.owner.parent :- ConnectionParent)
    (let* ((size (frame-payload-size type fields p.scheduler.limits))
           (work (connection-control-reserve! p.scheduler type
                                              (if (fx= type frame-open) 0 entry.id) size mandatory?)))
      (unless work
        (raise-io-error connection-opening-control! "Stream control capacity exhausted"))
      (using (work :- ConnectionWork)
        (set! work.opening entry)
        (connection-control-fill! work fields)
        (stream-wake-signal! p.wake)
        work))))

;; Cancellation marks first failure and wakes the local caller immediately, but
;; retains the reservation until the worker and all protocol ownership have ended.
(def (connection-opening-cancel! (entry   : ConnectionOpening)
                                 (failure : :t)
                                 (reason  : :fixnum)
                                 (send?   : :boolean))
  => :void
  (using (p entry.owner.parent :- ConnectionParent)
    (unless entry.cancelled?
      (set! entry.cancelled? #t)
      (set! entry.error failure)
      (set! entry.cancel-reason reason)
      (set! entry.cancel-send? send?))
    (unless send? (set! entry.cancel-send? #f))
    ;; Publication is not cleanup completion: a retry must still abort an exposed
    ;; but unregistered IO whose first lock acquisition was interrupted.
    (try
      (when entry.io (stream-io-abort! entry.io))
      (when (and entry.control (not entry.staging?))
        (connection-control-cancel! entry.control))
      (cond
       (entry.registered?
        (unless p.scheduler.closed?
          (connection-scheduler-reset! p.scheduler entry.id entry.cancel-reason entry.cancel-send?)))
       ((and entry.cancel-send? (not entry.terminal) (not p.scheduler.closed?) (> entry.id 0))
        (set! entry.terminal
          (connection-opening-control! entry
                                       (if (and (fx= entry.direction DIRECTION-IN)
                                                (not (eq? entry.phase 'accept-sent)))
                                         frame-open-reject frame-reset)
                                       [entry.cancel-reason] #t))))
      (unless entry.cancel-send?
        (when entry.terminal (connection-control-cancel! entry.terminal)))
      (finally
        (%cv-broadcast! entry.cv)
        (stream-wake-signal! p.wake)))))

;; Only this owner attaches a newly accepted IO; no public raw registration after
;; startup and no inference of OPEN order from accepted-object insertion order.
;; Return #f for terminal/expired admission observed under the actual stream locks;
;; the caller cancels locally AFTER releasing them. Connection expiry still raises.
(def (connection-opening-register! (entry : ConnectionOpening))
  => :boolean
  (or entry.registered?
      (using ((p entry.owner.parent :- ConnectionParent) (io entry.io :- StreamIO))
        (with-stream-io-lock io.input-mx
          (with-stream-io-lock io.output-mx
            (with-stream-io-lock p.wake.mx
              (connection-parent-check-live! p)
              (and (not entry.cancelled?) (not io.state.aborted?)
                   (< (current-time-seconds) entry.deadline)
                   (< (current-time-seconds) io.expire)
                   (begin
                     (when (and entry.linked? (not entry.renewal))
                       (set! entry.renewal
                         (RenewalScope id: entry.id coordinator?: (fx= entry.direction DIRECTION-OUT)
                                       automatic?: #t seed: entry.auth desired: p.expire)))
                     (connection-scheduler-register! p.scheduler entry.id io)
                     (set! io.wake p.wake)
                     (set! entry.registered? #t)
                     (stream-wake-signal-locked! p.wake #t)
                     #t))))))))

;; Selection is parent-serialized and precedes IO. ACCEPT selection may enable
;; receive dispatch because the peer can reply before local write release; the
;; one-work scheduler still prevents response DATA from preceding ACCEPT output.
(def (connection-opening-select! (work : ConnectionWork))
  => :boolean
  (using ((entry work.opening :- ConnectionOpening) (p entry.owner.parent :- ConnectionParent))
    (if (or (fx= work.type frame-reset) (fx= work.type frame-open-reject))
      #t
      (begin
        (when (and (not entry.cancelled?)
                   (or (>= (current-time-seconds) entry.deadline)
                       (>= (current-time-seconds) (connection-opening-expiration entry))))
          (connection-opening-cancel! entry (Timeout "Stream opening timed out" where: 'connection-opening-select!)
                                      reason-timeout #t))
        (and (not entry.cancelled?)
             (cond
              ((fx= work.type frame-open)
               (let (id (if (zero? p.local-open-id) (if p.initiator? 1 2) (+ p.local-open-id 2)))
                 (if (> id #xffffffffffffffff)
                   (begin
                     (connection-opening-cancel! entry (Closed "Stream IDs exhausted" where: 'connection-opening-select!)
                                                 reason-limit #f)
                     #f)
                   (begin
                     (set! work.header
                       (encode-frame-header (FrameHeader type: frame-open stream-id: id payload-length: work.size)
                                            limits: p.scheduler.limits))
                     (set! work.id id)
                     (set! entry.id id)
                     (set! p.local-open-id id)
                     (set! entry.phase 'sent)
                     #t))))
              ((fx= work.type frame-open-accept)
               (if (connection-opening-register! entry)
                 (begin (set! entry.phase 'accept-sent) #t)
                 (begin
                   (connection-opening-cancel! entry
                                               (Timeout "Stream admission expired before acceptance"
                                                        where: 'connection-opening-select!)
                                               reason-timeout #t)
                   #f)))
              (else #t)))))))

(def (connection-opening-released! (work : ConnectionWork))
  => :void
  (using (entry work.opening :- ConnectionOpening)
    (when (and (fx= work.type frame-open-accept) (not entry.cancelled?))
      (set! entry.accepted? #t))
    (%cv-broadcast! entry.cv)))

;; True means handled by pending/opening lifecycle; false falls through to atomic
;; accepted-IO dispatch. Peer OPEN high-water advances BEFORE admission/verification.
(def (connection-dispatch-opening! (self    : NetworkConnection)
                                   (header  : FrameHeader)
                                   (payload : :u8vector))
  => :boolean
  (using (p self.parent :- ConnectionParent)
    (let ((id header.stream-id) (type header.type))
      (if (fx= type frame-open)
        (begin
          (unless (and (not (eq? (odd? id) p.initiator?)) (> id p.peer-open-id))
            (raise-io-error connection-dispatch-opening! "Invalid peer OPEN ID" id))
          (set! p.peer-open-id id)
          (let* ((fields (decode-frame-payload type payload limits: p.scheduler.limits))
                 (linked? (fx= (##vector-ref fields 4) lease-mode-adaptive)))
            (unless (> (##vector-ref fields 1) 0)
              (raise-io-error connection-dispatch-opening! "Invalid OPEN expiration"))
            (if (and (connection-opening-capacity? self)
                     (or (not linked?) (%call-conn-op &%ConnectionOps-protect-renewal-locked! self)))
              (using (entry (ConnectionOpening owner: self direction: DIRECTION-IN
                                               deadline: (operation-deadline (current-time-seconds) self.config.stream-open-timeout)
                                               id: id)
                            :- ConnectionOpening)
                ;; Reserve before decoding tokens. The wire codec only checks
                ;; bounded fields here; crypto/context work is on the worker.
                (set! self.openings (cons entry self.openings))
                (begin
                  (set! entry.linked? linked?)
                  (set! entry.protocol (##vector-ref fields 0))
                  (set! entry.required (##vector-ref fields 1))
                  (set! entry.peer-window (##vector-ref fields 2))
                  (set! entry.blobs (##vector-ref fields 3)))
                (set! entry.worker (spawn-network-thread 'connection-admission (cut connection-opening-thread entry))))
              (begin
                ;; Outer field validation already completed on line 1591 above.
                (using (work (connection-control-reserve! p.scheduler frame-open-reject id 2 #t) :- ConnectionWork)
                  (connection-control-fill! work [reason-limit])))))
          (stream-wake-signal! p.wake)
          #t)
        (let (entry (find (lambda ((entry :- ConnectionOpening)) (= entry.id id)) self.openings))
          (and entry
               (using (entry :- ConnectionOpening)
                 ;; Expired pending work is non-live before interpreting an ACK.
                 ;; Elapsed local time is not a forged/invalid acknowledgment.
                 (when (and entry.pending? (not entry.cancelled?)
                            (or (>= (current-time-seconds) entry.deadline)
                                (>= (current-time-seconds) (connection-opening-expiration entry))))
                   (connection-opening-cancel! entry
                                               (Timeout "Stream opening expired" where: 'connection-dispatch-opening!)
                                               reason-timeout #t))
                 (cond
                  (entry.cancelled? #t)
                  ((and entry.registered? (not entry.pending?)) #f)
                  ((fx= type frame-reset)
                   (let (reason (##vector-ref (decode-frame-payload type payload limits: p.scheduler.limits) 0))
                     (connection-opening-cancel! entry
                                                 (Closed "Peer reset stream" where: 'connection-dispatch-opening! irritants: [reason])
                                                 reason #f))
                   #t)
                  ((or (fx= type frame-open-accept) (fx= type frame-open-reject))
                   (unless (and (fx= entry.direction DIRECTION-OUT) (eq? entry.phase 'sent))
                     (raise-io-error connection-dispatch-opening! "Unexpected opening acknowledgment" type id))
                   (let (fields (decode-frame-payload type payload limits: p.scheduler.limits))
                     (if (fx= type frame-open-reject)
                       (connection-opening-cancel! entry
                                                   (Closed "Stream open rejected" where: 'connection-dispatch-opening!
                                                           irritants: [(##vector-ref fields 0)]) reason-refused #f)
                       (let (index (##vector-ref fields 0))
                         (unless (< index (vector-length entry.tokens))
                           (raise-io-error connection-dispatch-opening! "Invalid selected stream credential" index))
                         (using (token (##vector-ref entry.tokens index) :- Token)
                           (unless (and (uint64? token.expire) (>= token.expire entry.required))
                             (raise-io-error connection-dispatch-opening! "Invalid selected stream lifetime"))
                           (set! entry.expire token.expire)
                           ;; Expiry was observed above in this transition. Do
                           ;; not turn a second clock read in a constructor into
                           ;; a connection-fatal exception across the boundary.
                           (set! entry.io (StreamIO (make-stream-state p.scheduler.limits.stream-limits
                                                                       (##vector-ref fields 1))
                                                    token.expire self.config.stream-input-timeout
                                                    self.config.stream-output-timeout))
                           (if (connection-opening-register! entry)
                             (begin
                               (set! entry.phase 'accepted)
                               (set! entry.accepted? #t)
                               (%cv-broadcast! entry.cv))
                             (connection-opening-cancel! entry
                                                         (Timeout "Stream admission expired before acceptance"
                                                                  where: 'connection-dispatch-opening!)
                                                         reason-timeout #t))))))
                   #t)
                  ((not entry.registered?)
                   (raise-io-error connection-dispatch-opening! "Stream data/control before acceptance" type id))
                  (else #f)))))))))

;; Wait on the reservation's CV, not socket IO. One immutable opening deadline
;; covers preparation, queueing, acceptance and callbacks; later stream life is
;; bounded by its installed credential and the current connection lease.
(def (connection-opening-await! (entry     : ConnectionOpening)
                                (terminal? : :boolean))
  => :void
  (using (p entry.owner.parent :- ConnectionParent)
    (with-stream-io-lock p.mx
      (let loop ()
        (unless (and terminal? (or entry.cancelled? (stream-io-retirable? entry.io)))
          (connection-opening-check! entry)
          (unless (and (not terminal?) entry.accepted?)
            (let (deadline (min p.expire
                                (if entry.pending? entry.deadline entry.io.expire)
                                (connection-opening-expiration entry)))
              (%cv-wait-relock! p.mx entry.cv (seconds->time deadline))
              (loop))))))))

;; Account the whole available encoding allowance before producing any wire blobs.
;; The worker owns an unqueued OPEN while encoding; cancellation
;; keeps that budget charged until this dynamic finalizer ends staging ownership.
(def (connection-prepare-open! (entry : ConnectionOpening))
  => :void
  (using ((self entry.owner :- NetworkConnection) (p self.parent :- ConnectionParent))
    (let* ((tokens (if entry.linked?
                     (make-adaptive-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                                entry.protocol entry.required 0 (current-time-seconds)
                                                self.config.stream-ttl seed: entry.auth)
                     (make-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                       entry.protocol entry.required 0 (current-time-seconds) entry.auth)))
           (mode (if entry.linked? lease-mode-adaptive lease-mode-fixed))
           (base (frame-payload-size frame-open
                                     [entry.protocol entry.required p.scheduler.limits.stream-limits.recv-window [] mode]
                                     p.scheduler.limits)))
      (when (null? tokens)
        (raise-io-closed connection-prepare-open! "No stream credentials"))
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (let (allowance (min p.scheduler.control-limit
                             (- (connection-control-available p.scheduler #f) frame-header-size)))
          (when (< allowance base)
            (raise-io-error connection-prepare-open! "Stream control capacity exhausted"))
          (let (work (connection-control-reserve! p.scheduler frame-open 0 allowance #f #f))
            (unless work
              (raise-io-error connection-prepare-open! "Stream control capacity exhausted"))
            (using (work :- ConnectionWork) (set! work.opening entry))
            (set! entry.control work)
            (set! entry.staging? #t))))
      (try
        (let* ((blobs (encode-auth-bundle tokens (fx- entry.control.size (fx- base 4))))
               (fields [entry.protocol entry.required p.scheduler.limits.stream-limits.recv-window blobs mode])
               (size (frame-payload-size frame-open fields p.scheduler.limits)))
          (with-stream-io-lock p.mx
            (connection-opening-check! entry)
            (set! entry.tokens (list->vector tokens))
            (set! entry.control.opening entry)
            ;; Refund only unused allowance; payload ownership stays charged until
            ;; the real writer releases the selected frame, including on failure.
            (set! p.scheduler.control-bytes
              (fx- p.scheduler.control-bytes (fx- entry.control.size size)))
            (set! entry.control.size size)
            (connection-control-fill! entry.control fields)
            (set! entry.staging? #f)
            (stream-wake-signal! p.wake)))
        (finally
          ;; Encoding has unwound before ending its reservation. Cooperative
          ;; cancellation never releases budget while this worker still encodes.
          (try
            (with-stream-io-lock p.mx
              (when entry.staging?
                (connection-control-cancel! entry.control)
                (set! entry.staging? #f)))
            (finally (stream-wake-signal! p.wake))))))))

;; Catch only around the external callback, so normal timeout/authorization
;; failures are not mislabeled as callback failures. Preserve arbitrary values.
(def (connection-allow-stream? (entry : ConnectionOpening))
  => :boolean
  (using (self entry.owner :- NetworkConnection)
    (try
      (self.monitor.allow-stream? self.candidate.peer entry.protocol entry.direction)
      (catch (failure)
        (unless (Closed? failure)
          (log.error "Stream admission callback failed" peer: self.candidate.peer
                     protocol: entry.protocol exception: (exception->string failure)))
        (raise failure)))))

(def (connection-opening-thread (entry : ConnectionOpening))
  => :void
  (using ((self entry.owner :- NetworkConnection) (p self.parent :- ConnectionParent))
    (def (cancel-operation! (failure : :t))
      => :boolean
      (with-stream-io-lock p.mx
        (if (or p.closed? p.scheduler.closed?)
          #t
          (begin
            (connection-opening-cancel! entry failure reason-refused #t)
            #f))))
    (try
      ;; Initial gate publishes the worker handle before any external callback.
      (with-stream-io-lock p.mx (connection-opening-check! entry))
      (if (fx= entry.direction DIRECTION-OUT)
        (begin
          (unless (connection-allow-stream? entry)
            (raise-io-closed connection-opening-thread "Outgoing stream admission refused"))
          (connection-prepare-open! entry)
          (connection-opening-await! entry #f))
        (using (selection (select-auth-candidate self.candidate.context (decode-auth-bundle entry.blobs)
                                                 self.candidate.peer self.candidate.host entry.protocol
                                                 entry.required 0 (current-time-seconds)) :- AuthSelection)
          (unless selection.candidate
            (with-stream-io-lock p.mx
              (connection-opening-cancel! entry
                                          (Closed "Stream authorization refused" where: 'connection-opening-thread)
                                          selection.reason #t))
            (raise entry.error))
          (unless (connection-allow-stream? entry)
            (raise-io-closed connection-opening-thread "Incoming stream admission refused"))
          (with-stream-io-lock p.mx
            (connection-opening-check! entry)
            (set! entry.expire selection.candidate.token.expire)
            (set! entry.io (make-stream-io p.scheduler.limits.stream-limits entry.peer-window entry.expire self.config))
            ;; Preserve the ORIGINAL wire index for ACCEPT, not selection order.
            (set! entry.tokens (vector selection.candidate.index)))))
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (set! entry.stream (new-stream self.this entry.id entry.direction entry.protocol entry.io)))
      (try
        (self.monitor.on-open-stream entry.stream)
        (catch (failure)
          (unless (Closed? failure)
            (log.error "Stream open callback failed" peer: self.candidate.peer
                       protocol: entry.protocol exception: (exception->string failure)))
          (raise failure)))
      ;; Only this worker consumes notification eligibility. Publish normal return
      ;; before its next interruptible acquisition, even if the callback closed IO.
      (set! entry.notified? #t)
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (when (stream-io-aborted? entry.io)
          (raise-io-closed connection-opening-thread "Stream closed during admission"))
        (when (fx= entry.direction DIRECTION-IN)
          (set! entry.control
            (connection-opening-control! entry frame-open-accept
                                         [(##vector-ref entry.tokens 0) p.scheduler.limits.stream-limits.recv-window] #t))))
      (when (fx= entry.direction DIRECTION-IN) (connection-opening-await! entry #f))
      (with-stream-io-lock p.mx
        (connection-opening-check! entry)
        (set! entry.pending? #f)
        (set! entry.success? #t)
        (set! entry.blobs [])
        (set! entry.tokens #())
        (when entry.renewal (set! entry.renewal.desired p.expire))
        (set! entry.auth #f)
        (%cv-broadcast! entry.cv)
        (stream-wake-signal! p.wake))
      (connection-opening-await! entry #t)
      (catch (failure)
        (let (close?
              (try
                (cancel-operation! failure)
                (catch (fatal)
                  (connection-parent-close! p fatal)
                  (raise fatal))))
          ;; No enclosing operation catch may replay an attempted native close.
          (when close? (connection-parent-close! p failure))))
      (finally
        (try
          (when entry.notified?
            (try
              (self.monitor.on-close-stream entry.stream)
              (catch (failure)
                (log.error "Stream close callback failed" exception: (exception->string failure)))))
          (finally
            ;; Publish completion only after callback cleanup has returned; the
            ;; passive wake is outside the ownership/publication critical section.
            (try
              (with-stream-io-lock p.mx
                (set! entry.done? #t)
                (%cv-broadcast! entry.cv))
              (finally (stream-wake-signal! p.wake)))))))))

;; Service is the sole reap owner. Local callers may also reap before reservation;
;; joining completed workers happens outside mx and final removal rechecks identity.
;; joined? is private to shutdown after its complete owned-worker join barrier.
(def (connection-reap-openings! (self    : NetworkConnection)
                                (joined? : :boolean := #f))
  => :void
  (let (done (with-stream-io-lock self.parent.mx
               (filter (lambda ((entry :- ConnectionOpening)) entry.done?) self.openings)))
    (for-each
      (lambda ((entry :- ConnectionOpening))
        (when (and (not joined?) entry.worker (not (eq? entry.worker (current-thread))))
          (network-thread-join! entry.worker))
        (with-stream-io-lock self.parent.mx
          (when (and (memq entry self.openings)
                     (or (not entry.renewal) (null? entry.renewal.owned))
                     (or (not entry.control) (eq? entry.control.state 'released))
                     (or (not entry.terminal) (eq? entry.terminal.state 'released)))
            (let (registered (and entry.registered? (connection-scheduler-find self.parent.scheduler entry.id)))
              (when (or (not registered)
                        (using (registered :- ConnectionStream)
                          (let-values (((retirable? aborted?) (stream-io-retire-status entry.io)))
                            (and retirable?
                                 (or (not self.parent.scheduler.in-flight)
                                     (not (= (ConnectionWork-id self.parent.scheduler.in-flight) entry.id)))
                                 (andmap (lambda (work) (or (not work) (eq? (ConnectionWork-state work) 'released)))
                                         [registered.credit registered.fin registered.reset])
                                 (or (not aborted?) registered.reset? self.parent.closed?)))))
                (when registered (connection-scheduler-remove! self.parent.scheduler entry.id))
                (set! self.openings (remq1 entry self.openings)))))))
      done)))

(def (connection-service-openings! (self     :  NetworkConnection)
                                   (deadline :? :time))
  => (Maybe :time)
  (let (next deadline)
    (for-each
      (lambda ((entry :- ConnectionOpening))
        (unless entry.cancelled?
          (when (and entry.pending? (>= (current-time-seconds) entry.deadline))
            (connection-opening-cancel! entry (Timeout "Stream opening timed out" where: 'connection-service-openings!)
                                        reason-timeout #t))
          (when (and entry.pending? (not entry.cancelled?)
                     (or (not next) (< entry.deadline (time->seconds next))))
            (set! next (seconds->time entry.deadline))))
        (when (or entry.cancelled? entry.success?)
          (%cv-broadcast! entry.cv)))
      self.openings)
    next))

;; Network reapers call only outside callbacks/locks. Complete stream notifications
;; before the owner emits connection-close. The close failure is expected; distinct
;; cleanup failures remain observable after attempting every owned worker join.
(def (connection-shutdown! (self : NetworkConnection))
  => :void
  (let ((failed? #f) (failure #f) (joined? #t))
    (def (record (e : :t))
      (unless (or failed? (eq? e self.parent.error))
        (set! failed? #t)
        (set! failure e)))
    (def (join-worker (worker : :thread))
      => :void
      (try
        (let (result (thread-join! worker))
          (when (NetworkThreadError? result)
            (record (NetworkThreadError-exception result))))
        ;; These wrappers prove termination. Retain worker failures while joining
        ;; every owner; do not confuse an arbitrary join error with completion.
        (catch (uncaught-exception? e) (record (uncaught-exception-reason e)))
        (catch (terminated-thread-exception? e) (record e)))
      (void))
    (try (connection-parent-close! self.parent) (catch (e) (record e)))
    (let (workers (with-stream-io-lock self.parent.mx
                    (append [self.parent.worker self.parent.reader-worker self.parent.writer-worker]
                            (map (lambda ((entry :- ConnectionOpening)) entry.worker) self.openings)
                            (%call-conn-op &%ConnectionOps-renewal-workers self))))
      (for-each
        (lambda (worker)
          (when worker
            (if (eq? worker (current-thread))
              (set! joined? #f)
              (join-worker worker))))
        workers))
    ;; Service can exit before a verifier or output owner finishes. Only the join
    ;; barrier permits final retirement; do not rejoin and replace recorded errors.
    (when joined?
      (try
        (%call-conn-op &%ConnectionOps-renewal-reap! self #t)
        (with-stream-io-lock self.parent.mx
          (for-each
            (lambda ((scope :- RenewalScope))
              (when (null? scope.owned)
                (set! scope.operation #f))
              (when (and scope.wire-request
                         (memq scope.wire-request.state '(succeeded failed))
                         (or (not scope.wire-request.control)
                             (eq? (ConnectionWork-state scope.wire-request.control) 'released)))
                (set! scope.wire-request #f)))
            (%call-conn-op &%ConnectionOps-renewal-scopes self)))
        (catch (e) (record e)))
      (try (connection-reap-openings! self #t) (catch (e) (record e))))
    (when failed?
      (raise failure))))

