;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Ensemble Host shared types and utilities
;;;
;;; The Host implementation is split across modules; this one holds the
;;; concrete state types and the small utilities both the owning Host and
;;; its implementation modules (like the outbound sender) need, so they can
;;; interface without import cycles or forcing everything into one module.
;;; It is private to the Host implementation and not exported by the facade.
(import :std/error
        (only-in :std/log deflogger log-errors)
         :std/actor
         :std/sync/channel
        :std/sync/completion
         :std/list/list-builder
        ../network/interface
        ../ucan/interface
        ./addrbook/interface
        (only-in ./interface Host)
        (prefix-in ./interface public/)
        ./config
        ./resolver/interface
        ./publisher/interface
        :std/ensemble/host/supervisor/interface
        :std/ensemble/host/supervisor/proto
        ./proto
        ./thread
        ./output)
(export (struct-out host-entry)
         (struct-out host-reader)
         (struct-out host-activity)
        (struct-out host-outbound)
        (struct-out host-sender)
        (struct-out local-host)
        (struct-out actor-host-facade)
        (struct-out host-network-monitor)
        (struct-out network-control-facade)
        (struct-out host-handler)
        (struct-out host-handler-task)
        (struct-out host-keepalive)
        host-has-keepalive?
        host-complete-keepalives!
        host-fail-keepalives!
        host-reset-recovery!
        host-thread-key
         host-sender-wake
         host-idle-timeout
         host-clock
         host-capped-double
         host-retry-delay
         host-purge-queue!
        log
         log.debug
         log.verbose
         log.error
        spawn-host-thread
        host-check-live!
        host-error-envelope
        host-deliver-error!)

;; Shared logger; the dotted log.* exports are the deflogger-generated
;; macro bindings, following the ensemble network logger module pattern.
(deflogger log name: "/ensemble/host")

;; Actor threads keep locals in their own slots, not the plain-thread global
;; table. Catch outside the worker body so its cleanup completes before logging.
(def (spawn-host-thread (name  : :symbol)
                        (thunk : :procedure))
  => :thread
  (spawn-actor (lambda () (log-errors log.debug (thunk))) [] name #f))

(defstruct host-entry
  ((thread      :- :thread)
   (name        :  :string)
   (peer        :- LocalActor)
   (aliases     :  :list)
   (shadow      :? :thread)
   (visible?    :  :boolean := #t)
   (reservation :? actor-reservation := #f)
   (failure     :  :t := #f))
  final: #t transparent: #f)

;; Charged through input cleanup and join, not merely Network notification.
(defclass host-reader
  ((stream  :- Stream)
   (connection :- Connection)
   (thread :? :thread := #f)
   (activity : :real)
   (busy? : :boolean := #f)
   (retiring? : :boolean := #f)
   (done? : :boolean := #f)
   (failure : :t := #f))
  final: #t transparent: #f)

(def host-idle-timeout 300)

;; Registrations and callback tasks use the Host mutex. Tasks stay owned through
;; cleanup and join, independently of the lifetime of their registration/stream.
(defstruct host-handler
  ((handler   :- public/StreamHandler)
   (expire    :? :integer)
   (one-shot? :  :boolean))
  final: #t transparent: #f)

(defclass host-handler-task
  ((handler :- public/StreamHandler)
   (stream  :? public/Stream := #f)
   (event   :~ (one-of stream expire remove))
   (thread  :? :thread := #f)
   (done?   :  :boolean := #f))
  final: #t transparent: #f)

;; Separate from the canonical-peer reuse index; keyed by exact Connection.
(defclass host-activity
  ((connection      :- Connection)
   (time            : :real)
   (retiring?       : :boolean := #f)
   (opening-streams : :fixnum := 0)
   (user-streams    : :fixnum := 0))
  final: #t transparent: #f)

;; Control-only trigger for a blocked sender. It travels through channel-sync,
;; which deliberately bypasses the channel limit by contract so a control wake
;; always passes a full queue; the worker's loop-head state check is the gate
;; and stale wakes are idempotent.
(def host-sender-wake 'host-sender-wake)

;; One queued delivery: the owned envelope plus the local error-reply target
;; captured at admission, so later alias rebinding cannot redirect an error.
(defstruct host-outbound
  ((envelope :- Envelope)
   (reply    :? LocalActor))
  final: #t transparent: #f)

;; A peer slot includes active/finishing workers and inactive failure history.
;; The worker owns output; the prompt open callback registers its exact stream.
;; Shared state uses the Host mutex. The bounded channel carries admitted
;; envelopes and control wakes; a blocking dequeue remains charged until claimed.
(defclass host-sender
  ((peer                 :  :string)
   (channel              :- Channel)
   (worker               :? :thread := #f)
   (done?                :  :boolean := #f)
   (phase                :~ (one-of idle active retry cooldown) := 'idle)
   (current              :? host-outbound := #f)
   (queued               :  :fixnum := 0)
   (queue-expire         :? :integer := #f)
   (waiting?             :  :boolean := #f)
   (attempts             :  :fixnum := 0)
   (discovered?          :  :boolean := #f)
   (retry-base           :  :real := 0)
   (retry-at             :  :real := 0)
   (cooldown             :  :real := 0)
   (cooldown-until       :  :real := 0)
   (activity             :  :real := 0)
   ;; Pending requests and live handles share the bounded peer record. The
   ;; confirmed renewable connection is independent of actor-stream ownership.
   (keepalives           :- HashTable := (make-hash-table-eq))
   (keepalive-connection :? Connection := #f)
   (keepalive-since      :? :real := #f)
   (connection           :? Connection := #f)
   (connection-closed?   :  :boolean := #f)
   (stream               :? Stream := #f)
   (output               :? ActorOutput := #f)
   (stream-closed?       :  :boolean := #f)
   (open-pending?        :  :boolean := #f)
   (retiring?            :  :boolean := #f)
   ;; First unexpected output-cleanup failure, inspected only after join.
   (failure              :  :t := #f))
  final: #t transparent: #f)

(defclass local-host
  ((name              :  :string)
   (mutex             :- :mutex)
   (closed?           :  :boolean)
   (close-owner       :? :thread)
   (close-cv          :- :condvar)
   (close-done?       : :boolean)
   (close-failed?     : :boolean)
   (close-error       : :t)
   (context           :? CapabilityContext)
   (address-book      :? AddressBook)
   (resolver          :? Resolver)
   (resolver-config   :? ResolverConfig)
   (publisher         :? Publisher)
   (supervisor        :? Supervisor)
   (supervisor-config :- SupervisorConfig)
   (stopping?         :  :boolean := #f)
   (config            :? HostConfig)
   (network           :? Network)
   (monitor           :? NetworkMonitor)
   (closing-shadows   : :list)
   (readers           :- HashTable)
   (closing-readers   : :list)
   (handlers          :- HashTable)
   (handler-tasks     :- HashTable)
   (closing-handlers  : :list)
   ;; Callback-admitted connections, including those awaiting ready publication.
   ;; Independent of sender ownership; canonical peer DID keys.
   (connections       :- HashTable)
   (activity          :- HashTable)
   (senders           :- HashTable)
   (closing-senders   : :list)
   (scheduler-worker  :? :thread)
   (scheduler-cv      :- :condvar)
   (scheduler-failed? : :boolean)
   (worker-failure    : :t := #f)
   (names             :- HashTable)
   (reservations      :- HashTable)
   (entries           :- HashTable)
   (this              :  Host)
   (actor-host        :- ActorHost)
   (network-facade    :- public/Network)
   (network-control   :- public/NetworkControl)
   (resolver-facade   :- public/Resolver)
   (context-facade    :- public/CapabilityContext))
  final: #t transparent: #f
  constructor: :init!)

(defclass actor-host-facade
  ((host :- local-host))
  final: #t transparent: #f)

(defclass network-control-facade
  ((host :- local-host))
  final: #t transparent: #f)

(defclass host-network-monitor
  ((host :- local-host))
  final: #t transparent: #f)

;; The Host mutex protects membership and state; Completion only carries the
;; initial readiness/failure back to the synchronous ensure-connection! caller.
(defclass host-keepalive
  ((host       :- local-host)
   (record     :- host-sender)
   (completion :- Completion := (make-completion 'host-keepalive))
   (active?    :  :boolean := #f)
   (closed?    :  :boolean := #f))
  final: #t transparent: #f)

(defmethod {:init! local-host}
  (lambda (self (name : :string))
    (set! self.name name)
    (set! self.mutex (make-mutex 'ensemble-host))
    (set! self.close-cv (make-condition-variable 'host-close))
    (set! self.closed? #f)
    (set! self.closing-shadows [])
    (set! self.readers (make-hash-table-eq))
    (set! self.closing-readers [])
    (set! self.handlers (make-hash-table-string))
    (set! self.handler-tasks (make-hash-table-eq))
    (set! self.closing-handlers [])
    (set! self.connections (make-hash-table-string))
    (set! self.activity (make-hash-table-eq))
    (set! self.senders (make-hash-table-string))
    (set! self.closing-senders [])
    (set! self.scheduler-cv (make-condition-variable 'host-scheduler))
    (set! self.scheduler-failed? #f)
    (set! self.worker-failure #f)
    (set! self.names (make-hash-table-string))
    (set! self.reservations (make-hash-table-string))
    (set! self.supervisor-config (SupervisorConfig))
    (set! self.entries (make-hash-table-eq))
    (set! self.actor-host (ActorHost (actor-host-facade host: self)))
    (set! self.network-control (public/NetworkControl (network-control-facade host: self)))
    (set! self.this (Host self))))

;; These peer-state helpers require the Host mutex.
(def (host-has-keepalive? (record : host-sender))
  => :boolean
  (fxpositive? (hash-length record.keepalives)))

(def (host-complete-keepalives! (record : host-sender))
  => :void
  (hash-for-each
   (lambda ((interest :- host-keepalive) _)
     (unless interest.active?
       (set! interest.active? #t)
       (completion-post! interest.completion (void))))
   record.keepalives))

;; Failed initial requests leave no interest. Established handles survive a
;; recovery-cycle failure; aggregate shutdown invalidates those as well.
(def (host-fail-keepalives! (record  : host-sender)
                           (failure : :t)
                           all?: (all? : :boolean := #f))
  => :void
  (let (retired
        (with-list-builder (push!)
          (hash-for-each
           (lambda ((interest :- host-keepalive) _)
             (when (or all? (not interest.active?))
               (set! interest.closed? #t)
               (unless interest.active?
                 (completion-error! interest.completion failure))
               (push! interest)))
           record.keepalives)))
    (for-each (lambda ((interest :- host-keepalive))
                (hash-remove! record.keepalives interest))
              retired)))

;; Publication or five minutes of continuous keepalive readiness resets the
;; full history. Finishing a connection-only cycle resets only its attempt count.
(def (host-reset-recovery! (record : host-sender)
                           (config : HostConfig))
  => :void
  (set! record.attempts 0)
  (set! record.discovered? #f)
  (set! record.retry-base (exact config.retry-delay-initial))
  (set! record.retry-at 0)
  (set! record.cooldown 0)
  (set! record.cooldown-until 0))

;; Exact arithmetic keeps finite configured bounds finite through doubling,
;; jitter and deadline addition. The clock remains absolute Unix wall time.
(def (host-clock)
  => :real
  (using (now (exact (##current-time-point)) :- :real)
    now))

(def (host-capped-double (base : :real)
                         (maximum : :real))
  => :real
  (using (result (min (* 2 (exact base)) (exact maximum)) :- :real)
    result))

(def (host-retry-delay (base : :real))
  => :real
  (let (half (/ (exact base) 2))
    (using (delay (+ half (* half (exact (random-real)))) :- :real)
      delay)))

;; Host mutex held, and no outstanding blocking dequeue. The queue remains a
;; bounded Channel; this pass only removes expired envelopes and control wakes.
(def (host-purge-queue! (record : host-sender)
                        (now : :real))
  => :void
  (set! record.queued 0)
  (set! record.queue-expire #f)
  (let (live
        (with-list-builder (push!)
          (let loop ()
            (let (item (channel-try-get record.channel #f))
              (when item
                (unless (eq? item host-sender-wake)
                  (using ((item :- host-outbound) (envelope item.envelope :- Envelope))
                    (if (envelope-expired? envelope (exact (floor now)))
                      (log.verbose "Actor envelope dropped" peer: record.peer reason: 'expired envelope: envelope)
                      (begin
                        (push! item)
                        (set! record.queued (fx1+ record.queued))
                        (set! record.queue-expire
                          (if record.queue-expire (min record.queue-expire envelope.expire) envelope.expire))))))
                (loop))))))
    (for-each (lambda ((item :- host-outbound)) (channel-try-put record.channel item)) live)))

(def (host-check-live! (self  : local-host)
                       (where : :t))
  => :void
  (when self.closed?
    (raise-io-closed where "Host is closed" self.name)))

;; Fresh wrappers for every generated error; errors carry no continuation,
;; so their own failed delivery cannot recurse.
(def (host-error-envelope (self     : local-host)
                          (envelope : Envelope)
                          (message  : :string)
                          (code     : :fixnum))
  => Envelope
  (using (reply envelope.continue : Continue)
    (Envelope source: (Handle self.name actor:/ensemble/host/root)
              dest: envelope.source
              message: (!Error message code proto:/ensemble/host)
              protocol: reply.protocol
              expire: envelope.expire
              auth: (and reply.auth (Auth auth: reply.auth)))))

;; Direct thread-send outside admission locks, only with a live target and
;; an unexpired original lifetime.
(def (host-deliver-error! (target   : LocalActor)
                          (envelope : Envelope))
  => :void
  (unless (envelope-expired? envelope)
    (unless (thread-dead? target.thread)
      (thread-send target.thread envelope))))
