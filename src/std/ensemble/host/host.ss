;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Ensemble Host ownership, admission and lifecycle
(import :std/actor
        :std/error
        :std/interface
        :std/io/interface
        (only-in :std/log log-errors)
        :std/net/address/types
        (only-in :std/string/uuid uuid-string?)
        :std/sync/channel
        :std/sync/completion
        :std/time/time
        (only-in :std/ensemble/host/addrbook new-client-address-book)
        :std/ensemble/host/addrbook/interface
        :std/ensemble/host/components
        :std/ensemble/host/network
        :std/ensemble/host/supervisor/interface
        :std/ensemble/host/supervisor/proto
        (only-in :std/ensemble/host/supervisor/supervisor
                 new-supervisor normalize-supervisor-config supervisor-shutdown!)
        :std/ensemble/network
        (only-in :std/ensemble/network/thread network-thread-key)
        :std/ensemble/ucan/interface
        (only-in ../address resolve-announcement-ports)
        (only-in ../auth with-agent-authorization)
        (only-in ../network/error raise-resource-limit-exceeded)
        (only-in ../ucan/did normalize-did)
        ./base
        ./config
        ./input
        (only-in ./interface Host Host-actor-host current-host StreamHandler
                 StreamHandler-handle-stream! &StreamHandler-handle-stream!
                 StreamHandler-on-expire &StreamHandler-on-expire
                 StreamHandler-on-remove &StreamHandler-on-remove
                 Resolver-lookup-addresses &Resolver-lookup-addresses)
        (prefix-in ./interface public/)
        ./proto
        ./publisher/interface
        (only-in ./publisher/publisher new-publisher)
        ./resolver/interface
        (only-in ./resolver/resolver new-resolver resolver-quiesce!)
        (only-in ./resolver/util normalize-resolver-config)
        ./sender
        ./util)
(export new-host
        new-host/with-address-book
        call-with-host)

(def (host-remove-entry-names! (self  : local-host)
                               (entry : host-entry))
  => :void
  (for-each
   (lambda ((name :- :string))
     (when (eq? (hash-get self.names name) entry)
       (hash-remove! self.names name)))
   (cons entry.name entry.aliases)))

(def (host-retire-entry! (self  : local-host)
                         (entry : host-entry))
  => :void
  (host-remove-entry-names! self entry)
  (when (eq? (hash-get self.entries entry.thread) entry)
    (hash-remove! self.entries entry.thread)))

(def (host-shadow-timeout)
  => :t
  (+ 1 (random-real)))

(def (host-entry-shadow-thread (self  : local-host)
                               (entry : host-entry))
  => :void
  (let (timed-out '#(timeout))
    (let loop ()
      (let (result
            (with-catch
             (lambda (error)
               (when entry.reservation (set! entry.failure error))
               'completed)
             (lambda ()
               (thread-join! entry.thread (host-shadow-timeout) timed-out))))
        (cond
         ((eq? result timed-out)
          (unless (do-with-lock self.mutex (and self.closed? (not entry.reservation)))
            (loop)))
         (else
          ;; Retirement is the cleanup-complete boundary. After releasing this
          ;; mutex the shadow only returns; it no longer accesses Host state.
          (do-with-lock self.mutex
            (unless self.closed?
              (host-retire-entry! self entry))
            (when entry.reservation
              (when (eq? entry.reservation.peer entry.peer)
                (set! entry.reservation.peer #f))))
          (when entry.reservation
            (-> entry.reservation.owner
                (!ActorExit peer: entry.peer result: result failure: entry.failure)
                proto:supervisor))))))))

(def (host-new-entry! (self : local-host))
  => host-entry
  (let (thread (current-thread))
    (using (state (actor-local-state) :- ActorState)
      (using (entry (host-entry thread: thread name: state.name peer: state.peer
                                aliases: [] shadow: #f) :- host-entry)
        (hash-put! self.entries thread entry)
        (hash-put! self.names entry.name entry)
        ;; The Host mutex remains held until the shadow is stored, so close cannot
        ;; miss an owned worker and the worker cannot inspect partial state.
        (set! entry.shadow
          (spawn-host-thread 'host-actor-shadow (cut host-entry-shadow-thread self entry)))
        entry))))

(def (host-current-entry! (self : local-host))
  => host-entry
  (let (thread (current-thread))
    (cond
     ((hash-get self.entries thread)
      => (lambda ((entry :- host-entry)) entry))
     (else
      (host-new-entry! self)))))

;; Remote-send preparation, to be called on the admission thread before enqueueing.
;; Local delivery does not call this helper. The envelope has moved to Host; source
;; wrappers themselves remain immutable, so replace the envelope field with a Handle.
(def (host-normalize-source! (self     : local-host)
                            (envelope : Envelope))
  => :void
  (do-with-lock self.mutex
    (host-check-live! self host-normalize-source!)
    (cond
     ((LocalActor? envelope.source)
      (using (source envelope.source :- LocalActor)
        (when (thread-dead? source.thread)
          (raise-io-closed host-normalize-source! "source actor is dead"))
        (using (entry
                (cond
                 ((hash-get self.entries source.thread))
                 ((eq? source.thread (current-thread))
                  (host-current-entry! self))
                 (else
                  (raise-contract-violation host-normalize-source!
                                            "non-current source has no Host registration")))
                :- host-entry)
          (set! envelope.source (Handle self.name entry.name)))))
     ((Handle? envelope.source)
      (using (source envelope.source :- Handle)
        (when (equal? source.actor actor:/ensemble/host/root)
          (raise-contract-violation host-normalize-source! "reserved Host source" source.actor))
        (set! envelope.source (Handle self.name source.actor))))
     (else
      (raise-bad-argument host-normalize-source! "LocalActor or Handle source" envelope.source)))))

(def (host-detach-dead-entry! (self  : local-host)
                              (entry : host-entry))
  => :boolean
  (and (thread-dead? entry.thread)
       (begin
         (host-remove-entry-names! self entry)
         #t)))

;; Sending preserves an observed dead entry long enough to distinguish it from
;; an absent name, while still detaching its names for reuse.
(def (host-live-entry-by-name (self          : local-host)
                              (name          : :string)
                              (include-dead? : :boolean := #f))
  => (Maybe host-entry)
  (do-with-lock self.mutex
    (host-check-live! self host-live-entry-by-name)
    (cond
     ((hash-get self.names name)
      => (lambda ((entry :- host-entry))
            (if (and (host-detach-dead-entry! self entry) (not include-dead?))
              #f
              entry)))
     (else #f))))

(def (host-register! (self : local-host) . names)
  => Handle
  (do-with-lock self.mutex
    (host-check-live! self host-register!)
    ;; Only this thread initializes its ActorState. Validation must not create a
    ;; Host entry/shadow, attach aliases, or detach names from dead owners.
    (cond
     ((hash-get self.entries (current-thread))
      => (lambda ((entry :- host-entry))
           (unless entry.visible?
             (raise-context-error host-register! "Supervised actor is not ready")))))
    (using (state (actor-local-state) :- ActorState)
      (for-each
       (lambda ((name : :string))
         (cond
          ((equal? name state.name))
          ((equal? name actor:/ensemble/host/root)
           (raise-bad-argument host-register! "reserved Host service name" name))
          ((uuid-string? name)
           (raise-bad-argument host-register! "reserved canonical actor name" name))
          ((and (hash-key? self.reservations name)
                (using (entry (hash-get self.names name) :? host-entry)
                  (not (and entry (eq? entry.thread (current-thread))))))
           (raise-bad-argument host-register! "actor name is reserved" name))
          ((hash-get self.names name)
           => (lambda ((owner :- host-entry))
                (unless (or (eq? owner.thread (current-thread))
                            (thread-dead? owner.thread))
                  (raise-bad-argument host-register! "actor name already registered" name))))))
       names)
      ;; Still under the same mutex: the validated batch can now be installed.
      (using (entry (host-current-entry! self) :- host-entry)
        (for-each
         (lambda ((name :- :string))
           (unless (eq? (hash-get self.names name) entry)
             (cond
              ((hash-get self.names name)
               => (lambda ((owner :- host-entry))
                    (host-detach-dead-entry! self owner))))
             (hash-put! self.names name entry)
             (set! entry.aliases (cons name entry.aliases))))
         names)
        (Handle self.name entry.name)))))

(def (host-lookup (self : local-host)
                  (name : :string))
  => (Maybe Peer)
  (cond
   ((host-live-entry-by-name self name)
    => (lambda ((entry :- host-entry)) entry.peer))
   (else #f)))

(def (host-map-actors (self : local-host)
                      (proc : :procedure))
  => :list
  (do-with-lock self.mutex
    (host-check-live! self host-actors)
    (let (result [])
      (hash-for-each
       (lambda (_ (entry :- host-entry))
         (when (and entry.visible? (not (host-detach-dead-entry! self entry)))
           (set! result (cons (proc entry) result))))
       self.entries)
      result)))

(def (host-actors (self : local-host))
  => :list
  (host-map-actors self (lambda ((entry :- host-entry)) entry.peer)))

(def (host-actor-info (self : local-host))
  => :list
  (host-map-actors self
    (lambda ((entry :- host-entry))
      (public/ActorInfo handle: (Handle self.name entry.name) aliases: entry.aliases))))

(def (host-local-handle? (self : local-host)
                         (peer : Handle))
  => :boolean
  (or (string-empty? peer.host)
      (equal? (normalize-did peer.host) self.name)))

(def (host-error-target (self   : local-host)
                        (source : Peer))
  => (Maybe LocalActor)
  (cond
   ((LocalActor? source)
    (using (source :- LocalActor)
      (and (not (thread-dead? source.thread)) source)))
   ((Handle? source)
    (using (source :- Handle)
      (and (host-local-handle? self source)
           (cond
            ((host-live-entry-by-name self source.actor)
             => (lambda ((entry :- host-entry)) entry.peer))
            (else #f)))))
   (else #f)))

(def (host-send-error! (self     : local-host)
                        (envelope : Envelope)
                        (message  : :string)
                        (code     : :fixnum))
  => :void
  (log.verbose "Actor envelope dropped" reason: message envelope: envelope)
  (when envelope.continue
    (cond
     ((host-error-target self envelope.source)
      => (lambda ((target : LocalActor))
           (host-deliver-error! target
             (host-error-envelope self envelope message code))))
     (else (void)))))

;; Caller holds the Host mutex. Publication precedes the worker's first lock.
(def (host-new-sender! (self : local-host)
                       (peer : :string))
  => host-sender
  (using (record (host-sender peer: peer channel: (make-channel self.config.outbound-queue-limit)
                             retry-base: (exact self.config.retry-delay-initial)) :- host-sender)
    (hash-put! self.senders peer record)
    record))

(def (host-start-sender! (self : local-host)
                         (record : host-sender))
  => :void
  (set! record.done? #f)
  (set! record.discovered? #f)
  (set! record.phase 'active)
  (set! record.worker
    (spawn-host-thread 'host-actor-sender (cut host-sender-thread self record))))

;; Pressure may lose old history, never bypass a cooldown or an owned handle.
;; Caller holds the Host mutex. Connection reuse itself still uses the peer index.
(def (host-reclaim-peer! (self : local-host)
                         (now : :real))
  => :boolean
  (using (candidate #f :? host-sender)
    (hash-for-each
     (lambda (_ (record :- host-sender))
       (unless record.worker
         (when (and (<= record.cooldown-until now) record.queue-expire
                    (<= record.queue-expire now))
           (host-purge-queue! record now))
         (when (and (not candidate) (fxzero? record.queued)
                    (not (host-has-keepalive? record))
                    (not record.current) (not record.output) (not record.stream)
                    (not record.connection) (<= record.cooldown-until now))
           (set! candidate record))))
     self.senders)
    (and candidate
         (begin
           (hash-remove! self.senders candidate.peer)
           (log.debug "Host peer history evicted" peer: candidate.peer stage: 'retention
                      attempt: candidate.attempts reason: 'pressure)
           #t))))

;; Join outside the mutex, then retire only the exact captured incarnation.
;; Host close may already own the same handles; it retains its failure snapshot.
(def (host-reap-workers! (self    : local-host)
                         (senders : :list)
                         (readers : :list)
                         (tasks   : :list)
                         (attempt : :procedure))
  => :void
  (for-each
   (lambda (entry)
     (using (record (car entry) :- host-sender)
       (let (worker (cdr entry))
         (attempt (lambda () (thread-join! worker)))
         (do-with-lock self.mutex
           (unless self.closed?
             (when (and (eq? (hash-get self.senders record.peer) record)
                        (eq? record.worker worker))
               ;; As before, a close owner observes failures of the
               ;; workers it captured. Completed, reaped delivery work
               ;; is not a lifetime history of close failures.
               (set! record.failure #f)
               (set! record.worker #f)
               (set! record.done? #f)
               (when (and (zero? record.cooldown) (fxzero? record.attempts)
                          (not (host-has-keepalive? record))
                          (fxzero? record.queued) (eq? record.phase 'idle))
                 (hash-remove! self.senders record.peer))))))))
   senders)
  (for-each
   (lambda ((reader :- host-reader))
     (attempt (lambda () (thread-join! reader.thread)))
     (do-with-lock self.mutex
       (unless self.closed?
         (when (eq? (hash-get self.readers reader.stream) reader)
           (hash-remove! self.readers reader.stream)))))
   readers)
  (for-each
   (lambda ((task :- host-handler-task))
     (attempt (lambda () (thread-join! task.thread)))
     (do-with-lock self.mutex
       (unless self.closed? (hash-remove! self.handler-tasks task))))
   tasks))

;; One owned scheduler handles cooldowns, expiration, idle retirement and bounded
;; completed-worker reaping. Selection is under the Host mutex; close and join
;; are outside it. No per-peer timer, completed-thread history or reconnect on idle.
(def (host-scheduler-thread (self : local-host))
  => :void
  (thread-local-set! host-thread-key 'scheduler)
  (def (note-failure! (exn : :t))
    => :void
    (do-with-lock self.mutex
      (unless self.worker-failure (set! self.worker-failure exn)))
    (log.debug "Host scheduler cleanup failed" exception: (exception->string exn)))
  (def (attempt (proc : :procedure))
    => :void
    (with-catch
     (lambda (exn) (unless (io-closed-error? exn) (note-failure! exn)))
     proc)
    (void))
  (with-catch
   (lambda (exn)
     (note-failure! exn)
     ;; A stopped scheduler cannot accept more remote work. Existing workers (or
     ;; a bounded cleanup worker for an inactive queued peer) settle their work;
     ;; explicit Host close still owns global shutdown and dependency closure.
     (do-with-lock self.mutex
       (set! self.scheduler-failed? #t)
       (unless self.closed?
         (hash-for-each
          (lambda (_ (record :- host-sender))
            (set! record.retiring? #t)
            (host-fail-keepalives! record exn all?: #t)
            (set! record.keepalive-connection #f)
            (set! record.keepalive-since #f)
            (cond
             (record.worker (channel-sync record.channel host-sender-wake))
             ((fxpositive? record.queued) (host-start-sender! self record))))
          self.senders))
       (condition-variable-broadcast! self.scheduler-cv)))
   (lambda ()
     (let loop ()
       (let ((streams []) (connections []) (senders []) (readers []) (tasks []) (stop? #f))
         (mutex-lock! self.mutex)
         (unwind-protect!
           (let wait ()
             (if self.closed?
               (set! stop? #t)
               (let* ((now (host-clock))
                      (deadline (+ now host-idle-timeout))
                      (pinned (make-hash-table-eq)))
                 (let (expired [])
                   (hash-for-each
                    (lambda (protocol (registration :- host-handler))
                      (when registration.expire
                        (if (<= registration.expire now)
                          (set! expired (cons protocol expired))
                          (set! deadline (min deadline registration.expire)))))
                    self.handlers)
                   (for-each (lambda ((protocol :- :string))
                               (host-live-handler! self protocol now))
                             expired))
                 (hash-for-each
                  (lambda ((task :- host-handler-task) _)
                    (when task.done? (set! tasks (cons task tasks))))
                  self.handler-tasks)
                 (hash-for-each
                  (lambda (_ (record :- host-sender))
                    (when (and (host-has-keepalive? record) record.keepalive-since)
                      (let (stable (+ record.keepalive-since host-idle-timeout))
                        (if (< now stable)
                          (set! deadline (min deadline stable))
                          (begin
                            (host-reset-recovery! record self.config)
                            ;; Reset once for this continuous connection.
                            (set! record.keepalive-since #f)))))
                    (when (host-has-keepalive? record)
                      (cond
                       ((hash-get self.connections record.peer)
                        => (lambda (connection) (hash-put! pinned connection #t)))))
                    (when (and (not record.waiting?) record.queue-expire
                               (<= record.queue-expire now))
                      (host-purge-queue! record now))
                    (when (and record.queue-expire (not record.waiting?))
                      (set! deadline (min deadline record.queue-expire)))
                    (cond
                     (record.done?
                      (set! senders (cons (cons record record.worker) senders)))
                     ((not record.worker)
                      (when (eq? record.phase 'cooldown)
                        (if (< now record.cooldown-until)
                          (set! deadline (min deadline record.cooldown-until))
                          (begin
                            (set! record.phase 'idle)
                            (set! record.attempts 0)
                            (set! record.retry-at 0)
                            (log.debug "Host peer cooldown expired" peer: record.peer stage: 'cooldown
                                       attempt: 0 reason: 'deadline))))
                      (when (and (eq? record.phase 'idle)
                                 (or (fxpositive? record.queued)
                                     (and (host-has-keepalive? record)
                                          (not record.keepalive-connection))))
                        (host-start-sender! self record))))
                    (if (or record.current (fxpositive? record.queued) record.open-pending?)
                      (begin
                        (when record.connection (hash-put! pinned record.connection #t))
                        (cond
                         ((hash-get self.connections record.peer)
                          => (lambda (connection) (hash-put! pinned connection #t)))))
                      (when (and record.stream (not record.stream-closed?))
                        (let (due (+ record.activity host-idle-timeout))
                          (if (< now due)
                            (set! deadline (min deadline due))
                            (begin
                              (set! record.stream-closed? #t)
                              (set! streams (cons record.stream streams))
                              (channel-sync record.channel host-sender-wake)
                              (log.debug "Host actor stream idle" peer: record.peer stage: 'idle
                                         attempt: record.attempts reason: 'outbound)))))))
                  self.senders)
                 (hash-for-each
                  (lambda (_ (reader :- host-reader))
                    (cond
                     (reader.done? (set! readers (cons reader readers)))
                     (reader.busy? (hash-put! pinned reader.connection #t))
                     ((not reader.retiring?)
                      (let (due (+ reader.activity host-idle-timeout))
                        (if (< now due)
                          (set! deadline (min deadline due))
                          (begin
                            (set! reader.retiring? #t)
                            (set! streams (cons reader.stream streams))
                            (log.debug "Host actor stream idle" peer: (reader.connection.peer)
                                       stage: 'idle attempt: 0 reason: 'inbound)))))))
                  self.readers)
                 (hash-for-each
                  (lambda (connection (activity :- host-activity))
                    (unless (or activity.retiring? (hash-get pinned connection)
                                (fxpositive? activity.opening-streams)
                                (fxpositive? activity.user-streams))
                      (let (due (+ activity.time host-idle-timeout))
                        (if (< now due)
                          (set! deadline (min deadline due))
                          (begin
                            (set! activity.retiring? #t)
                            (set! connections (cons activity.connection connections))
                            (let (peer (activity.connection.peer))
                              (when (eq? (hash-get self.connections peer) connection)
                                (hash-remove! self.connections peer))
                              (log.debug "Host connection idle" peer: peer stage: 'idle
                                         attempt: 0 reason: 'no-pending-work)))))))
                  self.activity)
                 (when (and (null? streams) (null? connections) (null? senders)
                            (null? readers) (null? tasks))
                   (mutex-unlock! self.mutex self.scheduler-cv (seconds->time deadline))
                   (mutex-lock! self.mutex)
                   (wait)))))
           (when (eq? (mutex-state self.mutex) (current-thread)) (mutex-unlock! self.mutex)))
         (unless stop?
           ;; Close all selected IO before joining, including readers blocked in
           ;; headers/drains. Their workers alone release the compression buffers.
           (for-each (lambda ((stream :- Stream)) (attempt (lambda () (stream.close)))) streams)
           (for-each (lambda ((connection :- Connection)) (attempt (lambda () (connection.close)))) connections)
           (host-reap-workers! self senders readers tasks attempt)
           (loop)))))))

;; Bounded outbound admission for already-prepared remote envelopes: canonical
;; Handle endpoints, selected lifetime and canonical source. The envelope and
;; its mutable wrappers are consumed on every outcome. Admission is short and
;; nonblocking: no AddressBook access, dialing, key lookup, signing,
;; serialization or waiting for queue space under the Host mutex. Peer records
;; are bounded by the normalized Host outbound connection ceiling before any
;; worker or buffer exists. Cooldown arrivals join the fresh bounded queue but
;; cannot change its deadline or start a second worker during cleanup.
(def (host-admit-remote! (self     : local-host)
                         (envelope : Envelope))
  => :void
  (let ((refused #f)
        (expired? #f)
        (peer    #f)
        (reply   #f))
    (def (enqueue! (record : host-sender))
      => :boolean
      (and (channel-try-put record.channel (host-outbound envelope reply))
           (begin
             (set! record.queued (fx1+ record.queued))
             (set! record.queue-expire
               (if record.queue-expire (min record.queue-expire envelope.expire) envelope.expire))
             (when (and (not record.worker) (eq? record.phase 'idle))
               (host-start-sender! self record))
             (condition-variable-broadcast! self.scheduler-cv)
             #t)))
    (do-with-lock self.mutex
      (host-check-live! self host-admit-remote!)
      ;; Capture the chosen local reply target after source normalization and
      ;; under liveness checks; it may differ from the sending thread.
      (using (source envelope.source : Handle)
        (cond
         ((hash-get self.names source.actor)
          => (lambda ((entry :- host-entry))
               (unless (host-detach-dead-entry! self entry)
                 (set! reply entry.peer))))))
      (using (dest envelope.dest : Handle)
        (set! peer dest.host)
        (cond
          ;; The public-send observation may be stale after waiting for mutex.
          ((envelope-expired? envelope) (set! expired? #t))
          (self.scheduler-failed? (set! refused "remote scheduler unavailable"))
         ((hash-get self.senders dest.host)
          => (lambda ((record :- host-sender))
               (cond
                (record.retiring?
                 (set! refused "remote delivery unavailable"))
                ;; channel-try-put is nonblocking; #f means the bounded
                ;; per-peer channel is full and the tail is rejected.
                 ((not (enqueue! record))
                  (set! refused "outbound queue full")))))
          ((and (fx>= (hash-length self.senders) self.config.outbound-connections)
                (not (host-reclaim-peer! self (host-clock))))
           (set! refused "outbound peer capacity exhausted"))
         (else
          (let (record (host-new-sender! self dest.host))
            ;; Reserve before the first enqueue can start its worker.
            (enqueue! record))))))
    (cond
     (expired?
      (log.verbose "Actor envelope dropped" peer: peer reason: 'expired envelope: envelope))
     (refused
      (log.debug "Refused outbound envelope" peer: peer reason: refused)
      (log.verbose "Actor envelope dropped" peer: peer reason: refused envelope: envelope)
      (when (and reply envelope.continue)
        (host-deliver-error! reply
          (host-error-envelope self envelope refused
                               host-error-remote-unavailable)))))))

;; Authenticated inbound request refused before actor delivery: a fresh remote
;; !Error from the reserved root identity, using the advertised continuation
;; protocol/grant and original expiration. The reader never registers as an
;; application actor and the already-canonical root source is not rewritten.
;; Errors have no continuation, so refusal or drop cannot recurse; shutdown
;; refusal is logged, never a spurious reader failure.
(def (host-send-remote-error! (self     : local-host)
                              (envelope : Envelope)
                              (message  : :string)
                              (code     : :fixnum))
  => :void
  (when (and envelope.continue (not (envelope-expired? envelope)))
    (with-catch
     (lambda (exn)
       (log.debug "Host remote delivery error refused" exception: (exception->string exn)))
     (lambda ()
       (host-admit-remote! self
         (host-error-envelope self envelope message code))))))

(def (host-send! (self     : local-host)
                 (envelope : Envelope))
  => :void
  (if (do-with-lock self.mutex
          (host-check-live! self host-send!)
          (and (not (envelope-expired? envelope))
               (begin
                 (host-current-entry! self)
                 #t)))
    (cond
     ((LocalActor? envelope.dest)
      (using (dest envelope.dest :- LocalActor)
        (if (thread-dead? dest.thread)
          (host-send-error! self envelope "dead actor" host-error-unknown-actor)
          (unless (envelope-expired? envelope)
            (thread-send dest.thread envelope)))))
     ((Handle? envelope.dest)
      (using ((dest envelope.dest :- Handle)
              (peer-host (if (string-empty? dest.host) "" (normalize-did dest.host)) :- :string))
        (if (or (string-empty? peer-host) (equal? peer-host self.name))
          (cond
           ((host-live-entry-by-name self dest.actor #t)
            => (lambda ((entry :- host-entry))
                 (if (thread-dead? entry.thread)
                   (host-send-error! self envelope "dead actor" host-error-unknown-actor)
                   (unless (envelope-expired? envelope)
                     (thread-send entry.thread envelope)))))
           (else
            (host-send-error! self envelope "unknown actor" host-error-unknown-actor)))
          (begin
            ;; Remote admission owns the envelope and mutable authorization wrappers.
            ;; Canonical peer selection and lifetime assignment happen once on this
            ;; caller thread before any future transport worker can observe it.
            (set! envelope.dest
              (Handle peer-host dest.actor))
            (unless envelope.expire
              (set! envelope.expire
                (+ (current-time-seconds) self.config.message-ttl)))
            (host-normalize-source! self envelope)
            ;; Bounded enqueue transfers the envelope and its mutable wrappers
            ;; to the per-peer sender; ordinary delivery failures return normally
            ;; with a best-effort error through the captured local reply target.
            (host-admit-remote! self envelope)))))
     ((ActorGroup? envelope.dest)
      (host-send-error! self envelope "group delivery unavailable"
                        host-error-unsupported-group))
     (else
       (raise-bad-argument host-send! "invalid peer" envelope.dest)))
    (log.verbose "Actor envelope dropped" reason: 'expired envelope: envelope)))

;; Input has already verified canonical endpoints and application authority.
;; Resolve under the existing registry lock, then recheck the original expiration
;; immediately before enqueue. No actor registration belongs to this worker.
(def (host-dispatch-input! (self     : local-host)
                          (envelope : Envelope))
  => :void
  (let (entry
        (do-with-lock self.mutex
          (and (not self.closed?)
               (using (dest envelope.dest : Handle)
                 (cond
                  ((hash-get self.names dest.actor)
                   => (lambda ((entry :- host-entry))
                        (and (not (host-detach-dead-entry! self entry)) entry)))
                  (else #f))))))
    (if entry
      (if (envelope-expired? envelope)
        (log.verbose "Actor envelope dropped" reason: 'expired envelope: envelope)
        (thread-send (host-entry-thread entry) envelope))
      ;; Verified request for a missing/dead actor: replace the 3a staging drop
      ;; with a fresh authorized remote !Error through bounded outbound admission.
      (begin
        (log.verbose "Actor envelope dropped" reason: 'no-local-target envelope: envelope)
        (host-send-remote-error! self envelope "unknown actor" host-error-unknown-actor)))))

;; First acquire the lock: the admission callback publishes reader.thread before
;; unlocking. Only this worker releases its active input wrappers.
(def (host-input-thread (self   : local-host)
                        (reader : host-reader))
  => :void
  (thread-local-set! host-thread-key 'reader)
  (let ((input #f) (transferred? #f))
    (def (record-failure (exn : :t))
      => :void
      (unless reader.failure
        (set! reader.failure exn))
      (log.debug "Host actor reader construction/cleanup failed"
                 exception: (exception->string exn)))
    (with-catch
     record-failure
     (lambda ()
        (when (do-with-lock self.mutex (and (not self.closed?) (not reader.retiring?)))
         (set! transferred? #t)
         (set! input (open-actor-input reader.stream self.config.maximum-message-size
                                      self.context self.name))
         (let loop ()
            (unless (do-with-lock self.mutex (or self.closed? reader.retiring?))
             (let-values (((status value) (actor-input-receive! input)))
               (case status
                   ((received)
                    ;; Verification is complete. Only this dispatch interval pins
                    ;; the stream/connection; header reads, decode/auth work and
                    ;; rejected-frame drains do not prevent idle retirement.
                     (if (do-with-lock self.mutex
                            (and (not self.closed?) (not reader.retiring?)
                                 (not (envelope-expired? value))
                                 (begin (set! reader.busy? #t) #t)))
                      (let (handled? #f)
                        (unwind-protect!
                          (begin
                            (log.verbose "Actor envelope received" envelope: value)
                            (host-dispatch-input! self value)
                            (set! handled? #t))
                          (do-with-lock self.mutex
                            (set! reader.busy? #f)
                            (when (and handled? (not (envelope-expired? value)))
                              (set! reader.activity (host-clock))
                              (cond
                               ((hash-get self.activity reader.connection)
                                => (lambda ((activity :- host-activity))
                                     (set! activity.time reader.activity)))))
                             (condition-variable-broadcast! self.scheduler-cv))))
                       (log.verbose "Actor envelope dropped" reason: 'inactive-input envelope: value))
                    (loop))
                  ((unauthorized)
                   (host-send-remote-error! self value "authorization required" actor-error-auth-required)
                   (loop))
                  ((rejected)
                   (log.debug "Rejected inbound actor frame"
                              peer: (Connection-peer (reader.stream.connection))
                              stream: (reader.stream.id))
                   (log.verbose "Actor frame rejected" exception: (exception->string value))
                   (loop))
                  ((failed)
                   (log.debug "Inbound actor stream failed"
                              peer: (Connection-peer (reader.stream.connection))
                              stream: (reader.stream.id))
                   (log.verbose "Actor input failure" exception: (exception->string value)))
                 ((eof) (void)))))))))
    ;; Keep the first failure; retirement follows caught cleanup.
    (with-catch record-failure
      (lambda ()
        (if input
          (actor-input-close! input)
          (unless transferred? (reader.stream.close)))))
    (do-with-lock self.mutex
      (set! reader.done? #t)
      (condition-variable-broadcast! self.scheduler-cv)))
  ;; The scheduler/closer retains the handle until join; no further state access.
  (void))

;; Caller holds the Host mutex. Both normal close and failed construction use
;; this ownership snapshot; no scheduler/worker may publish new work afterward.
(def (host-stop-locked! (self : local-host))
  => :void
  (set! self.closed? #t)
  (set! self.closing-readers (hash-values self.readers))
  (set! self.closing-senders (hash-values self.senders))
  (let (now (host-clock))
    (hash-for-each
     (lambda (_ (registration :- host-handler))
       (host-start-handler-task! self registration.handler #f
         (if (and registration.expire (<= registration.expire now)) 'expire 'remove)))
     self.handlers))
  (hash-clear! self.handlers)
  (set! self.closing-handlers (hash-keys self.handler-tasks))
  (hash-for-each
   (lambda (_ (entry :- host-entry))
     (when entry.shadow
       (set! self.closing-shadows (cons entry.shadow self.closing-shadows))))
   self.entries)
  (for-each
   (lambda ((record :- host-sender))
     (host-fail-keepalives! record
       (Closed "Host is closed" where: 'ensure-connection!) all?: #t)
     (set! record.keepalive-connection #f)
     (set! record.keepalive-since #f)
     (when record.worker (channel-sync record.channel host-sender-wake)))
   self.closing-senders)
  (condition-variable-broadcast! self.scheduler-cv)
  (hash-clear! self.names)
  (hash-clear! self.entries))

;; Network/stream closure precedes these joins. The caller supplies its existing
;; first-failure collector so all workers are attempted after a cleanup failure.
(def (host-join-workers! (self : local-host)
                         (cleanup : :procedure))
  => :void
  (when self.scheduler-worker
    (cleanup (lambda () (thread-join! self.scheduler-worker))))
  (for-each
   (lambda ((task :- host-handler-task))
     (cleanup (lambda () (thread-join! task.thread))))
   self.closing-handlers)
  (for-each
   (lambda ((record :- host-sender))
     (cleanup
      (lambda ()
        (when record.worker (thread-join! record.worker))
        ;; A completed cooldown worker may have left a fresh arrival queue.
        ;; With Network/scheduler stopped and the worker joined, abandon it
        ;; explicitly before releasing the borrowed dependencies.
        (do-with-lock self.mutex
          (let loop ()
            (let (item (channel-try-get record.channel #f))
              (when item
                (unless (eq? item host-sender-wake)
                  (log.verbose "Actor envelope dropped" peer: record.peer reason: 'shutdown
                               envelope: (host-outbound-envelope item)))
                (loop))))
          (set! record.queued 0)
          (set! record.queue-expire #f))
        (when record.failure (raise record.failure)))))
   self.closing-senders)
  (for-each
   (lambda ((reader :- host-reader))
     (cleanup
      (lambda ()
        (thread-join! reader.thread)
        (when reader.failure (raise reader.failure)))))
   self.closing-readers)
  (cleanup (lambda () (when self.worker-failure (raise self.worker-failure))))
  (cleanup
   (lambda ()
     (let (shadows self.closing-shadows)
       (for-each
        (lambda (shadow) (cleanup (lambda () (thread-join! shadow))))
        shadows)))))

;; Run lifecycle operations in a fresh actor so they inherit the right Host
;; without initializing or changing the caller's cached ActorState. The wrapper
;; retains failures before spawn-host-thread's logger.
(def (call-with-host-lifecycle (self : local-host)
                               (name : :symbol)
                               (thunk : :procedure))
  => :void
  (let* ((failure #f)
         (worker
          (parameterize ((current-host self.this)
                         (current-actor-host self.actor-host))
            (spawn-host-thread name
              (lambda ()
                (thread-local-set! host-thread-key 'lifecycle)
                (with-catch
                 (lambda (error) (set! failure error))
                 thunk))))))
    (thread-join! worker)
    (when failure (raise failure))))

(def (host-close-resolver! (self : local-host))
  => :void
  (when self.resolver
    (call-with-host-lifecycle self 'host-resolver-close
      (lambda ()
        (with-first-error (cleanup failed? failure)
          ;; Drain detached handlers even if the owner reports a failure.
          (cleanup (lambda () (self.resolver.close)))
          (cleanup (lambda () (resolver-quiesce! self.resolver)))
          (when failed? (raise failure)))))))

(def (host-close-publisher! (self : local-host))
  => :void
  (when self.publisher
    (call-with-host-lifecycle self 'host-publisher-close
      (lambda () (self.publisher.close)))))

;; Stop dependencies that can still access Host state before joining workers.
;; The supplied cleanup policy either collects errors (normal close) or logs them
;; while preserving the constructor's primary failure.
(def (host-stop-workers! (self    : local-host)
                         (cleanup : :procedure))
  => :void
  (cleanup (lambda () (host-close-publisher! self)))
  (cleanup (lambda () (when self.network (self.network.close))))
  (cleanup (lambda () (host-close-resolver! self)))
  (host-join-workers! self cleanup))

;; All workers have joined. Called under the Host mutex so completed callbacks
;; and a concurrent close observer see one retirement transition.
(def (host-clear-workers! (self : local-host))
  => :void
  (set! self.closing-shadows [])
  (set! self.closing-readers [])
  (set! self.closing-senders [])
  (set! self.closing-handlers [])
  (hash-clear! self.handler-tasks)
  (set! self.scheduler-worker #f)
  (hash-clear! self.senders)
  (hash-clear! self.readers)
  (hash-clear! self.connections)
  (hash-clear! self.activity))

(def (host-close! (self : local-host))
  => :void
  ;; Network.close cannot join its invoking worker, even on another Network.
  ;; Check before publishing closure or acquiring the Host's shutdown locks.
  (let (worker (or (thread-local-get host-thread-key)
                  (thread-local-get network-thread-key)))
    (when worker
      (raise-contract-violation host-close! "Host close from an owned worker" worker)))
  ;; Keep dependencies usable during cooperative child cleanup. A timeout leaves
  ;; the Host open but refuses new supervised admission; close can be retried.
  (let (supervisor
        (do-with-lock self.mutex
          (set! self.stopping? #t)
          self.supervisor))
    (when supervisor
      (call-with-host-lifecycle self 'host-supervisor-close
        (lambda () (supervisor-shutdown! supervisor)))))
  (let (owner?
        (do-with-lock self.mutex
          (and (not self.closed?)
               (begin
                  (set! self.close-owner (current-thread))
                  (host-stop-locked! self)
                 #t))))
    (when owner?
      (with-first-error (cleanup failed? failure)
        ;; Never hold the Host lock across owned cleanup or worker joins.
        (host-stop-workers! self cleanup)
        (cleanup (lambda () (when self.address-book (self.address-book.close))))
        (cleanup (lambda () (when self.context (self.context.close))))
        (do-with-lock self.mutex
          (host-clear-workers! self)
          (set! self.close-failed? failed?)
          (set! self.close-error failure)
          (set! self.close-owner #f)
          (set! self.close-done? #t)
          (condition-variable-broadcast! self.close-cv))))
    (do-with-lock self.mutex
      (when (eq? self.close-owner (current-thread))
        (raise-context-error host-close! "Reentrant Host close"))
      (let loop ()
        (unless self.close-done?
          (mutex-unlock! self.mutex self.close-cv)
          (mutex-lock! self.mutex)
          (loop)))
      (when self.close-failed? (raise self.close-error))))
  (void))

;; Network limits still apply. Host separately bounds cleanup-complete readers;
;; the advisory policy callback does not reserve a reader slot.
(def (host-allow-connection? (self : host-network-monitor)
                             (peer : :string)
                             (direction : :fixnum))
  => :boolean
  (do-with-lock self.host.mutex (not self.host.closed?)))

(def (host-on-open-connection (self : host-network-monitor)
                              (conn : Connection))
  => :void
  (do-with-lock self.host.mutex
    (host-check-live! self.host host-on-open-connection)
    ;; Admission precedes Network readiness; connect! still owns that wait.
    (hash-put! self.host.connections (conn.peer) conn)
    (hash-put! self.host.activity conn (host-activity connection: conn time: (host-clock)))
    (condition-variable-broadcast! self.host.scheduler-cv)))

(def (host-on-close-connection (self : host-network-monitor)
                               (conn : Connection))
  => :void
  (do-with-lock self.host.mutex
    (let (peer (conn.peer))
      (cond
       ((hash-get self.host.senders peer)
        => (lambda ((record :- host-sender))
             (when (eq? record.keepalive-connection conn)
               (set! record.keepalive-connection #f)
               (set! record.keepalive-since #f)
               (when record.worker (channel-sync record.channel host-sender-wake)))
             (when (eq? record.connection conn)
               (set! record.connection-closed? #t)))))
      (when (eq? (hash-get self.host.connections peer) conn)
        (hash-remove! self.host.connections peer)))
    (hash-remove! self.host.activity conn)
    (condition-variable-broadcast! self.host.scheduler-cv)))

(def (host-allow-stream? (self : host-network-monitor)
                        (peer : :string)
                        (protocol : :string)
                        (direction : :fixnum))
  => :boolean
  (do-with-lock self.host.mutex
    (and (not self.host.closed?)
         (or (fx= direction DIRECTION-IN) (fx= direction DIRECTION-OUT))
         (or (string=? protocol proto:/ensemble/actor)
             (fx= direction DIRECTION-OUT)
             (and (not self.host.scheduler-failed?)
                  (host-live-handler! self.host protocol (host-clock))
                  #t)))))

(def (host-on-open-stream (self : host-network-monitor)
                          (stream : Stream))
  => :void
  (using (host self.host :- local-host)
    (do-with-lock host.mutex
      (host-check-live! host host-on-open-stream)
      (cond
       ((not (string=? (stream.protocol) proto:/ensemble/actor))
        (using (activity (hash-get host.activity (stream.connection)) :? host-activity)
          (unless (and activity (not activity.retiring?))
            (raise-io-closed host-on-open-stream "Connection retired during stream open"))
          (when (fx= (stream.direction) DIRECTION-IN)
            (using (registration (host-live-handler! host (stream.protocol) (host-clock)) :? host-handler)
              (unless (and registration (not host.scheduler-failed?))
                (raise-io-error host-on-open-stream "No incoming application stream handler"))
              ;; Keep closed streams' executing callbacks charged until cleanup
              ;; and join, rather than relying on Network's live-stream limit.
              (when (fx>= (fx+ (hash-length host.handler-tasks) (hash-length host.readers))
                          host.config.inbound-streams)
                (raise-io-error host-on-open-stream "Host handler capacity exhausted"))
              ;; Network has authorized the stream. Consume under the same lock
              ;; as admission, before publishing its callback. No removal callback:
              ;; ownership passes to this stream, not to a competing cleanup task.
              (when registration.one-shot?
                (hash-remove! host.handlers (stream.protocol)))
              (host-start-handler-task! host registration.handler
                (new-stream-facade stream host.network-facade) 'stream)))
          (set! activity.user-streams (fx1+ activity.user-streams))))
       ((fx= (stream.direction) DIRECTION-IN)
        (when (fx>= (fx+ (hash-length host.readers) (hash-length host.handler-tasks))
                    host.config.inbound-streams)
          (raise-io-error host-on-open-stream "Host reader capacity exhausted"))
        (let (reader (host-reader stream: stream connection: (stream.connection) activity: (host-clock)))
          (hash-put! host.readers stream reader)
          ;; Spawn cannot fail in a viable process. Publish its handle before the
          ;; worker's first Host lock acquisition can proceed.
          (set! (host-reader-thread reader)
            (spawn-host-thread 'host-actor-input (cut host-input-thread host reader)))
          (condition-variable-broadcast! host.scheduler-cv)))
       (else
        ;; Outbound actor streams belong to this Host's senders: register the
        ;; exact stream identity during this prompt open callback so a close
        ;; notification arriving before open-stream! returns is not lost, and
        ;; publishing the returned output cannot overwrite that close state.
        ;; No inbound reader record is created for an outbound stream.
        (using (connection (stream.connection) : Connection)
          (cond
           ((hash-get host.senders (connection.peer))
            => (lambda ((record :- host-sender))
                 (unless (host-sender-open-pending? record)
                   (raise-io-error host-on-open-stream
                                   "Host outbound actor stream has no pending sender"))
                 (set! (host-sender-stream record) stream)))
           (else
            (raise-io-error host-on-open-stream
                            "Host outbound actor stream has no owning sender")))))))))

;; Mark and wake the exact owning sender for its outbound stream; never
;; close ActorOutput wrappers or free sender ownership here. The closed
;; Stream unblocks publication; its worker remains charged through final
;; cleanup, like inbound readers through theirs.
(def (host-on-close-stream (self : host-network-monitor)
                           (stream : Stream))
  => :void
  (using (host self.host :- local-host)
    (do-with-lock host.mutex
      (using (connection (stream.connection) : Connection)
        (if (string=? (stream.protocol) proto:/ensemble/actor)
          (cond
           ((hash-get host.senders (connection.peer))
            => (lambda ((record :- host-sender))
                 (when (eq? record.stream stream)
                   (set! record.stream-closed? #t)
                   (channel-sync record.channel host-sender-wake)))))
          (cond
           ((hash-get host.activity connection)
            => (lambda ((activity :- host-activity))
                 (set! activity.user-streams (fx1- activity.user-streams))
                 ;; Do not refresh activity: the last interest can release an
                 ;; already idle connection for immediate scheduler retirement.
                 (condition-variable-broadcast! host.scheduler-cv)))))))))

(implement NetworkMonitor host-network-monitor
  (allow-connection? __host-allow-connection?)
  (on-open-connection __host-on-open-connection)
  (on-close-connection __host-on-close-connection)
  (allow-stream? __host-allow-stream?)
  (on-open-stream __host-on-open-stream)
  (on-close-stream __host-on-close-stream))

(def (actor-host-name (self : actor-host-facade))
  => :string
  self.host.name)

(def (actor-host-register! (self : actor-host-facade) . names)
  => Handle
  (apply host-register! self.host names))

(def (actor-host-lookup (self : actor-host-facade)
                       (name : :string))
  => (Maybe Peer)
  (host-lookup self.host name))

(def (actor-host-actors (self : actor-host-facade))
  => :list
  (host-actors self.host))

(def (actor-host-send! (self     : actor-host-facade)
                       (envelope : Envelope))
  => :void
  (host-send! self.host envelope))

(implement ActorHost actor-host-facade
  (name __actor-host-name)
  (register! __actor-host-register!)
  (lookup __actor-host-lookup)
  (actors __actor-host-actors)
  (send! __actor-host-send!))

(def (host-actor-host (self : local-host))
  => ActorHost
  self.actor-host)

;; Accessors retain the cached facade after close. Operations on it follow the
;; backend's closed-state contract; retrieving a facade never transfers ownership.
;; Name holds share the registry mutex with ordinary register-actor!. A hold is
;; invisible to lookup and remains owned while a child is stopped or restarting.
(def (host-reserve-actor! (self  : local-host)
                          (name  : :string)
                          (owner : LocalActor))
  => actor-reservation
  (do-with-lock self.mutex
    (host-check-live! self host-reserve-actor!)
    (when self.stopping?
      (raise-io-closed host-reserve-actor! "Host is stopping supervised actors"))
    (when (or (string-empty? name) (uuid-string? name)
              (equal? name actor:/ensemble/host/root))
      (raise-bad-argument host-reserve-actor! "nonreserved service name" name))
    (when (hash-key? self.reservations name)
      (raise-bad-argument host-reserve-actor! "actor name is reserved" name))
    (cond
     ((hash-get self.names name)
      => (lambda ((entry :- host-entry))
           (unless (host-detach-dead-entry! self entry)
             (raise-bad-argument host-reserve-actor! "actor name already registered" name)))))
    (let (hold (actor-reservation name: name owner: owner))
      (hash-put! self.reservations name hold)
      hold)))

;; Only the child initializes its ActorState. The startup handshake publishes
;; its hidden entry and shadow before application code can run or fail.
(def (host-launch-actor! (self   : local-host)
                         (hold   : actor-reservation)
                         (params : ActorParams)
                         (ready  : Completion))
  => LocalActor
  (let (startup (make-completion 'supervised-startup))
    (let (worker
          (spawn-host-thread 'supervised-actor
            (lambda ()
              (thread-local-set! host-thread-key 'supervised)
              (let (entry
                    (with-catch
                     (lambda (error) (completion-error! startup error) #f)
                     (lambda ()
                       (do-with-lock self.mutex
                         (host-check-live! self host-launch-actor!)
                         (when (or self.stopping?
                                   (not (eq? (hash-get self.reservations hold.name) hold))
                                   hold.peer)
                           (raise-io-closed host-launch-actor! "Actor reservation is unavailable"))
                         (using (state (actor-local-state) :- ActorState)
                           (using (entry (host-entry thread: (current-thread) name: state.name
                                                    peer: state.peer aliases: [] shadow: #f
                                                    visible?: #f reservation: hold) :- host-entry)
                             (hash-put! self.entries entry.thread entry)
                             (set! hold.peer entry.peer)
                             (set! entry.shadow
                               (spawn-host-thread 'host-actor-shadow
                                 (cut host-entry-shadow-thread self entry)))
                             (completion-post! startup entry.peer)
                             entry))))))
                (when entry
                  (using (entry :- host-entry)
                    (with-catch
                     (lambda (error) (set! entry.failure error))
                     (lambda () (params.run ready)))))))))
      (with-catch
       (lambda (error) (thread-join! worker) (raise error))
       (lambda () (: (completion-wait! startup) LocalActor))))))

(def (host-publish-actor! (self     : local-host)
                          (hold     : actor-reservation)
                          (peer     : LocalActor)
                          (deadline : :real))
  => :void
  (do-with-lock self.mutex
    (host-check-live! self host-publish-actor!)
    (unless (and (not self.stopping?)
                 (time-seconds-before? deadline)
                 (eq? (hash-get self.reservations hold.name) hold)
                 (eq? hold.peer peer) (not (thread-dead? peer.thread)))
      (raise-io-closed host-publish-actor! "Actor incarnation is no longer publishable"))
    (using (entry (hash-ref self.entries peer.thread) :- host-entry)
      (hash-put! self.names entry.name entry)
      (hash-put! self.names hold.name entry)
      (set! entry.aliases [hold.name])
      (set! entry.visible? #t))))

(def (host-release-actor! (self : local-host)
                          (hold : actor-reservation))
  => :void
  (do-with-lock self.mutex
    (when hold.peer
      (raise-context-error host-release-actor! "Actor has not been joined" hold.name))
    (when (eq? (hash-get self.reservations hold.name) hold)
      (hash-remove! self.reservations hold.name))))

(implement SupervisionRegistry local-host
  (reserve! __host-reserve-actor!)
  (launch! __host-launch-actor!)
  (publish! __host-publish-actor!)
  (release! __host-release-actor!))

(def (host-supervisor (self : local-host))
  => Supervisor
  (do-with-lock self.mutex
    (cond
     (self.supervisor)
     (else
      (host-check-live! self host-supervisor)
      (when self.stopping?
        (raise-io-closed host-supervisor "Host is stopping"))
      (let (supervisor
            (parameterize ((current-host self.this) (current-actor-host self.actor-host))
              (new-supervisor (SupervisionRegistry self) self.supervisor-config)))
        (set! self.supervisor supervisor)
        supervisor)))))

(def (host-network-control (self : local-host))
  => public/NetworkControl
  self.network-control)

;; Explicit calls avoid the known prefixed dotted-dispatch compiler bug: the
;; unprefixed low-level Network has different method slots from public/Network.
(def (control-host (self : network-control-facade))
  => :string
  (public/Network-host self.host.network-facade))

(def (control-peers (self : network-control-facade))
  => :list
  (public/Network-peers self.host.network-facade))

(def (control-connections (self : network-control-facade))
  => :list
  (public/Network-connections self.host.network-facade))

(def (control-streams (self : network-control-facade))
  => :list
  (public/Network-streams self.host.network-facade))

(def (control-listening (self : network-control-facade))
  => :list
  (public/Network-listening self.host.network-facade))

;; Independent, idempotent release. Pending cancellation is used only while an
;; ensure caller unwinds; published handles have already completed successfully.
(def (host-keepalive-close (self : host-keepalive))
  => :void
  (do-with-lock self.host.mutex
    (unless self.closed?
      (set! self.closed? #t)
      (hash-remove! self.record.keepalives self)
      (unless self.active?
        (completion-error! self.completion
          (Closed "Keepalive request closed" where: 'ensure-connection!)))
      (unless (host-has-keepalive? self.record)
        (set! self.record.keepalive-connection #f)
        (set! self.record.keepalive-since #f))
      (when self.record.worker (channel-sync self.record.channel host-sender-wake))
      (condition-variable-broadcast! self.host.scheduler-cv))))

(implement Closer host-keepalive
  (close __host-keepalive-close))

;; All callers join the peer's current recovery, including an existing cooldown.
;; Completion is published only after Network.connect! has established readiness
;; and attached renewable policy. No Host mutex is held while the caller waits.
(def (control-ensure-connection! (self : network-control-facade)
                                 (peer : :string))
  => Closer
  (using (host self.host :- local-host)
    (with-agent-authorization (host.context host.name)
      (host-ensure-connection! host (normalize-did peer)))))

(def (host-ensure-connection! (host : local-host) (peer : :string))
  => Closer
  (let (transferred? #f)
    (using (interest
            (do-with-lock host.mutex
              (host-check-live! host control-ensure-connection!)
              (when host.scheduler-failed?
                (raise-io-error control-ensure-connection! "Host scheduler unavailable"))
              (using (record
                      (or (hash-get host.senders peer)
                          (begin
                            (when (and (fx>= (hash-length host.senders) host.config.outbound-connections)
                                       (not (host-reclaim-peer! host (host-clock))))
                              (raise-resource-limit-exceeded control-ensure-connection!
                                                             "Host peer capacity exhausted"))
                            (host-new-sender! host peer)))
                      :- host-sender)
                (when record.retiring?
                  (raise-io-closed control-ensure-connection! "Peer is retiring" peer))
                (using (interest (host-keepalive host: host record: record) :- host-keepalive)
                  (hash-put! record.keepalives interest #t)
                  (when record.keepalive-connection
                    (host-complete-keepalives! record))
                  (when (and (not record.worker) (eq? record.phase 'idle)
                             (not record.keepalive-connection))
                    (host-start-sender! host record))
                  (when record.worker (channel-sync record.channel host-sender-wake))
                  (condition-variable-broadcast! host.scheduler-cv)
                  interest)))
            :- host-keepalive)
      (unwind-protect!
        (begin
          (completion-wait! interest.completion)
          (do-with-lock host.mutex
            (host-check-live! host control-ensure-connection!)
            (when interest.closed?
              (raise-io-closed control-ensure-connection! "Keepalive interest is closed"))
            (let (handle (Closer interest))
              (set! transferred? #t)
              handle)))
        (unless transferred? (host-keepalive-close interest))))))

;; Called under the Host mutex, which gates the worker until its ownership is
;; published. Callback actors inherit the owning Host, not the registering caller.
(def (host-start-handler-task! (self    : local-host)
                               (handler : StreamHandler)
                               (stream  :? public/Stream)
                               (event   :~ (one-of stream expire remove)))
  => :void
  (using (task (host-handler-task handler: handler stream: stream event: event) :- host-handler-task)
    (hash-put! self.handler-tasks task #t)
    (set! task.thread
      (parameterize ((current-host self.this)
                     (current-actor-host self.actor-host))
        (spawn-host-thread 'host-stream-handler (cut host-handler-thread self task))))))

;; Application callbacks may escape; retain dynamic-wind cleanup. A successful
;; handler may hand off its stream. Failures abort only that stream and are logged
;; by spawn-host-thread after task completion, without failing Host shutdown.
(def (host-handler-thread (self : local-host)
                          (task : host-handler-task))
  => :void
  (thread-local-set! host-thread-key 'handler)
  (do-with-lock self.mutex (void))
  (unwind-protect
    (with-catch
     (lambda (error)
       ;; Use the declared base: prefixed Stream dotted dispatch currently
       ;; reconstructs the unprefixed backend Stream binding in this module.
       (when task.stream
         (using (closer (Closer task.stream) : Closer)
           (log-errors log.debug (closer.close))))
       (raise error))
     (lambda ()
       (case task.event
         ((stream) (task.handler.handle-stream! task.stream))
         ((expire) (task.handler.on-expire))
         ((remove) (task.handler.on-remove)))))
    (do-with-lock self.mutex
      (set! task.done? #t)
      (condition-variable-broadcast! self.scheduler-cv))))

;; Lazy expiration gives admission/removal the same deadline semantics as the
;; scheduler. Removing the entry under the mutex claims its sole notification.
(def (host-live-handler! (self     : local-host)
                         (protocol : :string)
                         (now      : :real))
  => (Maybe host-handler)
  (using (registration (hash-get self.handlers protocol) :? host-handler)
    (if (and registration registration.expire (<= registration.expire now))
      (begin
        (hash-remove! self.handlers protocol)
        (host-start-handler-task! self registration.handler #f 'expire)
        #f)
      registration)))

(def (control-add-stream-handler! (self     : network-control-facade)
                                  (protocol : :string)
                                  (handler  : StreamHandler)
                                  expire: (expire :? :integer := #f)
                                  one-shot: (one-shot? : :boolean := #f))
  => :void
  (when (string=? protocol proto:/ensemble/actor)
    (raise-bad-argument control-add-stream-handler! "Application protocol; actor transport is reserved" protocol))
  (using (host self.host :- local-host)
    (do-with-lock host.mutex
      (host-check-live! host control-add-stream-handler!)
      (when host.scheduler-failed?
        (raise-io-error control-add-stream-handler! "Host scheduler unavailable"))
      (let (now (host-clock))
        (when (and expire (or (not (exact-integer? expire)) (<= expire now)))
          (raise-bad-argument control-add-stream-handler! "Future exact Unix expiration" expire))
        (when (host-live-handler! host protocol now)
          (raise-contract-violation control-add-stream-handler! "Protocol already registered" protocol))
        (hash-put! host.handlers protocol (host-handler handler expire one-shot?))
        (condition-variable-broadcast! host.scheduler-cv)))))

(def (control-remove-stream-handler! (self     : network-control-facade)
                                     (protocol : :string))
  => :boolean
  (using (host self.host :- local-host)
    (do-with-lock host.mutex
      (host-check-live! host control-remove-stream-handler!)
      (using (registration (host-live-handler! host protocol (host-clock)) :? host-handler)
        (and registration
             (begin
               (hash-remove! host.handlers protocol)
               (host-start-handler-task! host registration.handler #f 'remove)
               (condition-variable-broadcast! host.scheduler-cv)
               #t))))))

;; Network owns dialing, admission, authorization and setup deadlines. This caller
;; owns the synchronous open; no Host worker, queue or automatic stream replay.
;; A short connection pin bridges connect readiness and the stream-open callback.
;; Final admission respects an idle-retirement claim already made by the scheduler.
(def (control-open-stream! (self     : network-control-facade)
                           (peer     : :string)
                           (protocol : :string)
                           (auth     :? Token := #f)
                           expire: (expire :? :integer := #f))
  => public/Stream
  (when (string=? protocol proto:/ensemble/actor)
    (raise-bad-argument control-open-stream! "Application protocol; actor transport is reserved" protocol))
  (using (host self.host :- local-host)
    (let* ((peer (normalize-did peer))
           (reuse? (do-with-lock host.mutex
                     (host-check-live! host control-open-stream!)
                     (hash-key? host.connections peer)))
           ;; Import only the distinct public lookup method bindings to retain
           ;; dotted dispatch despite the deferred prefixed-interface core bug.
           (addresses (if reuse? [] (host.resolver-facade.lookup-addresses peer))))
      (using (connection
              (with-agent-authorization (host.context host.name)
                (host.network.connect! peer addresses lease: 'renewable))
              : Connection)
        (def (open)
          => public/Stream
          (using (activity
                  (do-with-lock host.mutex
                    (host-check-live! host control-open-stream!)
                    (using (activity (hash-get host.activity connection) :? host-activity)
                      (unless (and activity (not activity.retiring?))
                        (raise-io-closed control-open-stream! "Connection retired during stream open"))
                      (set! activity.opening-streams (fx1+ activity.opening-streams))
                      activity))
                  : host-activity)
            (unwind-protect
              (new-stream-facade (if expire
                                  (connection.open-stream! protocol auth expire: expire)
                                  (connection.open-stream! protocol auth lease: 'connection))
                                 host.network-facade)
              (do-with-lock host.mutex
                (set! activity.opening-streams (fx1- activity.opening-streams))
                (condition-variable-broadcast! host.scheduler-cv)))))
        (if auth (open)
          (:- (with-agent-authorization (host.context host.name) (open)) public/Stream))))))

(implement
 (public/Network
  (network-control-facade
   (host __control-host)
   (peers __control-peers)
   (connections __control-connections)
   (streams __control-streams)
   (listening __control-listening)))
 (public/NetworkControl
  (network-control-facade
   (ensure-connection! __control-ensure-connection!)
   (open-stream! __control-open-stream!)
   (add-stream-handler! __control-add-stream-handler!)
   (remove-stream-handler! __control-remove-stream-handler!))))

(def (host-resolver (self : local-host))
  => public/Resolver
  self.resolver-facade)

(def (host-capability-context (self : local-host))
  => public/CapabilityContext
  self.context-facade)

(implement
 (Closer
  (local-host
   (close __host-close!)))
 (Host
  (local-host
   (actor-host __host-actor-host)
   (actors __host-actor-info)
   (supervisor __host-supervisor)
   (network-control __host-network-control)
   (resolver __host-resolver)
   (capability-context __host-capability-context))))

;; Defaults follow the supplied book, including books with a shorter maximum
;; registration lifetime. Explicit policy is validated without silently changing it.
(def (host-default-resolver-config (book : AddressBook))
  => ResolverConfig
  (using (limits (book.limits) : AddressBookLimits)
    (ResolverConfig address-book-limits: limits
                    static-answer-lifetime: (min 300 limits.maximum-lifetime))))

;; Open the internal book from Host policy. The aggregate takes ownership on
;; success; failed startup always releases this book, while the supplied context
;; remains caller-owned. The private constructor below also supports internal
;; fault fixtures without exposing an AddressBook argument through the public API.
(def (new-host (host-did : :string)
               (context  : CapabilityContext)
               contact-fallback: (fallback :? :string := #f)
               config: (config : HostConfig := (normalize-host-config (HostConfig)))
               supervisor-config: (supervisor-config : SupervisorConfig
                                    := (using (config config : HostConfig) config.supervisor-config))
               listen: (addresses :~ (list-of? Address?) := [])
               resolver-config: (resolver-config :? ResolverConfig
                                  := (using (config config : HostConfig) config.resolver-config))
               upstreams: (upstreams :~ (list-of? Handle?) := [])
               announced-addresses: (announced-addresses :~ (list-of? Address?) := [])
               aliases: (aliases :~ (list-of? string?) := [])
               registries: (registries :~ (list-of? Handle?) := [])
               publisher-config: (publisher-config :? PublisherConfig
                                   := (and (pair? announced-addresses)
                                           (using (config config : HostConfig) config.publisher-config))))
  => Host
  (using (book (new-client-address-book config.address-book-path fallback
                  (if resolver-config resolver-config.address-book-limits (AddressBookLimits))
                  config.address-book-cleanup-interval)
               : AddressBook)
    (with-catch
     (lambda (exn)
       (log-errors log.error (book.close))
       (raise exn))
     (lambda ()
       (new-host/with-address-book host-did context book
                                  config: config supervisor-config: supervisor-config listen: addresses
                                  resolver-config: resolver-config upstreams: upstreams
                                  announced-addresses: announced-addresses aliases: aliases
                                  registries: registries publisher-config: publisher-config)))))

;; Ownership of supplied components transfers only on successful return. Network
;; borrows them; only Host closes them, after Network and Host workers are done.
;; Explicit configuration is a normalized snapshot, retaining caller ceilings.
(def (new-host/with-address-book (host-did     : :string)
               (context      : CapabilityContext)
               (address-book : AddressBook)
               config: (config : HostConfig := (normalize-host-config (HostConfig)))
               supervisor-config: (supervisor-config : SupervisorConfig
                                    := (using (config config : HostConfig) config.supervisor-config))
               listen: (addresses :~ (list-of? Address?) := [])
               resolver-config: (resolver-config :? ResolverConfig := (host-default-resolver-config address-book))
               upstreams: (upstreams :~ (list-of? Handle?) := [])
               announced-addresses: (announced-addresses :~ (list-of? Address?) := [])
               aliases: (aliases :~ (list-of? string?) := [])
               registries: (registries :~ (list-of? Handle?) := [])
               publisher-config: (publisher-config :? PublisherConfig
                                   := (and (pair? announced-addresses)
                                           (using (config config : HostConfig) config.publisher-config))))
  => Host
  (when (and (not resolver-config) (pair? upstreams))
    (raise-bad-argument new-host "upstreams require an enabled resolver" upstreams))
  (when (and (not publisher-config)
             (or (pair? announced-addresses) (pair? aliases) (pair? registries)))
    (raise-bad-argument new-host "announcements and registries require an enabled publisher"))
  (when publisher-config
    (set! publisher-config (normalize-publisher-config publisher-config (address-book.limits))))
  (when resolver-config
    (set! resolver-config (normalize-resolver-config resolver-config))
    (unless (equal? resolver-config.address-book-limits (address-book.limits))
      (raise-bad-argument new-host "resolver address-book limits match supplied book")))
  (unless (and config.memory-budget
               (positive? config.total-connections) (positive? config.total-streams))
    (raise-bad-argument new-host "normalized HostConfig" config))
  ;; Revalidate the snapshot without resetting custom ceilings to the defaults.
  (set! config (normalize-host-config config
                                     max-connections: config.total-connections
                                     max-streams: config.total-streams))
  (using ((self (local-host (normalize-did host-did)) :- local-host)
          (limits config.network-limits :- NetworkLimits))
    (set! config.supervisor-config (normalize-supervisor-config supervisor-config))
    (set! config.resolver-config resolver-config)
    (set! config.publisher-config publisher-config)
    (set! self.supervisor-config config.supervisor-config)
    (set! self.config config)
    (set! self.resolver-config resolver-config)
    (set! self.monitor (NetworkMonitor (host-network-monitor host: self)))
    ;; Callbacks need these borrowed references during listener startup. Ownership
    ;; still transfers only when construction returns successfully.
    (set! self.context context)
    (set! self.address-book address-book)
    (try
      (set! self.network
        (new-network self.name context self.monitor
                     config: config.network-config
                     limits: (NetworkLimits
                              pending-connections: limits.pending-connections
                              election-history: limits.election-history
                              connection-limits: limits.connection-limits
                              total-connections: (min config.total-connections limits.total-connections)
                              inbound-connections: (min config.inbound-connections limits.inbound-connections)
                              outbound-connections: (min config.outbound-connections limits.outbound-connections)
                              total-streams: (min config.total-streams limits.total-streams)
                              inbound-streams: (min config.inbound-streams limits.inbound-streams)
                               outbound-streams: (min config.outbound-streams limits.outbound-streams))))
      (do-with-lock self.mutex
        (set! self.scheduler-worker
          (spawn-host-thread 'host-scheduler (cut host-scheduler-thread self))))
      ;; Only the new owner inherits these bindings; the construction caller's
      ;; cached actor Host and dynamic parameters are left unchanged.
      (when resolver-config
        (set! self.resolver
          (parameterize ((current-host self.this)
                         (current-actor-host self.actor-host))
            (new-resolver address-book resolver-config upstreams: upstreams))))
      (set! self.network-facade (new-network-facade self.network))
      (set! self.context-facade (new-capability-context-facade context self.name))
      (set! self.resolver-facade (new-resolver-facade address-book self.resolver))
      ;; Listener callbacks may run as soon as listen! returns. All callback-visible
      ;; Host and monitor state is initialized before binding the first address.
      (for-each
       (lambda ((address :- Address)) (self.network.listen! address))
       addresses)
      ;; Publication starts only after every listener is bound. Registry routes
      ;; already belong to the supplied book; explicit announcements are never
      ;; inferred from listening addresses. Lookup upstreams remain independent.
      (when publisher-config
        (set! self.publisher
          (parameterize ((current-host self.this)
                         (current-actor-host self.actor-host))
            (new-publisher address-book publisher-config
                           (resolve-announcement-ports announced-addresses (self.network.listening))
                           aliases registries))))
      (do-with-lock self.mutex
        (when self.scheduler-failed? (raise self.worker-failure))
        self.this)
      (catch (e)
        (begin
          (do-with-lock self.mutex (host-stop-locked! self))
          (host-stop-workers! self (lambda (proc) (log-errors log.error (proc))))
          (do-with-lock self.mutex (host-clear-workers! self))
          ;; Failed construction never transfers these caller-owned components.
          (set! self.resolver #f)
          (set! self.publisher #f)
          (set! self.context #f)
          (set! self.address-book #f)
          (raise e))))))

(def (call-with-host (host  : Host)
                     (thunk : :procedure))
  => :t
  (parameterize ((current-host host)
                 (current-actor-host (host.actor-host)))
    (thunk)))
