;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Private managed scheduling and bounded work-slot credit control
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
        ./types)
(export #t)

;; Retain immutable local limits; peer advertisements never raise local ceilings.
(def (make-connection-scheduler (limits       : ConnectionLimits)
                                (peer-data    : :integer)
                                (peer-control : :integer))
  => ConnectionScheduler
  (unless (<= 1 peer-data #xffffffff)
    (raise-io-error make-connection-scheduler "Invalid peer DATA limit" peer-data))
  (unless (<= 1 peer-control #xffffffff)
    (raise-io-error make-connection-scheduler "Invalid peer control limit" peer-control))
  (ConnectionScheduler limits: limits
                       quantum: (min limits.data-payload peer-data (##greatest-fixnum))
                       control-limit: (min limits.control-payload peer-control)))

;; Fixed-size established-stream controls and owner-managed variable OPEN. Validate
;; the envelope without allocating header/payload. OPEN has no ID until selection;
;; queued? = #f charges staging ownership without making an encoder a FIFO barrier.
;; #f is local capacity refusal. Raw mandatory overflow closes/aborts, then raises.
;; A parent-owned scheduler defers abort so its owner can close the socket first.
(def (connection-control-reserve! (self       : ConnectionScheduler)
                                  (type       : :fixnum)
                                  (id         : :integer)
                                  (size       : :integer)
                                  (mandatory? : :boolean)
                                  (queued?    : :boolean := #t)
                                  (protected? : :boolean := #f))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-control-reserve! "Scheduler closed"))
  (let (expected (cond
                  ((fx= type frame-open) size)
                  ((fx= type frame-open-accept) 8)
                  ((or (fx= type frame-open-reject) (fx= type frame-reset)) 2)
                  ((fx= type frame-window-update) 4)
                  ((fx= type frame-fin) 0)
                  ((renewal-frame? type)
                   (case type
                     ((#x20) 25) ((#x21 #x26 #x34) 10)
                     ((#x24 #x31) 12) ((#x25 #x32 #x33) 8)
                     (else size)))
                  (else
                   (raise-io-error connection-control-reserve!
                                   "Unsupported scheduler control type" type))))
    (unless (and (if (or (fx= type frame-open) (renewal-connection-frame? type))
                   (= id 0) (<= 1 id #xffffffffffffffff))
                 (<= (case type ((#x10) 21) ((#x22) 29) ((#x23) 16) ((#x30) 28) (else 0))
                     size (fx- (##greatest-fixnum) frame-header-size))
                 (or (not protected?) self.protected?)
                 (= size expected))
      (raise-io-error connection-control-reserve! "Invalid control envelope" type id size))
    (let (cost (fx+ frame-header-size expected))
      (if (or (> size self.control-limit)
              (fx>= (if protected? self.renewal-frames (fx- self.control-frames self.renewal-frames))
                    (if protected? 4 (fx- self.limits.pending-control-frames (if self.protected? 4 0))))
              (> cost (connection-control-available self protected?)))
        (if mandatory?
          (let (failure (Closed "Mandatory control capacity exhausted" where: 'connection-control-reserve!))
            (if self.parent-owned?
              (begin
                (set! self.error failure)
                (set! self.closed? #t))
              (connection-scheduler-close! self))
            (raise failure))
          #f)
        (let (work (ConnectionWork owner: self type: type id: id size: expected
                                   protected?: protected?
                                   state: (if queued? 'reserved 'staging)))
          (when queued? (enqueue! self.controls work))
          (set! self.control-frames (fx1+ self.control-frames))
          (set! self.control-bytes (fx+ self.control-bytes cost))
          (when protected?
            (set! self.renewal-frames (fx1+ self.renewal-frames))
            (set! self.renewal-bytes (fx+ self.renewal-bytes cost)))
          work)))))

;; Available header-inclusive bytes in one partition, without preallocating it.
(def (connection-control-available (self       : ConnectionScheduler)
                                   (protected? : :boolean))
  => :integer
  (if protected?
    (- (renewal-protected-bytes self.limits) self.renewal-bytes)
    (- self.limits.pending-control-bytes
       (if self.protected? (renewal-protected-bytes self.limits) 0)
       (fx- self.control-bytes self.renewal-bytes))))

;; Fill exactly once after admission. Codec errors cancel the reservation before
;; propagating. A pending head blocks later controls, but never independent DATA.
(def (connection-control-fill! (work   : ConnectionWork)
                               (fields : :list))
  => :void
  (unless (and (memq work.state '(reserved staging)) (not work.stream))
    (raise-io-closed connection-control-fill! "Control reservation is not pending"))
  (try
    (unless (fx= work.type frame-open)
      (set! work.header
        (encode-frame-header
         (FrameHeader type: work.type stream-id: work.id payload-length: work.size)
         limits: work.owner.limits)))
    (set! work.bytes (encode-frame-payload work.type fields limits: work.owner.limits))
    (set! work.end work.size)
    (when (eq? work.state 'staging) (enqueue! work.owner.controls work))
    (set! work.state 'ready)
    (catch (failure)
      (connection-control-cancel! work)
      (raise failure))))

;; Cancellation removes the node immediately, so repeated reserve/cancel cannot
;; leave unbounded tombstones. Selected work can only be released by the transport.
(def (connection-control-cancel! (work : ConnectionWork))
  => :void
  (when (memq work.state '(reserved ready staging))
    (using (self work.owner :- ConnectionScheduler)
      (unless (eq? work.state 'staging)
        (if (eq? (queue-peek self.controls #f) work)
          (dequeue! self.controls)
          (set! self.controls
            (connection-queue-remove self.controls (lambda ((item :- ConnectionWork)) (eq? item work))))))
      (set! self.control-frames (fx1- self.control-frames))
      (set! self.control-bytes (fx- self.control-bytes (fx+ frame-header-size work.size)))
      (when work.protected?
        (set! self.renewal-frames (fx1- self.renewal-frames))
        (set! self.renewal-bytes (fx- self.renewal-bytes (fx+ frame-header-size work.size))))
      (set! work.state 'released)
      (set! work.header #u8())
      (set! work.bytes #u8())
      (set! work.stream #f)
      (set! work.opening #f)
      (set! work.renewal #f)
      (set! work.request #f)
      (set! work.end 0))))

;; Parent must finish acceptance wire ordering BEFORE registering an accepted IO.
;; Registry is bounded by total-streams, not lifetime IDs; no parity/history policy.
(def (connection-scheduler-register! (self   : ConnectionScheduler)
                                     (id     : :integer)
                                     (stream : StreamIO))
  => :void
  (when self.closed?
    (raise-io-closed connection-scheduler-register! "Scheduler closed"))
  (unless (<= 1 id #xffffffffffffffff)
    (raise-io-error connection-scheduler-register! "Invalid stream ID" id))
  (when (fx>= (Queue-length self.streams) self.limits.total-streams)
    (raise-io-error connection-scheduler-register! "Stream registry full"))
  (when (or (hash-key? self.stream-map id)
            (hash-key? self.stream-io-map stream))
    (raise-io-error connection-scheduler-register! "Duplicate stream" id))
  (let ((entry (ConnectionStream id: id io: stream)))
    (enqueue! self.streams entry)
    (hash-put! self.stream-map id entry)
    (hash-put! self.stream-io-map stream #t)))

;; O(1) lookup by stream ID (avoids linear queue scan and let/cc capture).
(def (connection-scheduler-find (self : ConnectionScheduler)
                                (id   : :integer))
  => (Maybe ConnectionStream)
  (hash-get self.stream-map id))

;; The parent calls after Reader progress or Writer.close/DATA release. Reserve
;; mandatory capacity before encoding or granting credit. Repeated reads coalesce
;; in StreamIO until selection; a selected credit allows one new pending update.
(def (connection-scheduler-credit! (self : ConnectionScheduler)
                                   (id   : :integer))
  => (Maybe ConnectionWork)
  (connection-scheduler-control! self id #t))

(def (connection-scheduler-fin! (self : ConnectionScheduler)
                                (id   : :integer))
  => (Maybe ConnectionWork)
  (connection-scheduler-control! self id #f))

(def (connection-scheduler-control! (self    : ConnectionScheduler)
                                    (id      : :integer)
                                    (credit? : :boolean))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-scheduler-control! "Scheduler closed"))
  (let (entry (connection-scheduler-find self id))
    (and entry (connection-stream-control! self entry credit?))))

;; Entry-based service sweeps avoid repeating the bounded ID lookup for every IO.
(def (connection-stream-control! (self    : ConnectionScheduler)
                                 (entry   : ConnectionStream)
                                 (credit? : :boolean))
  => (Maybe ConnectionWork)
  (let (pending (if credit? entry.credit entry.fin))
    (cond
     ((or entry.reset? (not (stream-io-control-ready? entry.io credit?)))
      (when pending (connection-control-cancel! pending))
      #f)
     ((and pending (eq? (ConnectionWork-state pending) 'ready)) pending)
     (else
      (using (work (connection-control-reserve!
                    self (if credit? frame-window-update frame-fin)
                    entry.id (if credit? 4 0) #t) :- ConnectionWork)
        (set! work.stream entry.io)
        (if credit? (set! entry.credit work) (set! entry.fin work))
        (set! work.state 'ready)
        work)))))

;; Abort before discarding unsent managed work. A peer RESET (send? = #f) also
;; suppresses a queued local RESET, never a transport-owned frame. Failed queue
;; preparation remains owned for close. The raw hook does not install notifications.
(def (connection-scheduler-reset! (self   : ConnectionScheduler)
                                  (id     : :integer)
                                  (reason : :integer)
                                  (send?  : :boolean := #t))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-scheduler-reset! "Scheduler closed"))
  (unless (<= 1 reason #xffff)
    (raise-io-error connection-scheduler-reset! "Invalid RESET reason" reason))
  (let (entry (connection-scheduler-find self id))
    (and entry (connection-stream-reset! self entry reason send?))))

(def (connection-stream-reset! (self   : ConnectionScheduler)
                               (entry  : ConnectionStream)
                               (reason : :integer)
                               (send?  : :boolean))
  => (Maybe ConnectionWork)
  ;; Suppress peer echo BEFORE abort publishes its wake; the parent operation lock
  ;; excludes service/selection until queued local work has also been cancelled.
  (unless send? (set! entry.reset? #t))
  (try
    (stream-io-abort! entry.io)
    (finally
      (when entry.credit (connection-control-cancel! entry.credit))
      (when entry.fin (connection-control-cancel! entry.fin))
      (when (and (not send?) entry.reset)
        (connection-control-cancel! entry.reset))))
  (and send? (not entry.reset?)
       (using (work (connection-control-reserve! self frame-reset entry.id 2 #t) :- ConnectionWork)
         (set! entry.reset work)
         (connection-control-fill! work [reason])
         (set! work.stream entry.io)
         (set! entry.reset? #t)
         work)))

;; Parent removes only after stream ownership AND managed control work retire.
;; This does not abort or reclaim the parent's protocol slots/notifications.
(def (connection-scheduler-remove! (self : ConnectionScheduler)
                                   (id   : :integer))
  => :void
  (when self.in-flight
    (using (work self.in-flight :- ConnectionWork)
      (when (= work.id id)
        (raise-io-error connection-scheduler-remove! "Stream frame still borrowed" id))))
  (let (entry (connection-scheduler-find self id))
    (when entry
      (using (entry :- ConnectionStream)
        (for-each
         (lambda (work)
           (when (and work (not (eq? (ConnectionWork-state work) 'released)))
             (raise-io-error connection-scheduler-remove! "Stream controls still owned" id)))
         [entry.credit entry.fin entry.reset])
        (unless (stream-io-retirable? entry.io)
          (raise-io-error connection-scheduler-remove! "Stream not retired" id)))
      (set! self.streams
            (connection-queue-remove self.streams
                                     (lambda ((entry :- ConnectionStream)) (= entry.id id))))
      (hash-remove! self.stream-map id)
      (hash-remove! self.stream-io-map (ConnectionStream-io entry)))))

;; Prepare a bounded FIFO replacement without touching the owning queue. Install
;; only after success; allocation/predicate failure leaves every entry reachable.
;; Internal export permits failure-boundary tests without production injection slots.
(def (connection-queue-remove (queue   : Queue)
                              (remove? : :procedure))
  => Queue
  (let (replacement (make-Queue))
    (for (item (in-queue queue))
         (unless (remove? item)
           (enqueue! replacement item)))
    replacement))

;; At most one bounded traversal per turn. Rotation before commit preserves progress
;; if a stream throws; errors propagate for parent cleanup, never blanket-suppressed.
(def (connection-scheduler-data! (self : ConnectionScheduler))
  => (Maybe ConnectionWork)
  (let loop ((remaining (Queue-length self.streams)))
    (if (fxzero? remaining)
      #f
      (let (entry (queue-peek self.streams))
        ;; Allocate the new node before removing the old ownership reference.
        (enqueue! self.streams entry)
        (dequeue! self.streams)
        (using ((entry :- ConnectionStream)
                (stream entry.io :- StreamIO))
          ;; Publish the parent's provisional owner BEFORE commitment or encoding.
          ;; Its stream reference suffices even if commit raises before returning
          ;; the slice. Raw schedulers retain their immediate error cleanup below.
          (let (provisional
                (and self.parent-owned?
                     (ConnectionWork owner: self type: frame-data id: entry.id size: 0
                                     state: 'in-flight stream: stream)))
            (when provisional (set! self.in-flight provisional))
            (or (try
                  (let-values (((bytes start end)
                                (stream-io-data-commit! stream self.quantum #t self.parent-owned?)))
                    (if bytes
                      (using (work (or provisional
                                       (ConnectionWork owner: self type: frame-data id: entry.id size: 0
                                                       state: 'in-flight stream: stream))
                                   :- ConnectionWork)
                        (set! work.size (fx- end start))
                        (set! work.bytes bytes)
                        (set! work.start start)
                        (set! work.end end)
                        (set! work.header
                          (encode-frame-header
                           (FrameHeader type: frame-data stream-id: entry.id payload-length: work.size)
                           limits: self.limits))
                        (set! self.in-flight work)
                        (set! self.control-run 0)
                        work)
                      (begin
                        ;; No commitment: retire only the provisional record, without
                        ;; calling release on an ineligible stream or taking its locks.
                        (when provisional
                          (set! self.in-flight #f)
                          (using (provisional :- ConnectionWork)
                            (set! provisional.state 'released)
                            (set! provisional.stream #f)))
                        #f)))
                  (catch (failure)
                    (if self.parent-owned?
                      (begin
                        (set! self.error failure)
                        (set! self.closed? #t))
                      ;; Attempt abort before ending provisional ownership.
                      (try
                        (stream-io-abort! stream failure)
                        (finally
                          (if self.in-flight
                            (connection-work-release! self.in-flight)
                            (stream-io-data-release! stream)))))
                    (raise failure)))
                (loop (fx1- remaining)))))))))

;; Managed FIN/credit are checked again at selection. The reservation stays queued
;; and accounted through commitment/construction. Parent failure promotes it for
;; socket-first cleanup; raw failure aborts/releases it locally.
;; Do not use raw fill's cancellation path after acquiring StreamIO ownership.
(def (connection-control-select! (work : ConnectionWork))
  => (Maybe ConnectionWork)
  (using (self work.owner :- ConnectionScheduler)
    (let (selected?
          (if work.request
            (%call-conn-op &%ConnectionOps-renewal-request-select! work)
            (if work.renewal
              (%call-conn-op &%ConnectionOps-renewal-select! work)
              (if work.opening
                (%call-conn-op &%ConnectionOps-opening-select! work)
                (if (and work.stream (not (fx= work.type frame-reset)))
                  (try
                    (let* ((credit? (fx= work.type frame-window-update))
                           (value (stream-io-control-commit! work.stream credit?)))
                      (and (if credit? (fx> value 0) value)
                           (begin
                             (set! work.header
                               (encode-frame-header
                                (FrameHeader type: work.type stream-id: work.id payload-length: work.size)
                                limits: self.limits))
                             (set! work.bytes
                               (encode-frame-payload work.type (if credit? [value] []) limits: self.limits))
                             (set! work.end work.size)
                             #t)))
                    (catch (failure)
                      (if self.parent-owned?
                        (begin
                          ;; The head may already own FIN or a credit grant. Promote it
                          ;; out of the cancelable queue without returning its budget.
                          (dequeue! self.controls)
                          (set! work.state 'in-flight)
                          (set! self.in-flight work)
                          (set! self.error failure)
                          (set! self.closed? #t))
                        (try
                          (stream-io-abort! work.stream failure)
                          (finally
                            (try
                              (when (fx= work.type frame-fin)
                                (stream-io-fin-release! work.stream))
                              (finally (connection-control-cancel! work))))))
                      (raise failure)))
                  #t)))))
      (if selected?
        (begin
          (dequeue! self.controls)
          (set! work.state 'in-flight)
          (set! self.in-flight work)
          (when (fx< self.control-run self.limits.control-burst)
            (set! self.control-run (fx1+ self.control-run)))
          work)
        (begin
          (connection-control-cancel! work)
          #f)))))

;; One transport borrow at a time prevents a worker-local backlog and enforces
;; wire selection order. No ready DATA means controls continue beyond the burst.
(def (connection-scheduler-next! (self : ConnectionScheduler))
  => (Maybe ConnectionWork)
  (when self.closed?
    (raise-io-closed connection-scheduler-next! "Scheduler closed"))
  (if self.in-flight
    #f
    (let (data-turn? (fx>= self.control-run self.limits.control-burst))
      (or (and data-turn? (connection-scheduler-data! self))
          (let loop ()
            (let (control (queue-peek self.controls #f))
              (if (and control (eq? (ConnectionWork-state control) 'ready))
                (or (connection-control-select! control) (loop))
                (and (not data-turn?) (connection-scheduler-data! self)))))))))

;; Call only once transport no longer borrows header/bytes, on success OR failure.
;; Transport failure must close the scheduler first, aborting DATA/FIN before release.
;; Raw StreamIO release aborts on deadline failure and cleans up raised errors
;; locally. With a supplied lease, unknown exceptions retain work for parent cleanup.
;; A DATA/FIN release deferred by the connection lease returns #f with ALL ownership
;; retained. The parent must close/abort, then retry without the gate. Default is void.
;; After ATTEMPTING release the consumer must not use the cached header/payload:
;; an unknown exception can follow partial local progress, handled by idempotent retry.
(def (connection-work-release! (work              :  ConnectionWork)
                               (connection-expire :? :integer := #f))
  => (Maybe :void)
  (when (eq? work.state 'in-flight)
    (using (self work.owner :- ConnectionScheduler)
      (let (released? (not connection-expire))
        (try
          (try
            (set! released?
              (not (eq? (cond
                         ((fx= work.type frame-data)
                          (stream-io-data-release! work.stream connection-expire))
                         ((and work.stream (fx= work.type frame-fin))
                          (stream-io-fin-release! work.stream connection-expire)))
                        #f)))
            (finally
              ;; Raw failures finish locally; leased failures retain unfinished
              ;; ownership until socket-first close and an ungated release.
              (when released?
                (unless (fx= work.type frame-data)
                  (set! self.control-frames (fx1- self.control-frames))
                  (set! self.control-bytes (fx- self.control-bytes (fx+ frame-header-size work.size)))
                  (when work.protected?
                    (set! self.renewal-frames (fx1- self.renewal-frames))
                    (set! self.renewal-bytes (fx- self.renewal-bytes (fx+ frame-header-size work.size)))))
                (set! self.in-flight #f)
                (set! work.state 'released)
                (set! work.header #u8())
                (set! work.bytes #u8())
                (set! work.stream #f)
                (set! work.start 0)
                (set! work.end 0)
                ;; The outer catch already owns failure cleanup. Do not establish
                ;; another allocating protection boundary after releasing work.
                (when work.opening (%call-conn-op &%ConnectionOps-opening-released! work))
                (when work.renewal (%call-conn-op &%ConnectionOps-renewal-released! work))
                (set! work.opening #f)
                (set! work.renewal #f)
                (set! work.request #f))))
          (catch (failure)
            ;; Preserve unfinished DATA/FIN ownership, but clear references after
            ;; irreversible release even when its notification did not return.
            (when (eq? work.state 'released)
              (set! work.opening #f)
              (set! work.renewal #f)
              (set! work.request #f))
            ;; Include late finalization failures before unwinding parent mx.
            (when (and connection-expire (not self.closed?))
              (set! self.error failure)
              (set! self.closed? #t))
            (raise failure)))
        (if released? (void) #f)))))

;; Close discards queued and unfilled controls, but retains in-flight storage and
;; its budget until transport release. Repeated close is idempotent.
(def (connection-scheduler-close! (self : ConnectionScheduler))
  => :void
  (set! self.closed? #t)
  ;; Unqueued encoding reservations remain owned by their admission workers.
  (let loop ()
    (unless (queue-empty? self.controls)
      (connection-control-cancel! (queue-peek self.controls))
      (loop)))
  (for (entry (in-queue self.streams))
    (using (entry :- ConnectionStream)
      (stream-io-abort! entry.io))))

