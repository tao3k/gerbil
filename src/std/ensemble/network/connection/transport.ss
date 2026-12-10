;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Restricted accepted-stream transport bridge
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
        ./parent)
(export #t)

;;; Restricted accepted-stream transport bridge

;; Raw preaccepted setup requires completed OPEN/acceptance ordering with no pending
;; admissions. Public activation installs its admission owner and starts at zero.
;; Explicit marks come from committed local OPENs and
;; observed peer OPENs, never accepted-object insertion order. Zero means none.
;; This bridge seals registration; future asynchronous OPEN admission must observe
;; IDs separately before inserting accepted objects. No IDs are allocated here.
;; The caller relinquishes manual socket IO and scheduler consumption before entry.
;; Failure consumes the parent: close before joining any partially started workers.
(def (connection-parent-start! (self          : ConnectionParent)
                               (initiator?    : :boolean)
                               (local-open-id : :integer)
                               (peer-open-id  : :integer))
  => :void
  (try
    (with-stream-io-lock self.mx
      (try
        (connection-parent-check-live! self)
        (unless self.socket
          (raise-io-error connection-parent-start! "No established transport attached"))
        (when (or self.started? self.scheduler.in-flight)
          (raise-io-error connection-parent-start! "Transport already started or output still borrowed"))
        (unless (and (uint64? local-open-id) (uint64? peer-open-id)
                     (or (zero? local-open-id) (eq? (odd? local-open-id) initiator?))
                     (or (zero? peer-open-id) (not (eq? (odd? peer-open-id) initiator?))))
          (raise-io-error connection-parent-start! "Invalid OPEN high-water marks"
                          local-open-id peer-open-id))
        (for (entry (in-queue self.scheduler.streams))
          (using (entry :- ConnectionStream)
            (when (> entry.id (if (eq? (odd? entry.id) initiator?) local-open-id peer-open-id))
              (raise-io-error connection-parent-start! "Accepted stream exceeds OPEN high-water mark" entry.id))))
        (set! self.initiator? initiator?)
        (set! self.local-open-id local-open-id)
        (set! self.peer-open-id peer-open-id)
        (set! self.started? #t)
        ;; Workers first acquire mx. Neither IO nor cleanup can run before both
        ;; handles are published, or startup failure has been recorded below.
        (set! self.reader-worker
          (spawn-network-thread 'connection-reader (lambda () (connection-parent-reader-thread self))))
        (set! self.writer-worker
          (spawn-network-thread 'connection-writer (lambda () (connection-parent-writer-thread self))))
        (catch (failure)
          (unless (or self.closed? self.scheduler.closed?)
            (set! self.scheduler.error failure)
            (set! self.scheduler.closed? #t))
          (raise failure))))
    (catch (failure)
      ;; Dynamic cleanup: close's inner finalizers must finish native close and
      ;; abort before join. Fast cleanup can run before those finalizers unwind.
      (try
        (connection-parent-close! self failure)
        (finally
          (try
            (connection-parent-join! self)
            ;; Workers report this same first failure after their cleanup. Do not
            ;; mask unrelated join/cancellation errors as successful startup cleanup.
            (catch (e) (unless (eq? e self.error) (raise e))))))
      (raise self.error))))

;; One exact header and one bounded payload, no read-ahead queue. Header validation
;; precedes allocation, including phase restrictions of this accepted-only bridge.
;; Reader.need already implements exact minimum/EOF; no private short-read repair.
(def (connection-parent-reader-thread (self : ConnectionParent))
  => :void
  (try
    (let-values (((socket has-conn?)
                  (with-stream-io-lock self.mx
                    (connection-parent-check-live! self)
                    (values self.socket (and self.connection #t)))))
      (using ((socket :- StreamSocket)
              (reader (socket.reader) :- Reader))
        (let ((bytes (make-u8vector frame-header-size)) (limits self.scheduler.limits))
          (let loop ()
            (reader.read bytes 0 frame-header-size frame-header-size)
            (using (header (decode-frame-header bytes limits: limits) :- FrameHeader)
              (unless (or (fx<= (if has-conn? frame-open frame-open-accept) header.type frame-reset)
                          (and has-conn? (renewal-frame? header.type)))
                (raise-io-error connection-parent-reader-thread "Unexpected established frame type" header.type))
              (unless (fixnum? header.payload-length)
                (raise-io-error connection-parent-reader-thread "Frame exceeds native buffer capacity" header.payload-length))
              (let* ((size (:- header.payload-length :fixnum)) (payload (make-u8vector size)))
                (when (fx> size 0) (reader.read payload 0 size size))
                (connection-parent-dispatch! self header payload)))
            (loop)))))
    (catch (failure)
      (connection-parent-close! self failure)
      (raise self.error))))

;; Header/payload are already bounded; raw DATA is copied only into its receive ring,
;; not through the generic payload decoder. Non-live frames require only a valid
;; envelope. Lookup, lifecycle gating and transitions serialize against retirement,
;; reset, expiry AND application IO. Never classify exceptions by class or text.
(def (connection-parent-dispatch! (self    : ConnectionParent)
                                  (header  : FrameHeader)
                                  (payload : :u8vector))
  => :void
  (with-stream-io-lock self.mx
    (try
      (connection-parent-check-live! self)
      (if (and self.connection
               (if (renewal-frame? header.type)
                 (begin (%call-conn-op &%ConnectionOps-renewal-dispatch! self.connection header payload) #t)
                 (%call-conn-op &%ConnectionOps-dispatch-opening! self.connection header payload)))
        (void)
        (let ((id header.stream-id) (type header.type))
          (when (> id (if (eq? (odd? id) self.initiator?) self.local-open-id self.peer-open-id))
            (raise-io-error connection-parent-dispatch! "Frame for unopened stream" type id))
          (let (entry (connection-scheduler-find self.scheduler id))
            (when entry
              (using ((entry :- ConnectionStream) (io entry.io :- StreamIO))
                (let (reset? #f)
                  (with-stream-io-lock io.input-mx
                    (with-stream-io-lock io.output-mx
                      (connection-parent-check-live! self)
                      (stream-io-expire-locked! io)
                      (cond
                       (io.state.aborted?
                        ;; Peer RESET also suppresses a queued local RESET. Discard its
                        ;; payload like other late frames; do not resurrect the stream.
                        (set! reset? (fx= type frame-reset)))
                       ((stream-retirable? io.state) (void))
                       (else
                        (case type
                          ((#x13) (stream-receive! io.state payload))
                          ((#x14)
                           (stream-credit-receive! io.state
                                                   (##vector-ref (decode-frame-payload type payload limits: self.scheduler.limits) 0)))
                          ((#x15) (stream-fin-receive! io.state))
                          ((#x16)
                           (let (reason (##vector-ref (decode-frame-payload type payload limits: self.scheduler.limits) 0))
                             (set! entry.reset? #t)
                             (set! reset? #t)
                             (stream-io-abort-locked!
                              io (Closed "Peer reset stream" where: 'connection-parent-dispatch! irritants: [id reason]))))
                          (else
                           (raise-io-error connection-parent-dispatch! "Unexpected accepted-stream frame" type id)))
                        (%cv-broadcast! io.input-cv)
                        (%cv-broadcast! io.output-cv)
                        (stream-wake-signal! self.wake)))))
                  ;; The raw reset wrapper acquires stream locks itself. Drop those
                  ;; before cancelling managed work; retain parent serialization.
                  (when reset?
                    (connection-stream-reset! self.scheduler entry reason-closed #f))))))))
      (connection-parent-check-live! self)
      (catch (failure)
        ;; Publish before mx unwinds, so another worker cannot win with a secondary
        ;; socket/closed error while the reader is on its way to native close.
        (unless (or self.closed? self.scheduler.closed?)
          (set! self.scheduler.error failure)
          (set! self.scheduler.closed? #t))
        (raise failure)))))

;; Writer permits short counts. Keep header and borrowed payload separate, and
;; reject no-progress/invalid counts rather than spin or abandon framing silently.
(def (connection-transport-write! (writer : Writer)
                                  (bytes  : :u8vector)
                                  (start  : :fixnum)
                                  (end    : :fixnum))
  => :void
  (let loop ((offset start))
    (when (fx< offset end)
      (let (count (writer.write bytes offset end))
        (unless (fx<= 1 count (fx- end offset))
          (raise-io-error connection-transport-write! "Invalid transport Writer count" count))
        (loop (fx+ offset count))))))

;; next/release own their own exception cleanup. Only the actual IO catch closes
;; here; do not replay native close because an inner cleanup completed and raised.
;; Abandoning even part of a frame is connection-fatal, never resumable output.
(def (connection-parent-writer-thread (self : ConnectionParent))
  => :void
  (let (writer
        (try
          (using (socket (with-stream-io-lock self.mx
                           (connection-parent-check-live! self)
                           self.socket) :- StreamSocket)
            (socket.writer))
          (catch (failure)
            (connection-parent-close! self failure)
            (raise self.error))))
    (let loop ()
      (using (work (connection-parent-next! self) :- ConnectionWork)
        (let (failed? #f)
          ;; Keep dynamic ordering through close's inner finalizers: work release
          ;; must not run while native close/stream abort is still unwinding.
          (try
            (connection-transport-write! writer work.header 0 frame-header-size)
            (connection-transport-write! writer work.bytes work.start work.end)
            (catch (failure)
              (set! failed? #t)
              (connection-parent-close! self failure)
              (raise self.error))
            ;; Native IO has unwound before releasing the ONE selected frame.
            ;; After our own close attempt use release-only cleanup, even if close
            ;; raised. Never replay close or hide a distinct cleanup exception.
            (finally
              (if failed?
                (connection-parent-release-owned! self work)
                (connection-parent-release! self work))))))
      (loop))))

