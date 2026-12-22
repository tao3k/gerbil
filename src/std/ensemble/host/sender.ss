;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Ensemble Host bounded outbound recovery
(import :std/actor
        :std/error
        :std/list/list-builder
        :std/os/error
        (only-in :std/os/socket SocketConnectError?)
        :std/sync/channel
        :std/time/time
        :std/ensemble/network/error
        (only-in ../auth AuthorizationRequired AuthorizationRequired?)
        ../network/interface
        ../ucan/interface
        ./addrbook/interface
        ./auth
        ./base
        ./config
        ./output
        ./proto
        ./resolver/interface
        (only-in ./resolver/resolver resolver-resolve-host/deadline))
(export host-sender-connect
        host-sender-establish!
        host-sender-retryable?
        host-sender-thread)

;; Network owns endpoint/credential fallback. Host retries only failures carrying
;; actual setup provenance, never a context Timeout, unrelated Closed or IOError.
(def (host-sender-retryable? (failure : :t))
  => :boolean
  (and (EstablishmentError? failure)
       (case (EstablishmentError-code failure)
         ((timeout) (EstablishmentTimeout? failure))
         ((connect)
          (let (cause (EstablishmentError-cause failure))
            (and (SocketConnectError? cause)
                 (let (errno (OSError-errno cause))
                   (or (fx= errno ECONNREFUSED) (fx= errno ECONNRESET)
                       (fx= errno ECONNABORTED) (fx= errno EHOSTUNREACH)
                       (fx= errno ENETUNREACH) (fx= errno ENETDOWN)
                       (fx= errno ETIMEDOUT))))))
         (else #f))))

;; Caller holds the Host mutex and has purged expired queued work. An expired
;; current envelope is not a reason to continue establishment on an empty peer.
(def (host-sender-messages? (record : host-sender)
                            (now    : :real))
  => :boolean
  (or (fxpositive? record.queued)
      (and record.current
           (not (envelope-expired? record.current.envelope (exact (floor now)))))))

(def (host-sender-live? (record : host-sender)
                       (now    : :real))
  => :boolean
  (or (host-sender-messages? record now) (host-has-keepalive? record)))

;; Discovery failures never inherit transport retry eligibility, even if the
;; underlying book/RPC raises an IOError or an old resource closes concurrently.
(deferror-class HostDiscoveryError ())
(defraise/context (raise-host-discovery-error where reason cause)
  (HostDiscoveryError "Host discovery failed" irritants: [reason: reason cause: cause]))

;; The sender is already an owned actor. Its local Resolver RPC uses LocalActor
;; delivery, so it neither registers with Host nor blocks admission/callbacks.
;; One query per delivery cycle; tails cannot renew this selected deadline.
(def (host-sender-discover (self : local-host)
                           (record : host-sender))
  => List
  (with-catch
   (lambda (exn)
     (log.debug "Host discovery failed" peer: record.peer stage: 'discovery
                attempt: record.attempts exception: (exception->string exn))
     (raise-host-discovery-error host-sender-discover 'resolution exn))
   (lambda ()
     (let* ((resolver self.resolver)
            (deadline
             (do-with-lock self.mutex
               (unless (and (not self.closed?) (not record.retiring?)
                            (eq? (hash-get self.senders record.peer) record)
                            (eq? record.worker (current-thread))
                            (or record.current (host-has-keepalive? record))
                            resolver (not record.discovered?))
                 (raise-host-discovery-error host-sender-discover 'unavailable #f))
               (set! record.discovered? #t)
               (let (deadline (+ (host-clock) self.resolver-config.maximum-query-duration))
                 (if record.current (min record.current.envelope.expire deadline) deadline))))
            (remaining (- deadline (host-clock))))
       (unless (positive? remaining)
         (raise-host-discovery-error host-sender-discover 'expired #f))
       (log.debug "Host discovery started" peer: record.peer stage: 'discovery
                  attempt: record.attempts deadline: deadline)
       (using (result (resolver-resolve-host/deadline resolver record.peer deadline)
                      : ResolutionResult)
         (log.debug "Host discovery completed" peer: record.peer stage: 'discovery
                    attempt: record.attempts status: result.status)
         ;; Exact ownership and lifetime fence before the dial handoff. Learned
         ;; cache writes may have completed, but cannot resurrect retired work.
         (do-with-lock self.mutex
           (let (now (host-clock))
             (unless (and (not self.closed?) (not record.retiring?)
                          (eq? (hash-get self.senders record.peer) record)
                          (eq? record.worker (current-thread))
                          (eq? self.resolver resolver) (< now deadline))
               (raise-host-discovery-error host-sender-discover 'retired #f))
             (host-purge-queue! record now)
             (unless (host-sender-live? record now)
               (raise-host-discovery-error host-sender-discover 'expired #f))))
         (unless (fx= result.status resolver-result-found)
           (raise-host-discovery-error host-sender-discover
             (if (fx= result.status resolver-result-not-found) 'not-found 'exhausted) #f))
         (let (addresses
               (apply append
                 (map (lambda ((registration :- HostRegistration)) registration.addresses)
                      result.registrations)))
           (when (null? addresses)
             (raise-host-discovery-error host-sender-discover 'no-addresses #f))
           addresses))))))

;; The canonical peer index remains expected O(1). Readiness and renewable
;; attachment still belong to Network.connect!, outside the Host mutex.
(def (host-sender-connect (self : local-host) (record : host-sender))
  => Connection
  (let (existing
        (do-with-lock self.mutex
          (let (connection (hash-get self.connections record.peer))
            (set! record.connection connection)
            (set! record.connection-closed? #f)
            connection)))
    (if existing
      (self.network.connect! record.peer [] lease: 'renewable)
      (let (addrs
            (apply append
              (map (lambda ((registration :- HostRegistration)) registration.addresses)
                   (self.address-book.host-addresses record.peer))))
        (when (null? addrs)
          (set! addrs (host-sender-discover self record)))
        (self.network.connect! record.peer addrs lease: 'renewable)))))

;; One Host attempt includes the entire Network fallback. The worker reserves
;; open ownership before callbacks; a close before open-stream! returns stays
;; observable. Recheck live work between connect and open, without cancelling a
;; Network operation or changing its lease/deadline to an envelope expiration.
(def (host-sender-establish! (self    : local-host)
                            (record  : host-sender)
                            (stream? : :boolean := #t))
  => (Values :symbol :t)
  (let (transferred? #f)
   (with-catch
   (lambda (exn)
     (log.debug "Host actor sender setup failed" peer: record.peer
                stage: 'establish attempt: record.attempts reason: 'error
                exception: (exception->string exn))
     (let (status
           (do-with-lock self.mutex
             (set! record.open-pending? #f)
             ;; ActorOutput owns cleanup once its constructor has been entered,
             ;; including constructor failure. Do not attempt that close again.
             (when transferred? (set! record.stream #f))
             (cond
              ((or self.closed? record.retiring?) 'terminal)
              ((or (HostDiscoveryError? exn) (AuthorizationFailure? exn)
                   (AdmissionRefused? exn) (ResourceLimitExceeded? exn)) 'failed)
              ((host-sender-retryable? exn) 'retry)
              ((EstablishmentError? exn) 'failed)
              ;; This is replacement of a positively observed stale resource,
              ;; not classification of a generic IOError as transient. Unknown
              ;; exceptions still end the cycle.
              ((and (io-error? exn) (or record.stream-closed? record.connection-closed?))
               'stale)
              (else 'failed))))
       (values status exn)))
   (lambda ()
     (if (do-with-lock self.mutex
           (and (not self.closed?) (not record.retiring?)
                (begin (set! record.open-pending? #t) #t)))
       (using (connection (host-sender-connect self record) : Connection)
         (let (state
               (do-with-lock self.mutex
                 (unless (eq? record.connection connection)
                   (set! record.connection-closed? #f))
                 (set! record.connection connection)
                 (host-purge-queue! record (host-clock))
                 (cond
                  ((or self.closed? record.retiring?) 'terminal)
                  ((not (host-sender-live? record (host-clock))) 'empty)
                  ((hash-get self.activity connection)
                   => (lambda ((activity :- host-activity))
                        (if (or activity.retiring?
                                (and (host-has-keepalive? record)
                                     (not (eq? (hash-get self.connections record.peer) connection))))
                          'stale
                          (begin
                            (when (host-has-keepalive? record)
                              (unless (eq? record.keepalive-connection connection)
                                (set! record.keepalive-connection connection)
                                (set! record.keepalive-since (host-clock)))
                              (host-complete-keepalives! record)
                              (condition-variable-broadcast! self.scheduler-cv))
                            'open))))
                  (else (if (host-has-keepalive? record) 'stale 'open)))))
           (if (not (eq? state 'open))
             (begin
               (do-with-lock self.mutex (set! record.open-pending? #f))
               (values state #f))
             (if (or (not stream?)
                     (not (do-with-lock self.mutex (host-sender-messages? record (host-clock)))))
               (begin
                 (do-with-lock self.mutex (set! record.open-pending? #f))
                 (values (if stream? 'empty 'connected) connection))
               ;; Network negotiates and renews actor authority on this stream.
               ;; An authorization refusal goes back to the caller before publication.
               (let* ((stream (connection.open-stream! proto:/ensemble/actor lease: 'connection))
                    (closed-early?
                     (do-with-lock self.mutex
                       (unless (eq? record.stream stream) (set! record.stream stream))
                       (set! record.open-pending? #f)
                       record.stream-closed?)))
               (cond
                (closed-early? (values 'stale #f))
                ((do-with-lock self.mutex (or self.closed? record.retiring?))
                 (values 'terminal #f))
                ((not (do-with-lock self.mutex
                        (let (now (host-clock))
                          (host-purge-queue! record now)
                          (host-sender-messages? record now))))
                 (values 'empty #f))
                (else
                 (set! transferred? #t)
                 (values 'ok
                         (open-actor-output stream self.config.maximum-message-size
                                            self.config.actor-output-timeout)))))))))
       (values 'terminal #f))))))

;; One worker owns the current envelope, output and retry wait. Cooldown has no
;; dedicated waiter: after cleanup the shared Host scheduler joins this handle.
;; Every queue/state transition shares the admission mutex, including the item
;; returned by a blocking channel-get. No publication is ever replayed.
(def (host-sender-thread (self : local-host) (record : host-sender))
  => :void
  (thread-local-set! host-thread-key 'sender)
  (let ((failed-cycle? #f) (prepared? #f))
    (def (settle-item! (item : host-outbound) (message : :string)
                       (uncertain? : :boolean := #f) (denied :? AuthorizationRequired := #f))
      => :void
      (using (envelope item.envelope : Envelope)
        (let (closed? (do-with-lock self.mutex self.closed?))
          (log.verbose (if uncertain? "Actor envelope publication uncertain" "Actor envelope dropped")
                       peer: record.peer reason: (if closed? 'shutdown message) envelope: envelope)
          (unless closed?
            (when (and envelope.continue item.reply)
              (with-catch
               (lambda (exn)
                 (log.debug "Host delivery error failed" peer: record.peer exception: (exception->string exn)))
               (lambda ()
                 (using (reply (host-error-envelope self envelope message host-error-remote-unavailable)
                               :- Envelope)
                   (when denied
                     (set! reply.message
                       (!TransportAuthorizationError denied)))
                   (host-deliver-error! item.reply reply)))))))))
    (def (clear-current! (reason :~ (one-of #f expired) := #f))
      => :void
      (do-with-lock self.mutex
        (when (and reason record.current)
          (log.verbose "Actor envelope dropped" peer: record.peer reason: reason
                       envelope: record.current.envelope))
         (set! record.current #f)
         (set! prepared? #f)
         (condition-variable-broadcast! self.scheduler-cv)))
    (def (retire-output!)
      => :void
      (let ((owned #f) (stream #f))
        (do-with-lock self.mutex
          (set! owned record.output)
          (set! stream record.stream)
          (set! record.output #f)
          (set! record.stream #f)
          (set! record.connection #f)
          (set! record.connection-closed? #f)
          (set! record.open-pending? #f)
          (set! record.stream-closed? #f))
        (with-catch
         (lambda (exn)
           (unless (io-closed-error? exn)
             (unless record.failure (set! record.failure exn))
             (log.debug "Host actor sender cleanup failed" peer: record.peer
                        exception: (exception->string exn))))
         (lambda ()
           (cond
            (owned (actor-output-close! owned))
            (stream (Stream-close stream)))))))
    ;; Detachment fixes the cooldown deadline before notifications/cleanup. A new
    ;; bounded channel receives later arrivals, never the failed batch.
    (def (fail-cycle! (reason  :~ (one-of exhausted establishment publication worker shutdown scheduler))
                      (failure : :t := #f))
      => :void
      (set! failed-cycle? #t)
      (when (eq? reason 'exhausted)
        (log.debug "Host actor sender exhausted" peer: record.peer stage: 'establish
                   attempt: record.attempts reason: 'budget))
      (let (items
            (do-with-lock self.mutex
              (set! record.waiting? #f)
              (set! record.phase 'cooldown)
              (host-fail-keepalives! record
                (or failure (IOError "Peer connection unavailable"
                                     where: 'ensure-connection! irritants: [record.peer reason])))
              ;; A verified pre-delivery refusal settles this batch. A caller
              ;; with a new grant must be able to submit immediately.
              (when (AuthorizationRequired? failure)
                (host-reset-recovery! record self.config))
              (unless (or self.closed? (AuthorizationRequired? failure))
                (set! record.cooldown
                  (if (zero? record.cooldown) (exact self.config.cooldown-initial)
                      (host-capped-double record.cooldown self.config.cooldown-maximum)))
                (set! record.cooldown-until (+ (host-clock) record.cooldown))
                (log.debug "Host actor sender cooldown" peer: record.peer stage: 'cooldown
                           attempt: record.attempts reason: reason until: record.cooldown-until))
              (let (items
                    (with-list-builder (push!)
                      (when record.current (push! record.current))
                      (let loop ()
                        (let (next (channel-try-get record.channel #f))
                          (when next
                            (unless (eq? next host-sender-wake) (push! next))
                            (loop))))))
                 (set! record.current #f)
                 (set! prepared? #f)
                 (set! record.queued 0)
                (set! record.queue-expire #f)
                (set! record.channel (make-channel self.config.outbound-queue-limit))
                (condition-variable-broadcast! self.scheduler-cv)
                items)))
        (retire-output!)
        (for-each
         (lambda ((item :- host-outbound))
           (settle-item! item "remote delivery unavailable" #f
                         (and (eq? reason 'establishment) (AuthorizationRequired? failure) failure)))
         items)))
    ;; The wait releases the mutex. Its finalizer must not unlock another owner
    ;; if a synchronous Timeout is raised while the CV wait has released it.
    (def (wait-retry!)
      => :void
      (mutex-lock! self.mutex)
      (unwind-protect!
        (let loop ()
          (let (now (host-clock))
            (host-purge-queue! record now)
            (when (and record.current
                       (envelope-expired? record.current.envelope (exact (floor now))))
              (log.verbose "Actor envelope dropped" peer: record.peer reason: 'expired
                           envelope: record.current.envelope)
               (set! record.current #f)
               (set! prepared? #f))
            (when (and (not self.closed?) (not record.retiring?)
                       (host-sender-live? record now) (< now record.retry-at))
              (set! record.phase 'retry)
              (let (deadline (min record.retry-at (+ now host-idle-timeout)
                                  (if record.current record.current.envelope.expire record.retry-at)
                                  (or record.queue-expire record.retry-at)))
                (mutex-unlock! self.mutex self.scheduler-cv (seconds->time deadline))
                (mutex-lock! self.mutex)
                (loop)))))
        (when (eq? (mutex-state self.mutex) (current-thread)) (mutex-unlock! self.mutex))))
    (def (schedule-retry! (reason :~ (one-of stale-stream retired-output retry stale)))
      => :void
      (if (fx>= record.attempts self.config.recovery-attempts)
        (fail-cycle! 'exhausted)
        (begin
          (retire-output!)
          (do-with-lock self.mutex
            (set! record.retry-at (+ (host-clock) (host-retry-delay record.retry-base)))
            (set! record.retry-base (host-capped-double record.retry-base self.config.retry-delay-maximum))
            (set! record.phase 'retry)
            (log.debug "Host actor sender retry" peer: record.peer stage: 'retry
                       attempt: record.attempts reason: reason until: record.retry-at)
            (condition-variable-broadcast! self.scheduler-cv)))))
    ;; The same locked admission and budget apply to message and keepalive work.
    ;; Only their liveness conditions differ; recheck them after the retry wait.
    (def (begin-attempt! (kind :~ (one-of message peer)))
      => :symbol
      (wait-retry!)
      (do-with-lock self.mutex
        (cond
         ((or self.closed? record.retiring?) 'stop)
         ((if (eq? kind 'message)
            (not record.current)
            (or (not (host-has-keepalive? record)) record.keepalive-connection
                record.current (fxpositive? record.queued)))
          'select)
         ((fx>= record.attempts self.config.recovery-attempts) 'exhausted)
         (else
          (set! record.attempts (fx1+ record.attempts))
          (set! record.phase 'active)
          (log.debug "Host actor sender attempt" peer: record.peer stage: 'establish
                     attempt: record.attempts reason: 'live-work kind: kind)
          'attempt))))
    (def (retry-establishment! (status :~ (one-of retry stale))
                               (failure : :t)
                               (resume : (Fn () :symbol)))
      => :symbol
      (if (fx>= record.attempts self.config.recovery-attempts)
        (begin (fail-cycle! 'exhausted failure) 'stop)
        (begin (schedule-retry! status) (resume))))
    (def (ensure-output!)
      => :symbol
      (begin
        (when (and record.output
                   (or record.stream-closed? record.output.closed?))
          (schedule-retry! 'stale-stream))
        (cond
         (failed-cycle? 'stop)
         (record.output 'ready)
         (else
          (let (state (begin-attempt! 'message))
            (case state
               ((stop) 'stop)
               ((select) 'select)
              ((exhausted)
               (fail-cycle! 'exhausted)
               'stop)
              (else
               (let-values (((status established) (host-sender-establish! self record)))
                 (case status
                   ((ok)
                    (do-with-lock self.mutex
                      (set! record.output established)
                      (unless record.stream
                        (set! record.stream record.output.stream))
                      (set! record.activity (host-clock)))
                     (ensure-output!))
                   ((retry stale)
                    (retry-establishment! status established ensure-output!))
                   ((empty) (retire-output!) 'select)
                   ((terminal) 'stop)
                   (else (fail-cycle! 'establishment established) 'stop))))))))))
    ;; Connection-only work shares the same attempt budget, retry wait and
    ;; cooldown as actor delivery. Successful readiness ends this attempt cycle,
    ;; but preserves the backoff history until publication or stable connectivity.
    (def (ensure-peer!)
      => :symbol
      (let (state (begin-attempt! 'peer))
        (case state
          ((stop) 'stop)
          ((select) 'select)
          ((exhausted) (fail-cycle! 'exhausted) 'stop)
          (else
           (let-values (((status result) (host-sender-establish! self record #f)))
             (case status
               ((connected)
                (do-with-lock self.mutex
                  (set! record.attempts 0)
                  (set! record.discovered? #f)
                  (set! record.retry-at 0))
                'select)
               ((retry stale)
                (retry-establishment! status result ensure-peer!))
               ((empty) 'select)
               ((terminal) 'stop)
               (else (fail-cycle! 'establishment result) 'stop)))))))
    (def (publish-item! (item : host-outbound))
      => :symbol
      (using (envelope item.envelope : Envelope)
        (cond
         ((envelope-expired? envelope)
          (log.verbose "Actor envelope dropped" peer: record.peer reason: 'expired envelope: envelope)
          'next)
         ((do-with-lock self.mutex (or self.closed? record.retiring?)) 'stop)
         (else
           (let ((key #f) (ready? #f))
            (with-catch
             (lambda (exn)
               (log.debug "Host actor sender preparation failed" peer: record.peer
                          stage: 'prepare exception: (exception->string exn)))
             (lambda ()
                (set! key (self.context.get-principal self.name))
                ;; Preparation consumes the hint into wire credentials. Retain
                ;; it across prepublication replacement of the same current item.
                (unless prepared?
                  (prepare-envelope-auth! self.context self.name envelope)
                  (set! prepared? #t))
                (set! ready? #t)))
             (cond
              ((not ready?) (clear-current!) (settle-item! item "remote delivery unavailable") 'next)
             ((do-with-lock self.mutex (or self.closed? record.retiring?)) 'stop)
             ((or record.stream-closed? record.output.closed?) 'replace)
             (else
              (let-values (((status result)
                            (with-catch
                             (lambda (exn) (values 'closed exn))
                             (lambda () (actor-output-send! record.output envelope key)))))
                (case status
                  ((sent)
                   (do-with-lock self.mutex
                     (set! record.activity (host-clock))
                     (when record.connection
                       (cond
                        ((hash-get self.activity record.connection)
                         => (lambda ((activity :- host-activity)) (set! activity.time record.activity)))))
                     (when (or (positive? record.cooldown) (fxpositive? record.attempts))
                       (log.debug "Host actor sender recovery reset" peer: record.peer stage: 'publication
                                  attempt: record.attempts reason: 'sent))
                     (host-reset-recovery! record self.config))
                   (log.verbose "Actor envelope sent" peer: record.peer envelope: envelope)
                   'next)
                  ((expired) 'next)
                  ((uncertain)
                   (log.debug "Host actor sender publication uncertain" peer: record.peer stage: 'publication
                              attempt: record.attempts exception: (exception->string result))
                   (clear-current!)
                   (settle-item! item "remote delivery uncertain" #t)
                   'replace)
                  ((failed)
                   (clear-current!)
                   (settle-item! item "remote delivery unavailable")
                   (if record.output.closed? 'replace 'next))
                  (else
                   (if (or record.stream-closed? record.output.closed?)
                     'replace
                     (begin (fail-cycle! 'publication) 'stop))))))))))))
    (def (select-next!)
      => :t
      (let loop ((pending #f))
        (let (item
              (do-with-lock self.mutex
                (set! record.waiting? #f)
                (when (host-outbound? pending)
                  (set! record.queued (fx1- record.queued))
                  (set! record.current pending))
                (cond
                 ((or self.closed? record.retiring? failed-cycle?) 'stop)
                 (record.current record.current)
                 (record.stream-closed? 'replace)
                 (else
                  (let (next (or pending (channel-try-get record.channel #f)))
                    (cond
                     ((host-outbound? next)
                      (set! record.queued (fx1- record.queued))
                      (set! record.current next)
                      next)
                     (next next)
                     ((and (host-has-keepalive? record) (not record.keepalive-connection))
                      'connect)
                     ((not record.output) 'empty)
                     (else
                      (set! record.queue-expire #f)
                      (set! record.waiting? #t)
                      'wait)))))))
          (cond
           ((eq? item 'wait) (loop (channel-get record.channel)))
           ((eq? item host-sender-wake) (loop #f))
           ((and (host-outbound? item) (envelope-expired? (host-outbound-envelope item)))
            (clear-current! 'expired)
            (loop #f))
           (else item)))))
    (def (run-cycle!)
      => :void
      (let (selection (select-next!))
        (cond
         ((eq? selection 'replace)
           (if (do-with-lock self.mutex
                 (let (now (host-clock))
                   (host-purge-queue! record now)
                   (and (fxpositive? record.attempts) (host-sender-messages? record now))))
             (schedule-retry! 'stale-stream)
             (retire-output!))
           (run-cycle!))
         ((eq? selection 'connect)
          (when (eq? (ensure-peer!) 'select) (run-cycle!)))
         ((host-outbound? selection)
          (case (ensure-output!)
            ((select) (clear-current! 'expired) (run-cycle!))
            ((ready)
             (case (publish-item! selection)
               ((next) (clear-current!) (run-cycle!))
               ((replace) (schedule-retry! 'retired-output) (run-cycle!))
               (else (void))))
            (else (void))))
         (else (void)))))
    (with-catch
     (lambda (exn)
       (log.debug "Host actor sender failed" peer: record.peer stage: 'worker
                  exception: (exception->string exn))
       (unless failed-cycle? (fail-cycle! 'worker exn)))
     run-cycle!)
    (when (and (not failed-cycle?) (or self.closed? record.retiring?))
      (fail-cycle! (if self.closed? 'shutdown 'scheduler)))
    (retire-output!)
    (do-with-lock self.mutex
      (set! record.waiting? #f)
      (set! record.current #f)
      (unless (eq? record.phase 'cooldown) (set! record.phase 'idle))
      (set! record.done? #t)
      (condition-variable-broadcast! self.scheduler-cv)))
  ;; No Host/context/book access after completion publication. The scheduler or
  ;; close owner retains and joins this handle before clearing worker ownership.
  (void))
