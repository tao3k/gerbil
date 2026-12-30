;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Mailbox-owned actor supervision with hard dependencies
(import :std/error
        :std/interface
        :std/actor
        :std/sync/completion
        :std/struct/dag
        :std/time/time
        (only-in :std/log deflogger log-errors)
        (only-in ../base spawn-host-thread host-thread-key)
        ../util
        ./interface
        ./proto)
(export new-supervisor
        normalize-supervisor-config
        supervisor-on-failure!
        supervisor-shutdown!)

(deflogger log name: "/ensemble/host/supervisor")

;; Non-inherited ownership marker, used to reject synchronous ancestor joins.
(def supervisor-scope-key (gensym 'supervisor-scope))
(deftype @supervisor-actor supervisor-actor)
(deftype @supervisor-operation supervisor-operation)

(defclass supervised-child
  ((params           :  ActorParams)
   (hold             :? actor-reservation := #f)
   (peer             :? LocalActor := #f)
   (ready            :? Completion := #f)
   (watcher          :? :thread := #f)
   ;; Only this flag is shared with the readiness waiter, under ready.mx.
   (cancelled?       :  :boolean := #f)
   (state            :~ (one-of waiting starting running stopping stopped failed) := 'stopped)
   (action           :~ (one-of run stop remove failed) := 'stop)
   (operation        :? @supervisor-operation := #f)
   (request          :? Envelope := #f)
   (deadline         :? :real := #f)
   (startup-deadline :  :real := 0)
   (ever-ready?      :  :boolean := #f)
   (restarts         :  :fixnum := 0)
   (result           :  :t := #f)
   (failure          :  :t := #f)))

;; A lifecycle operation owns a dependency closure until cleanup or readiness.
;; Child shutdown still uses ordinary !Shutdown and the Host's joined exit event.
(defclass supervisor-operation
  ((root    :  supervised-child)
   (members :  List)
   (action  :~ (one-of stop restart remove failed))
   (phase   :~ (one-of stopping starting) := 'stopping)
   (request :? Envelope := #f))
  final: #t)

(defclass supervisor-actor
  ((registry         :  SupervisionRegistry)
   (config           :  SupervisorConfig)
   (children         :- HashTable := (make-hash-table-string))
   (incarnations     :- HashTable := (make-hash-table-eq))
   (history          :  List := [])
   (operations       :  List := [])
   (parent           :? @supervisor-actor := #f)
   (name             :? :string := #f)
   (initializer      :? :thread := #f)
   (ready            :? Completion := #f)
   (this             :? Supervisor := #f)
   (owner            :? :thread := #f)
   (peer             :? LocalActor := #f)
   (closing?         :  :boolean := #f)
   (close-deadline   :? :real := #f)
   (close-blocked?   :  :boolean := #f)
   (cleanup-blocked? :  :boolean := #f)
   (stopped?         :  :boolean := #f)
   (failure          :  :t := #f)
   (on-failure       :? :procedure := #f)
   (close-mutex      :- :mutex := (make-mutex 'supervisor-close)))
  final: #t)

(defclass (supervised-supervisor supervised-child)
  ((initialize :  :procedure)
   (config     :  SupervisorConfig)
   (scope      :? supervisor-actor := #f))
  constructor: :init!
  final: #t)

(defmethod {:init! supervised-supervisor}
  (lambda (self params: (params : ActorParams)
                initialize: (initialize : :procedure)
                config: (config : SupervisorConfig))
    (set! self.params params)
    (set! self.initialize initialize)
    (set! self.config config)
    (set! self.state 'stopped)
    (set! self.action 'stop)
    (set! self.startup-deadline 0)
    (set! self.restarts 0)))

;; Adapt subtree startup to the existing Host actor reservation/launch bridge.
;; The closure is called only after launch has installed a fresh scope.
(def (supervisor-new-subtree (params : SupervisorParams))
  => supervised-supervisor
  (let (child #f)
    (set! child
      (supervised-supervisor
       initialize: params.initialize config: (normalize-supervisor-config params.config)
       params:
       (supervisor-normalize-params
        (ActorParams name: params.name restart: params.restart dependencies: params.dependencies
                     startup-timeout: params.startup-timeout shutdown-timeout: params.shutdown-timeout
                     run: (lambda (ready) (supervisor-subtree-thread child ready))))))
    (: child supervised-supervisor)))

(def (supervisor-normalize-params (params : ActorParams))
  => ActorParams
  (for-each
   (lambda ((duration :- :real))
     (unless (positive-finite-real? duration)
       (raise-bad-argument supervisor-normalize-params "positive finite timeout" duration)))
   [params.startup-timeout params.shutdown-timeout])
  (ActorParams name: params.name run: params.run restart: params.restart
               dependencies: params.dependencies
               startup-timeout: (exact params.startup-timeout)
               shutdown-timeout: (exact params.shutdown-timeout)))

;; Specifications only reference existing children and cannot change their edges.
;; Rejecting removal of referenced children preserves this DAG without a second graph.
(def (supervisor-validate-dependencies! (self   : supervisor-actor)
                                        (params : ActorParams))
  => :void
  (let (seen (make-hash-table-string))
    (for-each
     (lambda ((dependency :- :string))
       (when (or (string=? dependency params.name)
                 (hash-key? seen dependency))
         (raise-bad-argument Supervisor.start! "distinct nonself dependency" dependency))
       (using (upstream (hash-get self.children dependency) :? supervised-child)
         (unless (and upstream (not (eq? upstream.action 'remove))
                      (not (and upstream.operation (eq? upstream.operation.action 'remove))))
           (raise-bad-argument Supervisor.start! "configured dependency not being removed" dependency)))
       (hash-put! seen dependency #t))
     params.dependencies)))

(def (supervisor-waiting-for (self  : supervisor-actor)
                              (child : supervised-child))
  => List
  (filter-map
   (lambda ((dependency :- :string))
     (using (upstream (hash-ref self.children dependency) :- supervised-child)
       (and (not (and (eq? upstream.state 'running)
                      (or (not upstream.operation) (eq? upstream.operation.phase 'starting))
                      upstream.peer
                      (not (thread-dead? upstream.peer.thread))))
            dependency)))
   child.params.dependencies))

;; Memoize traversal across all live roots. Stopped intermediaries still carry
;; edges, but shared prerequisite subgraphs are visited only once per wave.
(def (supervisor-live-prerequisites (self : supervisor-actor))
  => StringTable
  (let (blocked (make-hash-table-string))
    (walk-dag
     (lambda (visit)
       (hash-for-each
        (lambda (name (child :- supervised-child))
          (when child.peer (visit name)))
        self.children))
     arrows: (lambda (name)
               (using (child (hash-ref self.children name) :- supervised-child)
                 child.params.dependencies))
     register-arrow: (lambda (_ (dependency :- :string))
                       (hash-put! blocked dependency #t)))
    blocked))

(def (supervisor-status (self  : supervisor-actor)
                        (child : supervised-child))
  => ChildStatus
  (ChildStatus name: child.params.name state: child.state actor: child.peer
               kind: (if (supervised-supervisor? child) 'supervisor 'actor)
               waiting-for: (if (eq? child.state 'waiting) (supervisor-waiting-for self child) [])
               restarts: child.restarts result: child.result failure: child.failure))

(def (supervisor-reply! (request :? Envelope)
                        (result  : :t))
  => :void
  (when (and request request.continue)
    (send-reply! result request)))

(def (supervisor-complete! (child  : supervised-child)
                           (result : :t))
  => :void
  (let (request child.request)
    (set! child.request #f)
    (supervisor-reply! request result)))

;; Completion lacks a cancellable wait. Reuse its mutex/CV and coordinate
;; with lock-free publishers via `completion-prepare-wait!` so cancellation
;; never posts or consumes the child's completion and wakeups are never lost.
(def (supervisor-await-ready (child    : supervised-child)
                              (deadline : :real))
  => :symbol
  (using (ready child.ready :- Completion)
    (mutex-lock! ready.mx)
    (unwind-protect!
      (let loop ()
        (cond
         (child.cancelled? 'cancelled)
         ((not (time-seconds-before? deadline)) 'timeout)
         ((completion-prepare-wait! ready) (if ready.exn 'failed 'ready))
         (else
          (mutex-unlock! ready.mx ready.cv (seconds->time deadline))
          (mutex-lock! ready.mx)
          (loop))))
      (when (eq? (mutex-state ready.mx) (current-thread))
        (mutex-unlock! ready.mx)))))

(def (supervisor-ready-thread (self     : supervisor-actor)
                               (child    : supervised-child)
                               (peer     : LocalActor)
                               (deadline : :real))
  => :void
  (thread-local-set! host-thread-key 'supervisor-ready)
  (let ((status 'failed) (failure #f))
    (with-catch
     (lambda (error) (set! failure error))
     (lambda ()
       (set! status (supervisor-await-ready child deadline))
       (when (eq? status 'failed)
         (using (ready child.ready :- Completion)
           (set! failure ready.exn)))))
    (-> self.peer (!ActorReady peer: peer status: status failure: failure) proto:supervisor)))

(def (supervisor-join-watcher! (child : supervised-child))
  => :void
  (when child.watcher
    (using (ready child.ready :- Completion)
      (do-with-lock ready.mx
        (set! child.cancelled? #t)
        (condition-variable-broadcast! ready.cv)))
    (thread-join! child.watcher)
    (set! child.watcher #f)))

(def (supervisor-start-child! (self  : supervisor-actor)
                              (child : supervised-child))
  => :void
  (unless child.hold
    (set! child.hold (self.registry.reserve! child.params.name self.peer)))
  (set! child.state 'waiting)
  (set! child.action 'run)
  (set! child.deadline #f)
  (set! child.startup-deadline (+ (##current-time-point) child.params.startup-timeout))
  (let (waiting-for (supervisor-waiting-for self child))
    (if (null? waiting-for)
      (supervisor-launch! self child)
      (log.debug "Supervisor child waiting" child: child.params.name
                 waiting-for: waiting-for deadline: child.startup-deadline))))

;; Dependency waiting and readiness share the deadline established at admission.
(def (supervisor-launch! (self  : supervisor-actor)
                         (child : supervised-child))
  => :void
  (when (not (time-seconds-before? child.startup-deadline))
    (raise-io-error Supervisor.start! "Actor startup deadline expired" child.params.name))
  (set! child.ready (make-completion 'actor-ready))
  (set! child.cancelled? #f)
  (set! child.state 'starting)
  (set! child.action 'run)
  (when (supervised-supervisor? child)
    (using (child :- supervised-supervisor)
      (set! child.scope
        (supervisor-actor registry: self.registry config: child.config parent: self name: child.params.name))
      (set! child.scope.this (Supervisor child.scope))))
  ;; The bridge consumes only name/run. Bind the owning scope in every actor,
  ;; including ordinary leaves, without inheriting it into application threads.
  (set! child.peer
    (self.registry.launch! child.hold
      (ActorParams name: child.params.name
                   run: (lambda (ready)
                          (thread-local-set! supervisor-scope-key self)
                          (child.params.run ready)))
      child.ready))
  (when (supervised-supervisor? child)
    (using (child :- supervised-supervisor)
      (set! child.scope.owner child.peer.thread)
      (set! child.scope.peer child.peer)))
  (log.debug "Supervisor child starting" child: child.params.name peer: child.peer
             restart: child.params.restart restarts: child.restarts)
  (hash-put! self.incarnations child.peer child)
  (let ((peer child.peer)
        (deadline child.startup-deadline))
    (set! child.watcher
      (spawn-host-thread 'supervisor-ready
        (cut supervisor-ready-thread self child peer deadline)))))

(def (supervisor-release! (self  : supervisor-actor)
                          (child : supervised-child))
  => :void
  (when child.hold
    (self.registry.release! child.hold)
    (set! child.hold #f)))

;; Called only after the existing Host shadow has joined the child and retired
;; its registration. A timeout never reaches this transition with a live peer.
(def (supervisor-finish-stop! (self  : supervisor-actor)
                              (child : supervised-child))
  => :void
  (set! child.deadline #f)
  (case child.action
    ((remove)
     (supervisor-release! self child)
     (hash-remove! self.children child.params.name)
     (log.debug "Supervisor child removed" child: child.params.name)
     (supervisor-complete! child (!OK #t)))
    (else
     (set! child.state (if (eq? child.action 'failed) 'failed 'stopped))
     (when (and (eq? child.action 'failed) (not child.ever-ready?))
       (supervisor-release! self child))
     (supervisor-complete! child (!OK #t)))))

(def (supervisor-dependent-closure (self : supervisor-actor)
                                   (root : supervised-child))
  => List
  (let ((dependents (make-hash-table-string)) (members []))
    (hash-for-each
     (lambda (_ (child :- supervised-child))
       (for-each
        (lambda ((name :- :string))
          (hash-put! dependents name (cons child.params.name (hash-ref dependents name []))))
        child.params.dependencies))
     self.children)
    (walk-dag
     (lambda (visit) (visit root.params.name))
     arrows: (lambda (name) (hash-ref dependents name []))
     synthetic-attribute: (lambda (name _ __)
                            (set! members (cons (hash-ref self.children name) members))))
    members))

(def (supervisor-forget-operation! (self      : supervisor-actor)
                                   (operation : supervisor-operation)
                                   (result    : :t))
  => :void
  (set! self.operations (remq1 operation self.operations))
  (for-each
   (lambda ((child :- supervised-child)) (set! child.operation #f))
   operation.members)
  (supervisor-reply! operation.request result)
  (set! operation.request #f))

;; A failure cancels replacement, but retains ownership until cleanup finishes.
;; In particular, a late exit after a shutdown timeout never replays a restart.
(def (supervisor-abort-operation! (operation : supervisor-operation)
                                  (failure   : :t)
                                  (action    :~ (one-of stop failed) := 'failed))
  => :void
  (set! operation.action action)
  (set! operation.phase 'stopping)
  (for-each supervisor-join-watcher! operation.members)
  (set! operation.root.failure failure)
  (supervisor-reply! operation.request (!Error (exception->string failure)))
  (set! operation.request #f))

(def (supervisor-operate! (self    : supervisor-actor)
                          (child   : supervised-child)
                          (action  :~ (one-of stop restart remove failed))
                          (request :? Envelope))
  => :void
  ;; Host close owns all remaining cleanup and its aggregate deadline. Late
  ;; failure notifications must not create operations that bypass that ordering.
  (unless self.closing?
    (let ((members (supervisor-dependent-closure self child)) (previous []))
      ;; Intersecting losses share one cleanup operation. Discover the complete
      ;; union before validating a caller or changing any existing operation.
      (let loop ((pending members))
        (unless (null? pending)
          (using (member (car pending) :- supervised-child)
            (if (and member.operation (not (memq member.operation previous)))
              (using (operation member.operation :- supervisor-operation)
                (let (extra (filter (lambda (item) (not (memq item members))) operation.members))
                  (set! previous (cons operation previous))
                  (set! members (append members extra))
                  (loop (append (cdr pending) extra))))
              (loop (cdr pending))))))
      ;; A caller cannot synchronously wait for its own shutdown, including when
      ;; it names a prerequisite instead of itself or lives inside a dependent subtree.
      (when (and request (LocalActor? request.source))
        (using ((source request.source :- LocalActor)
                (message request.message :- !SupervisorRequest))
          (when (find (lambda ((member :- supervised-child))
                        (or (and member.peer (eq? member.peer.thread source.thread))
                            (equal? message.caller member.params.name))) members)
            (raise-contract-violation Supervisor "actor cannot join its dependency closure"))))
      (when (and request (eq? action 'restart)
                 (find (lambda ((operation :- supervisor-operation)) operation.request) previous))
        (raise-context-error Supervisor "dependency operation already pending" child.params.name))
      (for-each
       (lambda ((operation :- supervisor-operation))
         (supervisor-forget-operation! self operation (!Error "dependency operation superseded")))
       previous)
      (let (operation (supervisor-operation root: child members: members action: action request: request))
        (for-each
         (lambda ((member :- supervised-child))
           (supervisor-join-watcher! member)
           (supervisor-complete! member (!Error "actor operation cancelled by dependency shutdown"))
           (set! member.operation operation))
         members)
        (set! self.operations (cons operation self.operations))))))

;; Send only after all live dependents have finished cleanup. The shutdown
;; deadline begins here, rather than while waiting for dependents to stop.
(def (supervisor-stop-child! (self    : supervisor-actor)
                             (child   : supervised-child)
                             (action  :~ (one-of stop remove failed))
                             (request :? Envelope))
  => :void
  (supervisor-join-watcher! child)
  (when child.request
    (supervisor-complete! child (!Error "actor operation cancelled by shutdown")))
  (log.debug "Supervisor child stop requested" child: child.params.name
             peer: child.peer action: action)
  (set! child.action action)
  (set! child.request request)
  (if child.peer
    (begin
      (set! child.state 'stopping)
      (set! child.deadline
        (min (+ (##current-time-point) child.params.shutdown-timeout)
             (if self.closing? self.close-deadline +inf.0)))
      (if (supervised-supervisor? child)
        (using (child :- supervised-supervisor)
          (set! child.deadline
            (min child.deadline (+ (##current-time-point) child.config.shutdown-timeout)))
          (-> child.peer (!SupervisorRequest operation: 'shutdown argument: child.deadline) proto:supervisor))
        (send-message!
         (Envelope source: self.peer dest: child.peer message: (!Shutdown)
                   protocol: proto:/actor/control
                   continue: (Continue protocol: proto:supervisor)))))
    (supervisor-finish-stop! self child)))

(def (supervisor-operation-progress! (self : supervisor-actor))
  => :void
  (unless (null? self.operations)
    (let (blocked (supervisor-live-prerequisites self))
      (for-each
       (lambda ((operation :- supervisor-operation))
         (when (eq? operation.phase 'stopping)
           (for-each
            (lambda ((child :- supervised-child))
              (when (and child.peer (not (eq? child.state 'stopping))
                         (not (hash-key? blocked child.params.name)))
                (supervisor-stop-child! self child
                  (if (and (eq? child operation.root) (eq? operation.action 'failed)) 'failed 'stop)
                  #f)))
            operation.members)
           (unless (find (lambda ((child :- supervised-child)) child.peer) operation.members)
             (if (eq? operation.action 'restart)
               (begin
                 (set! operation.phase 'starting)
                 (for-each
                  (lambda ((child :- supervised-child))
                    (set! child.state 'stopped)
                    (set! child.failure #f))
                  operation.members))
               (begin
                 (for-each
                  (lambda ((child :- supervised-child))
                    (set! child.action (if (eq? child operation.root) operation.action 'stop))
                    (supervisor-finish-stop! self child))
                  operation.members)
                 (supervisor-forget-operation! self operation (!OK #t))))))
         (when (eq? operation.phase 'starting)
           (for-each
            (lambda ((child :- supervised-child))
              (when (and (eq? operation.phase 'starting) (eq? child.state 'stopped))
                ;; Internal prerequisites get their own readiness budget before
                ;; we start the dependent's. External prerequisites retain normal
                ;; dependency-wait timeout semantics.
                (unless (find (lambda ((name :- :string))
                                (using (upstream (hash-ref self.children name) :- supervised-child)
                                  (and (eq? upstream.operation operation)
                                       (not (eq? upstream.state 'running)))))
                              child.params.dependencies)
                  (try
                   (set! child.restarts (fx1+ child.restarts))
                   (supervisor-start-child! self child)
                   (catch (error) (supervisor-start-failed! self child error))))))
            operation.members)
           (when (and (eq? operation.phase 'starting)
                      (andmap (lambda ((child :- supervised-child)) (eq? child.state 'running))
                              operation.members))
             (supervisor-forget-operation! self operation (!OK operation.root.peer)))))
       self.operations))))

(def (supervisor-start-failed! (self    : supervisor-actor)
                               (child   : supervised-child)
                               (failure : :t))
  => :void
  (log.warn "Supervisor child startup failed" child: child.params.name peer: child.peer
            exception: (exception->string failure))
  (set! child.failure failure)
  (supervisor-complete! child (!Error (exception->string failure)))
  (if child.operation
    (supervisor-abort-operation! child.operation failure)
    (supervisor-operate! self child 'failed #f)))

(def (supervisor-ready! (self    : supervisor-actor)
                        (message : !ActorReady)
                        (source  : Peer))
  => :void
  (cond
   ((hash-get self.incarnations message.peer)
    => (lambda ((child :- supervised-child))
         (when (and child.watcher (LocalActor? source)
                    (using (source :- LocalActor)
                      (eq? source.thread child.watcher)))
           (supervisor-join-watcher! child)
           (when (eq? child.state 'starting)
             (if (eq? message.status 'ready)
               (with-catch
                (lambda (error) (supervisor-start-failed! self child error))
                (lambda ()
                  (self.registry.publish! child.hold message.peer child.startup-deadline)
                  (set! child.state 'running)
                  (set! child.ever-ready? #t)
                  (log.debug "Supervisor child ready" child: child.params.name peer: message.peer)
                  (supervisor-complete! child
                    (!OK
                     (if (and (supervised-supervisor? child) child.request
                              (using (request child.request.message :- !SupervisorRequest)
                                (eq? request.operation 'start-supervisor)))
                       (using (child :- supervised-supervisor) child.scope.this)
                       message.peer)))))
               (supervisor-start-failed! self child
                 (or message.failure
                     (IOError "Actor readiness deadline expired" where: 'Supervisor.start!
                              irritants: [child.params.name]))))))))))

(def (supervisor-auto-restart! (self  : supervisor-actor)
                               (child : supervised-child))
  => :void
  (let (now (##current-time-point))
    (set! self.history
      (filter (lambda ((time :- :real)) (> time (- now self.config.restart-window))) self.history))
    (if (>= (length self.history) self.config.restart-limit)
      (begin
        (set! child.failure (IOError "Supervisor restart intensity exceeded"
                                    where: 'Supervisor irritants: [child.params.name]))
        (log.warn "Supervisor restart limit reached" child: child.params.name
                  limit: self.config.restart-limit window: self.config.restart-window)
        (supervisor-operate! self child 'failed #f)
        (supervisor-notify-failure! self child.params.name child.failure))
      (begin
        (set! self.history (cons now self.history))
        (log.debug "Supervisor automatic restart" child: child.params.name
                   restart: child.params.restart)
        (supervisor-operate! self child 'restart #f)))))

(def (supervisor-exit! (self    : supervisor-actor)
                       (message : !ActorExit))
  => :void
  (cond
   ((hash-get self.incarnations message.peer)
    => (lambda ((child :- supervised-child))
         (supervisor-join-watcher! child)
         (hash-remove! self.incarnations message.peer)
         (if message.failure
           (log.warn "Supervisor child failed" child: child.params.name peer: message.peer
                     state: child.state exception: (exception->string message.failure))
           (log.debug "Supervisor child exited" child: child.params.name peer: message.peer
                      state: child.state))
         (when (and self.closing? child.deadline
                    (not (time-seconds-before? child.deadline)))
           (set! self.close-blocked? #t))
         (set! child.peer #f)
         (set! child.result message.result)
         (unless (eq? child.action 'failed) (set! child.failure message.failure))
         (let (state child.state)
           (set! child.state 'stopped)
           (cond
            ((and child.operation (eq? child.operation.phase 'stopping))
             (set! child.deadline #f))
            ((eq? state 'starting)
             (set! child.failure
               (or message.failure (IOError "Actor exited before readiness" where: 'Supervisor.start!)))
             (supervisor-complete! child (!Error (exception->string child.failure)))
             (if child.operation
               (supervisor-abort-operation! child.operation child.failure)
               (supervisor-operate! self child 'failed #f)))
            ((eq? state 'stopping) (supervisor-finish-stop! self child))
            (child.operation
             (supervisor-abort-operation! child.operation
               (or message.failure (IOError "Actor exited during restart" where: 'Supervisor.restart!))))
            (else
             (if (and (not self.closing?)
                      (or (eq? child.params.restart 'permanent)
                          (and message.failure (eq? child.params.restart 'transient))))
               (supervisor-auto-restart! self child)
               (if self.closing?
                 (set! child.state (if message.failure 'failed 'stopped))
                 (supervisor-operate! self child (if message.failure 'failed 'stop) #f))))))))))

;; Report timeout while retaining both ownership and the name hold. Cancel a
;; requested restart/removal: eventual exit alone must not replay a failed RPC.
(def (supervisor-tick! (self : supervisor-actor))
  => (Maybe :real)
  (let ((deadline #f) (now (##current-time-point)))
    (hash-for-each
     (lambda (_ (child :- supervised-child))
       (when (and (not self.closing?) (eq? child.state 'waiting)
                  (or (not child.operation) (eq? child.operation.phase 'starting)))
         (cond
          ((<= child.startup-deadline now)
           (supervisor-start-failed! self child
             (IOError "Actor dependency deadline expired" where: 'Supervisor.start!
                      irritants: (supervisor-waiting-for self child))))
          ((null? (supervisor-waiting-for self child))
           (with-catch
            (lambda (error) (supervisor-start-failed! self child error))
            (lambda () (supervisor-launch! self child))))
          (else
           (set! deadline (if deadline (min deadline child.startup-deadline) child.startup-deadline)))))
       (when child.deadline
         (if (<= child.deadline now)
           (begin
             (log.warn "Supervisor child shutdown deadline expired"
                       child: child.params.name peer: child.peer action: child.action)
             (set! child.deadline #f)
             (when self.closing? (set! self.close-blocked? #t))
             (when (eq? child.action 'remove)
               (set! child.action 'stop))
             (set! child.failure (IOError "Actor shutdown deadline expired"
                                         where: 'Supervisor.stop! irritants: [child.params.name]))
             (supervisor-complete! child (!Error (exception->string child.failure)))
             (when child.operation
               (supervisor-abort-operation! child.operation child.failure
                 (if (eq? child.operation.action 'failed) 'failed 'stop))))
           (set! deadline (if deadline (min deadline child.deadline) child.deadline)))))
     self.children)
    deadline))

(def (supervisor-request! (self    : supervisor-actor)
                          (message : !SupervisorRequest)
                          (request : Envelope))
  => :void
  (with-catch
   (lambda (error)
     (log.debug "Supervisor request failed" operation: message.operation
                exception: (exception->string error))
     (supervisor-reply! request (!Error (exception->string error))))
   (lambda ()
     (case message.operation
       ((on-failure)
        (set! self.on-failure (: message.argument :procedure))
        (supervisor-reply! request (!OK (void))))
       ((shutdown)
        (supervisor-begin-close! self (: message.argument :real))
        (supervisor-reply! request (!OK 'shutdown)))
       ((children)
        (supervisor-reply! request
          (!OK (map (lambda ((child :- supervised-child)) (supervisor-status self child))
                    (hash-values self.children)))))
       ((lookup)
        (let (child (hash-get self.children message.argument))
          (supervisor-reply! request (!OK (and child (supervisor-status self child))))))
       ((start start-supervisor)
        (when self.closing?
          (raise-io-closed Supervisor.start! "Supervisor is shutting down"))
        (using (child
                (if (eq? message.operation 'start-supervisor)
                  (supervisor-new-subtree message.argument)
                  (supervised-child params: (supervisor-normalize-params message.argument)))
                :- supervised-child)
          (when (hash-key? self.children child.params.name)
            (raise-bad-argument Supervisor.start! "child name already configured" child.params.name))
          (supervisor-validate-dependencies! self child.params)
          (set! child.request request)
          (set! child.hold (self.registry.reserve! child.params.name self.peer))
          (hash-put! self.children child.params.name child)
          (with-catch
           (lambda (error)
             (log.warn "Supervisor child launch failed" child: child.params.name
                       exception: (exception->string error))
             (set! child.state 'failed)
             (set! child.failure error)
             (supervisor-release! self child)
             (supervisor-complete! child (!Error (exception->string error))))
           (lambda () (supervisor-start-child! self child)))))
       ((supervisor)
        (let (child (hash-get self.children message.argument))
          (supervisor-reply! request
            (!OK (and (supervised-supervisor? child)
                      (using (child :- supervised-supervisor)
                        (and child.peer (not (thread-dead? child.peer.thread)) child.scope.this)))))))
       ((stop restart remove)
        (let (child (hash-get self.children message.argument))
          (if child
            (using (child :- supervised-child)
              (when self.closing?
                (raise-io-closed Supervisor "Supervisor is shutting down"))
              (when (and child.peer (LocalActor? request.source)
                         (using (source request.source :- LocalActor)
                           (eq? child.peer.thread source.thread)))
                (raise-contract-violation Supervisor.stop! "actor cannot join itself"))
              (when (and (eq? message.operation 'remove)
                         (hash-find
                          (lambda (_ (dependent :- supervised-child))
                            (find (lambda ((dependency :- :string))
                                    (string=? dependency child.params.name))
                                  dependent.params.dependencies))
                          self.children))
                (raise-context-error Supervisor.remove! "actor has configured dependents" child.params.name))
              (when (and child.request (not (memq child.state '(waiting starting))))
                (raise-context-error Supervisor "actor operation already pending" child.params.name))
              (supervisor-operate! self child message.operation request))
            (if (eq? message.operation 'restart)
              (raise-bad-argument Supervisor.restart! "unknown child name" message.argument)
              (supervisor-reply! request (!OK #f)))))))))
  (void))

;; During ordered shutdown, even a stopped intermediary can connect a live
;; dependent to its prerequisite. Check reachability, not just immediate peers.
(def (supervisor-close-progress! (self : supervisor-actor))
  => :void
  (when (and self.closing?
             (hash-find
              (lambda (_ (child :- supervised-child))
                (and child.deadline (not (time-seconds-before? child.deadline))))
              self.children))
    (set! self.close-blocked? #t))
  (when (and self.closing? (not self.close-blocked?)
             (time-seconds-before? self.close-deadline))
    (let (blocked (and (not (eq? self.config.shutdown-order 'parallel))
                       (supervisor-live-prerequisites self)))
      (hash-for-each
       (lambda (name (child :- supervised-child))
         (when (and child.peer (not (eq? child.state 'stopping))
                    (or (not blocked) (not (hash-key? blocked name))))
           (supervisor-stop-child! self child 'stop #f)))
       self.children))))

(def (supervisor-begin-close! (self     : supervisor-actor)
                              (deadline : :real))
  => :void
  (log.debug "Supervisor shutting down" children: (hash-length self.children)
             order: self.config.shutdown-order)
  (set! self.closing? #t)
  (set! self.close-blocked? #f)
  (set! self.cleanup-blocked? #f)
  (set! self.close-deadline deadline)
  (for-each
   (lambda ((operation :- supervisor-operation))
     (supervisor-forget-operation! self operation (!Error "actor operation cancelled by shutdown")))
   self.operations)
  (when self.initializer
    (send-message!
     (Envelope source: self.peer dest: (LocalActor self.initializer) message: (!Shutdown)
               protocol: proto:/actor/control continue: (Continue protocol: proto:supervisor))))
  (hash-for-each
   (lambda (_ (child :- supervised-child))
     (supervisor-join-watcher! child)
     (supervisor-complete! child (!Error "actor operation cancelled by shutdown"))
     (set! child.action 'stop)
     (cond
      ((not child.peer) (supervisor-finish-stop! self child))
      ;; An explicit retry may renew an already-issued shutdown, but cannot
      ;; skip the dependency barrier for prerequisites not yet asked to stop.
      ((eq? child.state 'stopping) (supervisor-stop-child! self child 'stop #f))))
   self.children)
  (supervisor-close-progress! self))

;; Keep the owner alive after an operational failure until cleanup is complete.
;; A second cleanup failure pauses progress; an explicit shutdown retries it.
(def (supervisor-fail! (self  : supervisor-actor)
                       (error : :t))
  => :void
  (log.error "Supervisor owner failed" exception: (exception->string error))
  (if self.failure
    (begin
      (set! self.close-blocked? #t)
      (set! self.cleanup-blocked? #t))
    (begin
      (set! self.failure error)
      (supervisor-notify-failure! self #f error)
      (cond
       (self.ready
        (completion-error! self.ready error)
        (set! self.ready #f))
       (self.parent
        (-> self.parent.peer (!SupervisorFailed peer: self.peer failure: error) proto:supervisor)))
      (with-catch
       (lambda (cleanup-error)
         (set! self.close-blocked? #t)
         (set! self.cleanup-blocked? #t)
         (log.error "Supervisor cleanup failed" exception: (exception->string cleanup-error)))
       (lambda ()
         (supervisor-begin-close! self
           (or self.close-deadline (+ (##current-time-point) self.config.shutdown-timeout))))))))

(def (supervisor-failed! (self    : supervisor-actor)
                         (message : !SupervisorFailed)
                         (source  : Peer))
  => :void
  (when (eq? source message.peer)
    (cond
     ((hash-get self.incarnations message.peer)
      => (lambda ((child :- supervised-child))
           (when (supervised-supervisor? child)
             (case child.state
               ((starting) (supervisor-start-failed! self child message.failure))
               ((running)
                (set! child.failure message.failure)
                (cond
                 (child.operation
                  (supervisor-abort-operation! child.operation message.failure))
                 ((or self.closing? (eq? child.params.restart 'temporary))
                  (supervisor-operate! self child 'failed #f))
                 (else (supervisor-auto-restart! self child)))))))))))

(def (supervisor-initialize-thread (self       : supervisor-actor)
                                    (initialize : :procedure))
  => :void
  (thread-local-set! host-thread-key 'supervisor-initialize)
  (thread-local-set! supervisor-scope-key self)
  (let (failure (with-catch values (lambda () (initialize self.this) #f)))
    (-> self.peer (!SupervisorInitialized failure: failure) proto:supervisor)))

(def (supervisor-initialized! (self    : supervisor-actor)
                              (message : !SupervisorInitialized)
                              (source  : Peer))
  => :void
  (when (and self.initializer (LocalActor? source)
             (using (source :- LocalActor) (eq? source.thread self.initializer)))
    (thread-join! self.initializer)
    (set! self.initializer #f)
    (cond
     (message.failure (supervisor-fail! self message.failure))
     ((and self.ready (not self.closing?))
      (completion-post! self.ready (void))
      (set! self.ready #f)))))

(def (supervisor-subtree-thread (child : supervised-supervisor)
                                (ready : Completion))
  => :void
  (using (self child.scope :- supervisor-actor)
    (thread-local-set! host-thread-key 'supervisor)
    (thread-local-set! supervisor-scope-key self)
    (set! self.owner (current-thread))
    (set! self.peer (actor-local-peer))
    (set! self.ready ready)
    (set! self.initializer
      (spawn-host-thread 'supervisor-initialize
        (cut supervisor-initialize-thread self child.initialize)))
    (supervisor-loop self)
    (when self.failure (raise self.failure))))

(def (supervisor-loop (self : supervisor-actor))
  => :void
  (let loop ()
    (let (deadline #f)
      (with-catch
       (lambda (error) (supervisor-fail! self error))
       (lambda ()
         (set! deadline (supervisor-tick! self))
         (supervisor-operation-progress! self)
         (supervisor-close-progress! self)
         ;; Progress can establish fresh startup and shutdown deadlines.
         (set! deadline (supervisor-tick! self))
         (when (and self.closing? (not self.initializer) (not self.cleanup-blocked?)
                    (fxzero? (hash-length self.incarnations)))
           (hash-for-each
            (lambda (_ (child :- supervised-child)) (supervisor-release! self child))
            self.children)
           (set! self.stopped? #t)
           (log.debug "Supervisor stopped"))))
      (unless self.stopped?
        (let (react
              (with-catch
               (lambda (error)
                 (unless (Timeout? error) (supervisor-fail! self error))
                 #f)
               (lambda ()
                 (<- timeout: (and deadline (seconds->time deadline))
                     protocol: proto:/actor/control
                     ,(defer-reaction (!Ping) (supervisor-reply! @envelope (!OK 'OK)))
                     ,(defer-reaction (!Shutdown)
                        (supervisor-reply! @envelope (!OK 'shutdown))
                        (supervisor-begin-close! self (+ (##current-time-point) self.config.shutdown-timeout)))
                     protocol: proto:supervisor
                     ,(defer-reaction (? !SupervisorRequest?) (supervisor-request! self @message @envelope))
                     ,(defer-reaction (? !ActorReady?) (supervisor-ready! self @message @source))
                     ,(defer-reaction (? !ActorExit?) (supervisor-exit! self @message))
                     ,(defer-reaction (? !SupervisorInitialized?) (supervisor-initialized! self @message @source))
                     ,(defer-reaction (? !SupervisorFailed?) (supervisor-failed! self @message @source))
                     ,(defer-reaction (!OK _) (void))
                     protocol: _
                     ,(defer-reaction _ (supervisor-reply! @envelope (!Error "unexpected supervisor message")))))))
          (when react
            (with-catch (lambda (error) (supervisor-fail! self error)) react)))
        (loop)))))

;; Public calls use standard local envelopes/results. Lifecycle deadlines belong
;; to the owner; the finite receive slices only detect an unexpectedly dead owner.
(def (supervisor-request (self      : supervisor-actor)
                      (operation :~ (one-of start start-supervisor supervisor stop restart remove lookup children on-failure))
                      (argument  : :t := #f))
  => :t
  (let (caller
        (let loop ((scope (thread-local-get supervisor-scope-key)))
          (and scope
               (using (scope :- supervisor-actor)
                 (if (eq? scope.parent self) scope.name (loop scope.parent))))))
    (when (and (memq operation '(stop restart remove)) caller (equal? caller argument))
      (raise-contract-violation Supervisor "actor cannot join its own supervisor subtree"))
    (when (thread-dead? self.owner)
      (raise-io-closed Supervisor "Supervisor is closed"))
    (let (protocol (actor-next-interaction-protocol!))
      (send-message!
       (Envelope source: (actor-local-peer) dest: self.peer
                 message: (!SupervisorRequest operation: operation argument: argument caller: caller)
                 protocol: proto:supervisor continue: (Continue protocol: protocol)))
      (let loop ()
        (let (reply
              (with-catch
               (lambda (error) (if (Timeout? error) #f (raise error)))
               (lambda () (<- protocol: protocol timeout: .25 (_ @message)))))
          (if reply
            reply
            (if (thread-dead? self.owner)
              (raise-io-closed Supervisor "Supervisor exited during operation")
              (loop))))))))


(defcall-actor (supervisor-call (self      : supervisor-actor)
                                (operation :~ (one-of start start-supervisor supervisor stop restart remove lookup children on-failure))
                                (argument  : :t := #f))
  (supervisor-request self operation argument))

;; Local owner notification. Callbacks must only notify their owner; they must
;; not synchronously call back into this supervisor or join its children.
(def (supervisor-notify-failure! (self    : supervisor-actor)
                                (name    :? :string)
                                (failure : :t))
  => :void
  (when self.on-failure
    (log-errors log.error (self.on-failure name failure))))

(def (supervisor-on-failure! (supervisor : Supervisor)
                            (notify     : :procedure))
  => :void
  (using (self (interface-instance-object supervisor) : supervisor-actor)
    (: (supervisor-call self 'on-failure notify) :void)))

(def (supervisor-start! (self   : supervisor-actor)
                        (params : ActorParams))
  => LocalActor
  (: (supervisor-call self 'start params) LocalActor))

(def (supervisor-start-supervisor! (self   : supervisor-actor)
                                   (params : SupervisorParams))
  => Supervisor
  (: (supervisor-call self 'start-supervisor params) Supervisor))

(def (supervisor-supervisor (self : supervisor-actor)
                            (name : :string))
  => (Maybe Supervisor)
  (let (result (supervisor-call self 'supervisor name))
    (and result (:- result Supervisor))))

(def (supervisor-stop! (self : supervisor-actor)
                       (name : :string))
  => :boolean
  (and (supervisor-call self 'stop name) #t))

(def (supervisor-restart! (self : supervisor-actor)
                          (name : :string))
  => LocalActor
  (: (supervisor-call self 'restart name) LocalActor))

(def (supervisor-remove! (self : supervisor-actor)
                         (name : :string))
  => :boolean
  (and (supervisor-call self 'remove name) #t))

(def (supervisor-lookup (self : supervisor-actor)
                        (name : :string))
  => (Maybe ChildStatus)
  (let (result (supervisor-call self 'lookup name))
    (and result (:- result ChildStatus))))

(def (supervisor-children (self : supervisor-actor))
  => List
  (: (supervisor-call self 'children) List))

(implement Supervisor supervisor-actor
  (start! __supervisor-start!)
  (start-supervisor! __supervisor-start-supervisor!)
  (supervisor __supervisor-supervisor)
  (stop! __supervisor-stop!)
  (restart! __supervisor-restart!)
  (remove! __supervisor-remove!)
  (lookup __supervisor-lookup)
  (children __supervisor-children))

(def (normalize-supervisor-config (config : SupervisorConfig))
  => SupervisorConfig
  (unless (and (fx>= config.restart-limit 0)
               (positive-finite-real? config.restart-window)
               (positive-finite-real? config.shutdown-timeout))
    (raise-bad-argument normalize-supervisor-config
                        "finite positive supervisor timeouts and nonnegative restart limit"))
  (SupervisorConfig restart-limit: config.restart-limit
                     restart-window: (exact config.restart-window)
                     shutdown-timeout: (exact config.shutdown-timeout)
                     shutdown-order: config.shutdown-order))

(def (new-supervisor (registry : SupervisionRegistry)
                      (config   : SupervisorConfig))
  => Supervisor
  (using (self (supervisor-actor registry: registry config: (normalize-supervisor-config config))
               :- supervisor-actor)
    (set! self.this (Supervisor self))
    (let (startup (make-completion 'supervisor-startup))
      (set! self.owner
        (spawn-host-thread 'host-supervisor
          (lambda ()
            (thread-local-set! host-thread-key 'supervisor)
            (thread-local-set! supervisor-scope-key self)
            (set! self.peer (actor-local-peer))
            (completion-post! startup (void))
            (with-catch
             (lambda (error)
               (set! self.failure error)
               (supervisor-notify-failure! self #f error)
               (log.error "Supervisor owner failed" exception: (exception->string error)))
             (lambda ()
               (log.debug "Supervisor started" peer: self.peer)
               (supervisor-loop self))))))
      (completion-wait! startup))
    (:- self.this Supervisor)))

;; Acknowledgement is not termination. A missed deadline leaves the supervisor,
;; live children, reservations and Host dependencies intact for a later retry.
(def (supervisor-shutdown! (supervisor : Supervisor))
  => :void
  (using (self (interface-instance-object supervisor) : supervisor-actor)
    (do-with-lock self.close-mutex
      (unless (thread-dead? self.owner)
        (let (deadline (+ (##current-time-point) self.config.shutdown-timeout))
          ;; No acknowledgement is needed by this owner: only the join decides
          ;; whether teardown may proceed, including a concurrent clean exit.
          ;; Carry the caller's absolute budget across mailbox delay. Children
          ;; still receive standard !Shutdown; the owner also accepts that control.
          (-> self.peer (!SupervisorRequest operation: 'shutdown argument: deadline) proto:supervisor)
          (when (eq? (thread-join! self.owner (seconds->time deadline) 'timeout) 'timeout)
            (log.warn "Supervisor shutdown deadline expired"
                      timeout: self.config.shutdown-timeout)
            (raise-io-error supervisor-shutdown! "Supervised actors did not stop before deadline"))))
      (when self.failure (raise self.failure))
      (unless self.stopped?
        (raise-io-error supervisor-shutdown! "Supervisor exited without releasing its children")))))
