;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Renewable authorization wire dispatch, encoding workers, and settlement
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
        ./renewal-state)
(export #t)

;; Renewal dispatch runs before OPEN-ID dispatch. Extract only correlation before
;; deciding whether payload fields are live; retired token bundles are not decoded.
(def (connection-renewal-dispatch! (self    : NetworkConnection)
                                   (header  : FrameHeader)
                                   (payload : :u8vector))
  => :void
  (using (p self.parent :- ConnectionParent)
    (let* ((type header.type) (stream-id header.stream-id)
           (id (&u8vector-uint-ref/be payload 0 8))
           (entry (and (> stream-id 0)
                       (find (lambda ((entry :- ConnectionOpening)) (= entry.id stream-id)) self.openings))))
      (unless (> id 0)
        (raise-io-error connection-renewal-dispatch! "Zero renewal correlation ID"))
      (cond
       ((and (> stream-id 0) (not entry))
        (when (> stream-id (if (eq? (odd? stream-id) p.initiator?) p.local-open-id p.peer-open-id))
          (raise-io-error connection-renewal-dispatch! "Renewal for unopened stream" stream-id)))
       ((and entry
             (using (entry :- ConnectionOpening)
               (or entry.cancelled?
                   (and entry.done? (not (and entry.renewal entry.renewal.active)))
                   (and entry.io
                        (let-values (((aborted? active) (stream-io-status entry.io)))
                          (or aborted?
                              (and (not active)
                                   (not (and entry.renewal entry.renewal.active)))))))))
        (void))
       (else
        (let (scope
              (if entry
                (using (entry :- ConnectionOpening)
                  (unless (and entry.linked? entry.renewal entry.registered?)
                    (raise-io-error connection-renewal-dispatch! "Renewal for fixed or pending stream" stream-id))
                  entry.renewal)
                self.renewal))
          (using (scope :- RenewalScope)
            (when scope.active (connection-renewal-live? self scope.active))
            (when (and scope.deferred (not (connection-renewal-live? self scope.deferred)))
              (set! scope.deferred #f))
            (connection-parent-check-live! p)
            (cond
             ((fx= type frame-renew-request)
              (unless scope.coordinator?
                (raise-io-error connection-renewal-dispatch! "Coordinator sent a renewal REQUEST"))
              (when (and scope.remote-request (= id scope.remote-request.id)
                         (eq? scope.remote-request.state 'pending)
                         (< (current-time-seconds) scope.remote-request.deadline))
                (raise-io-error connection-renewal-dispatch! "Duplicate live renewal REQUEST"))
              (when (> id scope.request-id)
                (let* ((fields (decode-frame-payload type payload limits: p.scheduler.limits))
                       (target (##vector-ref fields 1)) (deadline (##vector-ref fields 2)))
                  (unless (> target 0)
                    (raise-io-error connection-renewal-dispatch! "Zero request target"))
                  (when (and scope.remote-request (< (current-time-seconds) scope.remote-request.deadline)
                             (eq? scope.remote-request.state 'pending))
                    (raise-io-error connection-renewal-dispatch! "Overlapping renewal requests"))
                  (when (and scope.remote-request scope.remote-request.control)
                    (connection-control-cancel! scope.remote-request.control))
                  (set! scope.request-id id)
                  (set! scope.request-order (+ scope.request-order 1))
                  (set! scope.remote-request
                    (RenewalRequest target: target deadline: deadline id: id scope: scope
                                    order: scope.request-order
                                    adaptive?: (fx= (##vector-ref fields 3) lease-mode-adaptive)))
                  (unless (connection-protect-renewal-locked! self)
                    (connection-renewal-result! self scope.remote-request reason-limit)))))
             ((fx= type frame-renew-result)
              (when scope.coordinator?
                (raise-io-error connection-renewal-dispatch! "Responder sent renewal RESULT"))
              (when (> id scope.request-id)
                (raise-io-error connection-renewal-dispatch! "RESULT for future request" id))
              (when (and scope.wire-request (= id scope.wire-request.id))
                (when (and (memq scope.wire-request.state '(pending sent))
                           (>= (current-time-seconds) scope.wire-request.deadline))
                  (set! scope.wire-request.state 'failed)
                  (set! scope.wire-request.error
                    (Timeout "Renewal request expired" where: 'connection-renewal-dispatch!)))
                (when (memq scope.wire-request.state '(pending sent))
                  (let (status (##vector-ref (decode-frame-payload type payload limits: p.scheduler.limits) 1))
                    (unless (eq? scope.wire-request.state 'sent)
                      (raise-io-error connection-renewal-dispatch! "RESULT before REQUEST commitment"))
                    (when (and (fxzero? status) (< p.expire scope.wire-request.target))
                      (raise-io-error connection-renewal-dispatch! "RESULT without installed coverage"))
                    (set! scope.wire-request.result status)
                    (set! scope.wire-request.state (if (fxzero? status) 'succeeded 'failed))
                    (unless (fxzero? status)
                      (set! scope.wire-request.error
                        (Closed "Peer declined renewal request" where: 'connection-renewal-dispatch! irritants: [status])))))))
             ((renewal-offer? type)
              (when scope.coordinator?
                (raise-io-error connection-renewal-dispatch! "Renewal OFFER from wrong role"))
              (when (or (and scope.active (= id scope.active.id))
                        (and scope.deferred (= id scope.deferred.id)))
                (raise-io-error connection-renewal-dispatch! "Duplicate live renewal OFFER"))
              (when (> id scope.last-id)
                (set! scope.last-id id)
                (connection-renewal-new-offer! self scope id
                                               (decode-frame-payload type payload limits: p.scheduler.limits))))
             ((and scope.deferred (= id scope.deferred.id))
              (if (renewal-abort? type)
                (let ((deferred scope.deferred)
                      (fields (decode-frame-payload type payload limits: p.scheduler.limits)))
                  (set! scope.deferred #f)
                  (connection-renewal-fail! self deferred
                                            (Closed "Deferred renewal abandoned" where: 'connection-renewal-dispatch!)
                                            (##vector-ref fields 1) #f))
                (raise-io-error connection-renewal-dispatch! "Message before deferred OFFER admission" type)))
             ((and scope.active (= id scope.active.id))
              (using (round scope.active :- RenewalRound)
                (let (fields (decode-frame-payload type payload limits: p.scheduler.limits))
                  (cond
                   ((renewal-abort? type)
                    (set! round.peer-failure? #t)
                    (connection-renewal-fail! self round
                                              (Closed "Peer aborted renewal" where: 'connection-renewal-dispatch!
                                                      irritants: [(##vector-ref fields 1)])
                                              (##vector-ref fields 1) #f))
                   ((or (fx= type frame-renew-auth) (fx= type frame-stream-renew-auth))
                    (unless (and round.coordinator? (eq? round.phase 'offered))
                      (raise-io-error connection-renewal-dispatch! "Unexpected renewal AUTH"))
                    (let (index (##vector-ref fields 1))
                      (unless (< index (vector-length round.tokens))
                        (raise-io-error connection-renewal-dispatch! "Invalid selected renewal index" index))
                      (set! round.selected (##vector-ref round.tokens index)))
                    (set! round.peer-fields fields)
                    (set! round.phase 'auth-received)
                    (%cv-broadcast! round.cv))
                   ((or (fx= type frame-renew-commit) (fx= type frame-stream-renew-commit))
                    (unless (and (not round.coordinator?) (eq? round.phase 'auth-sent))
                      (raise-io-error connection-renewal-dispatch! "Unexpected renewal COMMIT"))
                    (when (zero? scope.id)
                      (let (index (##vector-ref fields 1))
                        (unless (< index (vector-length round.tokens))
                          (raise-io-error connection-renewal-dispatch! "Invalid selected renewal index" index))
                        (set! round.selected (##vector-ref round.tokens index))
                        (set! round.expire (min round.selected.expire round.peer-token.expire))))
                    ;; Reserve and order ACK before exposing the installed lease
                    ;; to service-generated linked-stream OFFERs.
                    (set! round.committed? #t)
                    (connection-renewal-send! self round #f
                                              (if (zero? scope.id) frame-renew-ack frame-stream-renew-ack)
                                              scope.id [round.id])
                    (if (connection-renewal-install! self round)
                      (set! round.phase 'ack-ready)
                      (connection-renewal-fail! self round
                                                (Closed "Stream expired before renewal installation" where: 'connection-renewal-dispatch!)
                                                reason-lifetime)))
                   ((or (fx= type frame-renew-ack) (fx= type frame-stream-renew-ack))
                    (unless (and round.coordinator? (eq? round.phase 'commit-sent))
                      (raise-io-error connection-renewal-dispatch! "Unexpected renewal ACK"))
                    (if (connection-renewal-install! self round)
                      (connection-renewal-complete! self round)
                      (connection-renewal-fail! self round
                                                (Closed "Stream expired before renewal installation" where: 'connection-renewal-dispatch!)
                                                reason-lifetime)))
                   (else
                    (raise-io-error connection-renewal-dispatch! "Unexpected renewal frame" type))))))
             ((> id scope.last-id)
              (raise-io-error connection-renewal-dispatch! "Response for future renewal round" id)))))))
      (%cv-broadcast! self.renewal-cv)
      (stream-wake-signal! p.wake))))

;; Preparation is the only credential/encoding worker for its charged scope. It
;; never holds parent/stream locks while invoking capability context operations.
(def (connection-renewal-encode! (self   : NetworkConnection)
                                 (round  : RenewalRound)
                                 (type   : :fixnum)
                                 (prefix : :list)
                                 (suffix : :list))
  => :void
  (using (p self.parent :- ConnectionParent)
    (let-values (((protocol scope-seed)
                  (with-stream-io-lock p.mx
                    (connection-renewal-check! self round)
                    (values (if (zero? round.scope.id)
                              proto:/network/connect
                              (ConnectionOpening-protocol (connection-renewal-entry self round.scope)))
                            round.scope.seed))))
      (let (tokens
            (let next-choice ()
              (let (tokens
                    (if round.adaptive?
                      (make-adaptive-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                                 protocol
                                                 round.target round.headroom (current-time-seconds)
                                                 (if (zero? round.scope.id) self.config.connection-ttl self.config.stream-ttl)
                                                 seed: (or round.parent scope-seed))
                      (make-auth-tokens self.candidate.context self.candidate.host self.candidate.peer
                                        proto:/network/connect round.target round.headroom (current-time-seconds) round.parent)))
                (if (pair? tokens) tokens
                    (let-values (((available? parent)
                                  (with-stream-io-lock p.mx
                                    (connection-renewal-check! self round)
                                    (renewal-next-parent! round.operation round.target round.headroom (current-time-seconds)))))
                      (if available?
                        (begin (set! round.parent parent) (next-choice))
                        (begin
                          (with-stream-io-lock p.mx
                            (connection-renewal-fail! self round
                                                      (Closed "No eligible renewal credentials" where: 'connection-renewal-encode!)
                                                      reason-no-credentials))
                          (raise round.error))))))))
        (let* ((base (frame-payload-size type (append prefix [[]] suffix) p.scheduler.limits))
               (protected? (zero? round.scope.id))
               (work
                (with-stream-io-lock p.mx
                  (connection-renewal-check! self round)
                  (unless round.staging-work
                    (raise-context-error connection-renewal-encode! "Missing admitted encoding ownership"))
                  round.staging-work)))
          (using (work :- ConnectionWork)
            (unless (and (eq? work.state 'staging) (fx= work.type type) (fx>= work.size base))
              (raise-context-error connection-renewal-encode! "Invalid admitted encoding ownership"))
            (try
              (let* ((blobs (encode-auth-bundle tokens (fx- work.size (fx- base 4))))
                     (fields (append prefix [blobs] suffix))
                     (size (frame-payload-size type fields p.scheduler.limits)))
                (with-stream-io-lock p.mx
                  (connection-renewal-check! self round)
                  (set! round.tokens (list->vector tokens))
                  (let (unused (fx- work.size size))
                    (set! p.scheduler.control-bytes (fx- p.scheduler.control-bytes unused))
                    (when protected? (set! p.scheduler.renewal-bytes (fx- p.scheduler.renewal-bytes unused))))
                  (set! work.size size)
                  (connection-control-fill! work fields)
                  (set! round.phase (if (renewal-offer? type) 'offer-ready 'auth-ready))
                  (stream-wake-signal! p.wake)))
              (finally
                (with-stream-io-lock p.mx
                  (when (eq? work.state 'staging) (connection-control-cancel! work))
                  (stream-wake-signal! p.wake))))))))))

(def (connection-renewal-await! (self  : NetworkConnection)
                                (round : RenewalRound)
                                (phase : :symbol))
  => :void
  (with-stream-io-lock self.parent.mx
    (let loop ()
      (cond
       ((and (eq? phase 'complete) round.retired?)
        (when round.failed?
          (raise round.error)))
       (else
        (connection-renewal-check! self round)
        (unless (eq? round.phase phase)
          (%cv-wait-relock! self.parent.mx round.cv
                            (seconds->time (min round.deadline self.parent.expire
                                                (connection-renewal-expire self round.scope #t))))
          (loop)))))))

(def (connection-renewal-thread (self  : NetworkConnection)
                                (round : RenewalRound))
  => :void
  (try
    (with-stream-io-lock self.parent.mx (connection-renewal-check! self round))
    (if round.coordinator?
      (begin
        (connection-renewal-encode! self round
                                    (if (zero? round.scope.id) frame-renew-offer frame-stream-renew-offer)
                                    [round.id round.target round.deadline]
                                    (if (zero? round.scope.id) [(if round.adaptive? lease-mode-adaptive lease-mode-fixed)] []))
        (connection-renewal-await! self round 'auth-received)
        (if (zero? round.scope.id)
          (using (selection
                  (select-auth-candidate self.candidate.context
                                         (decode-auth-bundle (##vector-ref round.peer-fields 2))
                                         self.candidate.peer self.candidate.host proto:/network/connect
                                         round.target round.headroom (current-time-seconds)) :- AuthSelection)
            (with-stream-io-lock self.parent.mx
              (connection-renewal-check! self round)
              (if selection.candidate
                (begin
                  (set! round.peer-token selection.candidate.token)
                  (set! round.selected-index selection.candidate.index)
                  (set! round.expire (min round.selected.expire round.peer-token.expire)))
                (connection-renewal-fail! self round
                                          (Closed "Peer renewal authorization refused" where: 'connection-renewal-thread)
                                          selection.reason))))
          (with-stream-io-lock self.parent.mx
            (connection-renewal-check! self round)
            (set! round.expire round.selected.expire)))
        (with-stream-io-lock self.parent.mx
          (connection-renewal-check! self round)
          (unless (and (>= round.expire round.target) (>= round.expire round.headroom)
                       (> round.expire round.old-expire) (> round.expire (current-time-seconds)))
            (connection-renewal-fail! self round
                                      (Closed "Selected renewal credential no longer covers target" where: 'connection-renewal-thread)
                                      reason-lifetime))
          (connection-renewal-check! self round)
          (connection-renewal-send! self round #f
                                    (if (zero? round.scope.id) frame-renew-commit frame-stream-renew-commit)
                                    round.scope.id
                                    (if (zero? round.scope.id) [round.id round.selected-index] [round.id]))
          (set! round.phase 'commit-ready)))
      (let (protocol
            (if (zero? round.scope.id)
              proto:/network/connect
              (with-stream-io-lock self.parent.mx
                (connection-renewal-check! self round)
                (ConnectionOpening-protocol (connection-renewal-entry self round.scope)))))
        (using (selection
                (select-auth-candidate self.candidate.context
                                       (decode-auth-bundle (##vector-ref round.peer-fields 3))
                                       self.candidate.peer self.candidate.host protocol
                                       round.target round.headroom (current-time-seconds)) :- AuthSelection)
          (with-stream-io-lock self.parent.mx
            (connection-renewal-check! self round)
            (if selection.candidate
              (begin
                (set! round.peer-token selection.candidate.token)
                (set! round.selected-index selection.candidate.index)
                (set! round.expire selection.candidate.token.expire))
              (connection-renewal-fail! self round
                                        (Closed "Renewal authorization refused" where: 'connection-renewal-thread)
                                        selection.reason)))
          (if (zero? round.scope.id)
            (begin
              (with-stream-io-lock self.parent.mx
                (connection-renewal-check! self round)
                (let-values (((available? parent)
                              (renewal-next-parent! round.operation round.target round.headroom (current-time-seconds))))
                  (unless available?
                    (raise-io-closed connection-renewal-thread "No renewal credential choices"))
                  (set! round.parent parent)))
              (connection-renewal-encode! self round frame-renew-auth [round.id round.selected-index] []))
            (with-stream-io-lock self.parent.mx
              (connection-renewal-check! self round)
              (connection-renewal-send! self round #f frame-stream-renew-auth round.scope.id
                                        [round.id round.selected-index])
              (set! round.phase 'auth-ready))))))
    (connection-renewal-await! self round 'complete)
    (catch (failure)
      (if (with-stream-io-lock self.parent.mx (or self.parent.closed? self.parent.scheduler.closed?))
        (connection-parent-close! self.parent failure)
        (try
          (with-stream-io-lock self.parent.mx
            (connection-renewal-fail! self round failure reason-internal))
          (catch (fatal) (connection-parent-close! self.parent fatal) (raise fatal)))))
    (finally
      (with-stream-io-lock self.parent.mx
        (when (and round.staging-work (eq? (ConnectionWork-state round.staging-work) 'staging))
          (connection-control-cancel! round.staging-work))
        (set! round.worker-done? #t)
        (%cv-broadcast! self.renewal-cv)
        (stream-wake-signal! self.parent.wake)))))

;; Select the next round only after old preparation/output ownership has retired.
;; It inherits the operation's immutable target and budget, not a new caller clock.
(def (connection-renewal-launch! (self      : NetworkConnection)
                                 (scope     : RenewalScope)
                                 (operation : RenewalOperation))
  => :void
  (let* ((now (current-time-seconds))
         (old (connection-renewal-expire self scope))
         (headroom (auth-headroom now self.config.renewal-timeout)))
    (cond
     ((or (>= now operation.deadline) (< old headroom) (< self.parent.expire headroom))
      (set! operation.finished? #t)
      (set! operation.reason (if (>= now operation.deadline) reason-timeout reason-headroom))
      (set! operation.error (Closed "Renewal no longer has operation headroom" where: 'connection-renewal-launch!)))
     ((or scope.exhausted? (= scope.last-id #xffffffffffffffff))
      (set! scope.exhausted? #t)
      (set! operation.finished? #t)
      (set! operation.retry? #f)
      (set! operation.reason reason-limit)
      (set! operation.error (Closed "Renewal IDs exhausted" where: 'connection-renewal-launch!)))
     ((connection-renewal-slot? self scope)
      (let-values (((available? parent) (renewal-next-parent! operation operation.target headroom now)))
        (cond
         ((not available?)
          (set! operation.finished? #t)
          (when (fxzero? operation.reason)
            (set! operation.reason reason-no-credentials)
            (set! operation.error (Closed "No remaining renewal credential choices" where: 'connection-renewal-launch!))))
         (else
          (let (id (+ scope.last-id 1))
            (set! scope.last-id id)
            (set! operation.retry? #f)
            (connection-renewal-start!
             self (RenewalRound scope: scope id: id target: operation.target deadline: operation.deadline
                                headroom: headroom old-expire: old adaptive?: operation.adaptive?
                                coordinator?: #t operation: operation parent: parent))))))))))

(def (connection-renewal-result! (self    : NetworkConnection)
                                 (request : RenewalRequest)
                                 (status  : :fixnum))
  => :void
  (when (>= (current-time-seconds) request.deadline)
    (set! status reason-timeout))
  (set! request.state (if (fxzero? status) 'succeeded 'failed))
  (set! request.result status)
  (connection-renewal-send! self #f request frame-renew-result 0 [request.id status]))

(def (connection-renewal-settle! (self  : NetworkConnection)
                                 (scope : RenewalScope))
  => :void
  (def (pending? (request : RenewalRequest))
    => :boolean
    (when (and (eq? request.state 'pending) (>= (current-time-seconds) request.deadline))
      (set! request.state 'failed)
      (set! request.error (Timeout "Renewal caller timed out" where: 'connection-renewal-settle!)))
    (eq? request.state 'pending))
  (let (expire (connection-renewal-expire self scope))
    ;; Each pending interest owns its cutoff, even when a longer shared operation
    ;; has installed coverage. Already settled results survive later lock waits.
    (when (and scope.remote-request (eq? scope.remote-request.state 'pending)
               (>= (current-time-seconds) scope.remote-request.deadline))
      (connection-renewal-result! self scope.remote-request reason-timeout))
    (using ((operation scope.operation :? RenewalOperation)
            (wire scope.wire-request :? RenewalRequest))
      (when (and operation operation.finished?)
        (when scope.coordinator?
          ;; A timeout failure belongs to the expired operation's budget, not to
          ;; a later caller whose own deadline extends strictly beyond it (e.g. a
          ;; fresh renewal submitted after an earlier waiter timed out before the
          ;; old worker thread retired its round).
          (let (timeout-failure? (or (fx= operation.reason reason-timeout)
                                     (Timeout? operation.error)))
            (for-each
              (lambda ((request :- RenewalRequest))
                (when (pending? request)
                  (cond
                   ((<= request.target expire) (set! request.state 'succeeded))
                   ((and (<= request.target operation.target)
                         (or (not timeout-failure?)
                             (<= request.deadline operation.deadline)))
                    (set! request.state 'failed)
                    (set! request.error operation.error)))))
              scope.requests)
            (when (and scope.remote-request (eq? scope.remote-request.state 'pending))
              (cond
               ((<= scope.remote-request.target expire)
                (connection-renewal-result! self scope.remote-request reason-ok))
               ((and (<= scope.remote-request.target operation.target)
                     (or (not timeout-failure?)
                         (<= scope.remote-request.deadline operation.deadline)))
                (connection-renewal-result! self scope.remote-request operation.reason))))))
        (set! scope.operation #f))
      (when wire
        (when (and (memq wire.state '(pending sent)) (>= (current-time-seconds) wire.deadline))
          (set! wire.state 'failed)
          (set! wire.error (Timeout "Renewal request expired" where: 'connection-renewal-settle!))
          (when wire.control (connection-control-cancel! wire.control)))
        (when (memq wire.state '(succeeded failed))
          (unless wire.settled?
            (let (wire-timeout? (and (eq? wire.state 'failed)
                                     (or (Timeout? wire.error)
                                         (eqv? wire.result reason-timeout))))
              (for-each
                (lambda ((request :- RenewalRequest))
                  (when (and (pending? request)
                             (if (eq? wire.state 'succeeded)
                               (or (<= request.target wire.target)
                                   (<= request.target expire))
                               (and (<= request.target wire.target)
                                    (or (not wire-timeout?)
                                        (<= request.deadline wire.deadline)))))
                    (set! request.state wire.state)
                    (set! request.error wire.error)))
                scope.requests))
            (set! wire.settled? #t))
          (when (or (not wire.control) (eq? (ConnectionWork-state wire.control) 'released))
            (set! scope.wire-request #f))))
      ;; Terminal wire results may still own output. Reconsider namespace limits
      ;; after settlement without waiting for that borrow or retired worker slots.
      (let (wire-pending? (and scope.wire-request (memq scope.wire-request.state '(pending sent))))
        (when (and (not scope.active) (not scope.deferred) (not wire-pending?)
                   (if scope.coordinator?
                     (= scope.last-id #xffffffffffffffff)
                     (and (zero? scope.id) (= scope.request-id #xffffffffffffffff))))
          (set! scope.exhausted? #t)
          (when scope.operation
            (set! scope.operation.finished? #t)
            (set! scope.operation.retry? #f)
            (set! scope.operation.reason reason-limit)
            (set! scope.operation.error (Closed "Renewal namespace exhausted" where: 'connection-renewal-settle!))
            (set! scope.operation #f)))
        (let (exhausted? (and scope.exhausted? (not scope.active) (not scope.deferred)
                              (not scope.operation) (not wire-pending?)))
          (for-each
            (lambda ((request :- RenewalRequest))
              (when (pending? request)
                (cond
                 ((and (<= request.target expire) (or scope.coordinator? (not wire-pending?)))
                  (set! request.state 'succeeded))
                 (exhausted?
                  (set! request.state 'failed)
                  (set! request.error (Closed "Renewal namespace exhausted" where: 'connection-renewal-settle!))))))
            scope.requests)
          (when (and scope.remote-request (eq? scope.remote-request.state 'pending))
            (cond
             ((<= scope.remote-request.target expire)
              (connection-renewal-result! self scope.remote-request reason-ok))
             (exhausted?
              (connection-renewal-result! self scope.remote-request reason-limit))))))
      (%cv-broadcast! self.renewal-cv))))

;; A positive inter-generation spacing prevents immediate successful-renewal loops
;; on short configured root windows. Capacity waiting does not consume an attempt.
(def (connection-renewal-auto-due (self   : NetworkConnection)
                                  (scope  : RenewalScope)
                                  (expire : :integer))
  => :integer
  (let* ((timeout self.config.renewal-timeout)
         (linked (foldl (lambda ((entry :- ConnectionOpening)
                                 n)
                          (if (and entry.linked? (not entry.done?) (not entry.cancelled?)) (fx1+ n) n)) 0 self.openings))
         (limit self.parent.scheduler.limits.renewing-streams)
         (waves (quotient (+ linked limit -1) limit))
         (trigger (if (zero? scope.id) (max 0 (- expire (+ (* (+ 2 waves) timeout) 1))) 0)))
    (if (= scope.trigger-expire expire)
      (set! scope.trigger (min scope.trigger trigger))
      (begin (set! scope.trigger-expire expire) (set! scope.trigger trigger)))
    (max scope.trigger (+ scope.last-auto-start timeout))))

(def (connection-renewal-request-wire! (self    : NetworkConnection)
                                       (scope   : RenewalScope)
                                       (request : RenewalRequest))
  => :void
  (cond
   ((= scope.request-id #xffffffffffffffff)
    (set! scope.exhausted? #t)
    (set! request.state 'failed)
    (set! request.error (Closed "Renewal request IDs exhausted" where: 'connection-renewal-request-wire!)))
   ((< self.parent.scheduler.control-limit 25)
    (set! request.state 'failed)
    (set! request.error (Closed "Peer control limit too small for renewal request" where: 'connection-renewal-request-wire!)))
   (else
    (let (id (+ scope.request-id 1))
      (using (wire (RenewalRequest target: request.target deadline: request.deadline
                                   adaptive?: request.adaptive? auth: request.auth scope: scope id: id) :- RenewalRequest)
        (connection-renewal-send! self #f wire frame-renew-request 0
                                  [id wire.target wire.deadline
                                      (if wire.adaptive? lease-mode-adaptive lease-mode-fixed)] #f)
        (set! scope.request-id id)
        (set! scope.wire-request wire))))))

;; No IO/crypto/callbacks. The single parent service owns timing and only starts
;; bounded workers. Deferred input has its own original deadline/correlation.
(def (connection-renewal-service! (self     :  NetworkConnection)
                                  (deadline :? :time))
  => (Maybe :time)
  (let ((next deadline) (now (current-time-seconds)))
    (def (wake-at (seconds : :integer))
      (when (and (> seconds now) (or (not next) (< seconds (time->seconds next))))
        (set! next (seconds->time seconds))))
    (for-each
      (lambda ((scope :- RenewalScope))
        (let (expire (connection-renewal-expire self scope))
          (when scope.active
            (connection-renewal-live? self scope.active)
            (when scope.active (wake-at scope.active.deadline)))
          (when scope.deferred
            (cond
             ((or (>= now scope.deferred.deadline) (>= now expire))
              (using (round scope.deferred :- RenewalRound)
                (set! scope.deferred #f)
                (connection-renewal-fail! self round
                                          (Timeout "Deferred renewal expired" where: 'connection-renewal-service!) reason-timeout)))
             ((and (not scope.active) (null? scope.owned))
              (using (round scope.deferred :- RenewalRound)
                (set! scope.deferred #f)
                (if (connection-renewal-slot? self scope)
                  (begin
                    (set! round.headroom (auth-headroom now self.config.renewal-timeout))
                    (set! round.old-expire expire)
                    (set! round.operation (connection-renewal-operation self scope round.target round.deadline
                                                                        round.adaptive? scope.wire-request))
                    (set! scope.operation round.operation)
                    (if (and (>= expire round.headroom) (>= self.parent.expire round.headroom))
                      (connection-renewal-start! self round)
                      (connection-renewal-fail! self round
                                                (Closed "Deferred renewal lacks headroom" where: 'connection-renewal-service!) reason-headroom)))
                  (connection-renewal-fail! self round
                                            (Closed "Deferred renewal lacks capacity" where: 'connection-renewal-service!) reason-limit))))
             (else (wake-at scope.deferred.deadline))))
          (connection-renewal-settle! self scope)
          (for-each (lambda ((request :- RenewalRequest))
                      (when (eq? request.state 'pending) (wake-at request.deadline))) scope.requests)
          (when (and scope.remote-request (eq? scope.remote-request.state 'pending))
            (wake-at scope.remote-request.deadline))
          (when scope.wire-request (wake-at scope.wire-request.deadline))
          (when (and (> expire now) (not scope.exhausted?) (not scope.active) (not scope.deferred))
            (cond
             (scope.operation
              (wake-at scope.operation.deadline)
              (when scope.coordinator? (connection-renewal-launch! self scope scope.operation)))
             (else
              (using (request
                      (let ((local (find (lambda ((q :- RenewalRequest)) (eq? q.state 'pending)) (reverse scope.requests)))
                            (remote (and scope.remote-request (eq? scope.remote-request.state 'pending) scope.remote-request)))
                        (cond ((not local) remote) ((not remote) local)
                              ((< (RenewalRequest-order local) (RenewalRequest-order remote)) local)
                              (else remote)))
                      :? RenewalRequest)
                (cond
                 ((and request (or scope.coordinator? (not scope.wire-request)))
                  (when (connection-renewal-slot? self scope)
                    (if scope.coordinator?
                      (begin
                        (set! scope.operation
                          (connection-renewal-operation self scope (max request.target (+ expire 1))
                                                        (min request.deadline (operation-deadline now self.config.renewal-timeout))
                                                        request.adaptive? request))
                        (connection-renewal-launch! self scope scope.operation))
                      (connection-renewal-request-wire! self scope request))))
                 ((and scope.automatic? (or (zero? scope.id) scope.coordinator?)
                       (or (not (= scope.attempted expire))
                           (and (> scope.id 0) (not (= scope.attempted-target scope.desired))))
                       (or (zero? scope.id) (> scope.desired expire)))
                  (let (due (connection-renewal-auto-due self scope expire))
                    (if (> due now)
                      (wake-at due)
                      (cond
                       ((= expire #xffffffffffffffff) (set! scope.exhausted? #t))
                       ((or (< expire (auth-headroom now self.config.renewal-timeout))
                            (< self.parent.expire (auth-headroom now self.config.renewal-timeout)))
                        (set! scope.attempted expire)
                        (set! scope.attempted-target scope.desired))
                       ((and (not scope.wire-request) (connection-renewal-slot? self scope))
                        (set! scope.attempted expire)
                        (set! scope.attempted-target scope.desired)
                        (set! scope.last-auto-start now)
                        (using (request (RenewalRequest target: (if (zero? scope.id) (+ expire 1) scope.desired)
                                                        deadline: (operation-deadline now self.config.renewal-timeout)
                                                        adaptive?: #t auth: scope.seed scope: scope) :- RenewalRequest)
                          (if scope.coordinator?
                            (begin
                              (set! scope.operation (connection-renewal-operation self scope request.target request.deadline #t request))
                              (set! scope.operation.automatic? #t)
                              (connection-renewal-launch! self scope scope.operation))
                            (connection-renewal-request-wire! self scope request)))))))))))))
          (when scope.operation
            (wake-at scope.operation.deadline))
          ;; Request-ID exhaustion has no operation to trigger the usual end-of-
          ;; pass settlement. Wake every uncovered caller before service sleeps.
          (when (or scope.exhausted? (and scope.operation scope.operation.finished?))
            (connection-renewal-settle! self scope))))
      (connection-renewal-scopes self))
    next))

;; Join only workers that have finished all preparation, outside parent mx. Slots
;; and snapshots retire after both worker completion and all selected IO release.
;; Shutdown supplies joined? only after joining every owned worker itself.
(def (connection-renewal-reap! (self    : NetworkConnection)
                               (joined? : :boolean := #f))
  => :void
  (let (done (with-stream-io-lock self.parent.mx
               (foldl (lambda ((scope :- RenewalScope)
                               result)
                        (foldl (lambda ((round :- RenewalRound)
                                        result)
                                 (if round.worker-done? (cons round result) result)) result scope.owned))
                      [] (connection-renewal-scopes self))))
    (for-each
      (lambda ((round :- RenewalRound))
        (when (and (not joined?) round.worker (not (eq? round.worker (current-thread))))
          (network-thread-join! round.worker))
        (with-stream-io-lock self.parent.mx
          (when (and round.retired?
                     (renewal-controls-released? round
                                                 (lambda ((work :- ConnectionWork)) (eq? work.state 'released))))
            (set! round.scope.owned (remq1 round round.scope.owned))
            (set! round.tokens #())
            (set! round.peer-fields #())
            (set! round.parent #f)
            (stream-wake-signal! self.parent.wake))))
      done)))

(def (connection-renewal-close! (self    : NetworkConnection)
                                (failure : :t))
  => :void
  (for-each
    (lambda ((scope :- RenewalScope))
      (for-each (lambda ((request :- RenewalRequest))
                  (when (eq? request.state 'pending)
                    (set! request.state 'failed)
                    (set! request.error failure))) scope.requests)
      (when scope.wire-request
        (set! scope.wire-request.state 'failed)
        (set! scope.wire-request.error failure))
      (when scope.deferred
        (set! scope.deferred.retired? #t)
        (set! scope.deferred #f))
      (for-each
        (lambda ((round :- RenewalRound))
          (unless round.retired?
            (set! round.retired? #t)
            (set! round.failed? #t)
            (set! round.error failure)
            (set! round.phase 'failed))
          (%cv-broadcast! round.cv))
        scope.owned)
      (set! scope.active #f))
    (connection-renewal-scopes self))
  (%cv-broadcast! self.renewal-cv))
