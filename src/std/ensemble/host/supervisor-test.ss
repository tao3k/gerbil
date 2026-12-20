;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Supervised actor ownership, readiness and name reservations
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/io/interface
          :std/io/tempfile
          (only-in :std/ensemble/svc/sys/logger
                   Logger Logger-status LoggerConfig LogFileConfig LoggerStatus
                   new-logger new-logger-params actor:/sys/logger)
          :std/actor
          :std/sync/channel
          :std/sync/completion
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          (only-in ./base local-host)
          ./supervisor/proto
          (only-in ./supervisor/supervisor new-supervisor supervisor-shutdown!)
          ./api)
  (export supervisor-test)

  (def test-protocol "/supervisor-test/local")

  (def (await (predicate : :procedure))
    => :t
    (let (deadline (+ (##current-time-point) 5))
      (let loop ()
        (or (predicate)
            (begin
              (when (> (##current-time-point) deadline)
                (error "supervisor observation timed out"))
              (thread-sleep! .001)
              (loop))))))

  (def (join (worker : :thread))
    => :t
    (let (result (thread-join! worker 6 'join-timeout))
      (when (eq? result 'join-timeout) (error "supervisor caller did not finish"))
      result))

  (def (call-async (thunk : :procedure))
    => :thread
    (spawn/name 'supervisor-test-client (lambda () (with-catch values thunk))))

  (def (try-register (host : Host)
                     (name : :string))
    => :t
    (join (call-async (lambda () (call-with-host host (lambda () (register-actor! name)))))))

  (def (status-in (supervisor : Supervisor)
                   (name       : :string)
                   (state      : :symbol))
    => (Maybe ChildStatus)
    (using (status (supervisor.lookup name) :? ChildStatus)
      (and status (eq? status.state state) status)))

  (def (receive-service)
    => :void
    (let/cc stop
      (while #t
        (<- protocol: proto:/actor/control
            ,(@ping)
            ,(@shutdown (stop (void)))
            protocol: test-protocol
            ('crash (error "supervised test failure"))
            ('finish (stop (void)))))))

  (def (ready-service (ready : Completion))
    => :void
    (completion-post! ready (void))
    (receive-service))

  ;; Gates are closed before Host cleanup, so a failed assertion cannot strand
  ;; an intentionally blocked initializer or shutdown body.
  (def (with-supervisor (proc : :procedure)
                        config: (config : SupervisorConfig := (SupervisorConfig)))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using (context (open-capability-context ":memory:" store) : ucan/CapabilityContext)
          (unwind-protect
            (using (host (new-host (store.generate-key!) context resolver-config: #f
                                  supervisor-config: config) : Host)
              (let (gates [])
                (def (gate)
                  (let (channel (make-channel))
                    (set! gates (cons channel gates))
                    channel))
                (unwind-protect
                  (proc host gate)
                  (begin
                    (for-each channel-close gates)
                    (host.close)))))
            (using (closer (Closer context) : Closer)
              (closer.close))))
        (store.close)))
    (void))

  ;; Fail one real registry cleanup after join, leaving another child alive.
  ;; This exercises owner failure without injected thread exceptions or test hooks.
  (defclass faulty-supervision-registry
    ((inner       :  SupervisionRegistry)
     (fail-name   :  :string)
     (armed?      :  :boolean := #t)
     (persistent? :  :boolean := #f)
     (timeout?    :  :boolean := #f)
     (attempts    :  :fixnum := 0))
    final: #t)

  (implement SupervisionRegistry faulty-supervision-registry
    (reserve! (lambda (self name owner) (self.inner.reserve! name owner)))
    (launch! (lambda (self hold params ready) (self.inner.launch! hold params ready)))
    (publish! (lambda (self hold peer deadline) (self.inner.publish! hold peer deadline)))
    (release!
     (lambda (self (hold : actor-reservation))
       (when (and self.armed? (string=? hold.name self.fail-name))
         (set! self.attempts (fx1+ self.attempts))
         (unless self.persistent? (set! self.armed? #f))
         (if self.timeout?
           (raise-timeout faulty-supervision-registry "registry release timeout")
           (error "registry cleanup failure")))
       (self.inner.release! hold))))

  (def supervisor-test
    (test-suite "Host actor supervision"
      (test-case "initialization reserves the name before readiness and publishes without child registration"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((supervisor (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (check-eq? supervisor (host.supervisor))
             (check-exception (Closer supervisor) interface-cast-error?)
             (let* ((entered (gate)) (release (gate))
                    (caller
                     (call-async
                      (lambda ()
                        (supervisor.start!
                         (ActorParams name: "service"
                           run: (lambda (ready)
                                  (channel-put entered [(actor-thread? (current-thread))
                                                        (eq? (current-host) host)
                                                        (Completion? ready)])
                                  (channel-get release)
                                  (ready-service ready))))))))
               (check (channel-get entered) => [#t #t #t])
               (check (actors.lookup "service") => #f)
               (check (actors.actors) => [])
               (check (status-in supervisor "service" 'starting) ? ChildStatus?)
               (check (try-register host "service") ? Error?)
               (check-exception (supervisor.start! (ActorParams name: "service" run: ready-service)) ActorError?)
               (channel-put release #t)
               (using (peer (join caller) : LocalActor)
                 (check-eq? (actors.lookup "service") peer)
                 (check (ping-actor peer) => 'OK)
                 (check (supervisor.remove! "service") => #t)
                 (check (thread-dead? peer.thread) => #t)
                 (check (try-register host "service") ? Handle?)))))))

      (test-case "stop keeps the hold and restart creates a fresh canonical actor"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((supervisor (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (let ((identities (gate)) (cleanups 0))
               (def params
                 (ActorParams name: "service"
                   run: (lambda (ready)
                          (unwind-protect
                            (begin
                              (channel-put identities (actor-local-name))
                              (ready-service ready))
                            (set! cleanups (1+ cleanups))))))
               (using (first (supervisor.start! params) : LocalActor)
                 (let (first-name (channel-get identities))
                   (check (supervisor.stop! "service") => #t)
                   (check cleanups => 1)
                   (check (thread-dead? first.thread) => #t)
                   (check (actors.lookup first-name) => #f)
                   (check (actors.lookup "service") => #f)
                   (check (try-register host "service") ? Error?)
                   (using (second (supervisor.restart! "service") : LocalActor)
                     (check (eq? first.thread second.thread) => #f)
                     (check (string=? first-name (channel-get identities)) => #f)
                     (check (supervisor.remove! "service") => #t)
                     (check cleanups => 2)
                     (check (supervisor.lookup "service") => #f)
                     (check (supervisor.remove! "service") => #f)))))))))

      (test-case "initial failure is reported without automatic restart and releases its hold after join"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let (runs 0)
               (check-exception
                (supervisor.start!
                 (ActorParams name: "failed" run: (lambda (ready) (set! runs (1+ runs)) (error "init"))))
                ActorError?)
               (await (lambda () (status-in supervisor "failed" 'failed)))
               (check runs => 1)
               (check (try-register host "failed") ? Handle?)
               (check (supervisor.remove! "failed") => #t))))))

      (test-case "readiness timeout fences a late post and retains ownership until exit"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((supervisor (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (let ((release (gate)) (posted (gate)))
               (check-exception
                (supervisor.start!
                 (ActorParams name: "late" startup-timeout: .1 shutdown-timeout: .1
                   run: (lambda (ready)
                          (channel-get release)
                          (completion-post! ready (void))
                          (channel-put posted #t)
                          (receive-service))))
                ActorError?)
               (using (status (supervisor.lookup "late") : ChildStatus)
                 (check status.state => 'stopping)
                 (check (thread-dead? status.actor.thread) => #f))
               (check (try-register host "late") ? Error?)
               (check (actors.lookup "late") => #f)
               (thread-sleep! .15)
               (channel-put release #t)
               (check (channel-get posted) => #t)
               (await (lambda () (status-in supervisor "late" 'failed)))
               (check (actors.lookup "late") => #f)
               (check (try-register host "late") ? Handle?))))))

      (test-case "readiness cannot publish after waiting past the startup deadline for the registry lock"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((self (interface-instance-object host) : local-host)
                   (supervisor (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (let* ((entered (gate)) (release (gate))
                    (caller
                     (call-async
                      (lambda ()
                        (supervisor.start!
                         (ActorParams name: "late" startup-timeout: .1
                           run: (lambda (ready)
                                  (channel-put entered #t)
                                  (channel-get release)
                                  (ready-service ready))))))))
               (channel-get entered)
               (do-with-lock self.mutex
                 (channel-put release #t)
                 (thread-sleep! .2))
               (check (join caller) ? ActorError?)
               (await (lambda () (status-in supervisor "late" 'failed)))
               (check (actors.lookup "late") => #f)
               (check (try-register host "late") ? Handle?))))))

      (test-case "transient failure restarts after cleanup and normal exit stays stopped"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let ((runs 0) (cleanups 0))
               (using (first
                       (supervisor.start!
                        (ActorParams name: "worker"
                          run: (lambda (ready)
                                 (check cleanups => runs)
                                 (set! runs (1+ runs))
                                 (unwind-protect
                                   (ready-service ready)
                                   (set! cleanups (1+ cleanups))))))
                       : LocalActor)
                 (-> first 'crash test-protocol)
                 (using (second
                         (await (lambda ()
                                  (using (status (supervisor.lookup "worker") : ChildStatus)
                                    (and (eq? status.state 'running)
                                         (not (eq? first status.actor)) status.actor))))
                         : LocalActor)
                   (check runs => 2)
                   (check cleanups => 1)
                   (-> second 'finish test-protocol)
                   (await (lambda () (status-in supervisor "worker" 'stopped)))
                   (check runs => 2)
                   (check cleanups => 2)
                   (check (try-register host "worker") ? Error?))))))))

      (test-case "permanent children restart normal exits and stop at the shared intensity limit"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let (peer (supervisor.start! (ActorParams name: "worker" run: ready-service restart: 'permanent)))
               (for-each
                (lambda (_)
                  (let (old peer)
                    (-> old 'finish test-protocol)
                    (set! peer
                      (await (lambda ()
                               (using (status (supervisor.lookup "worker") : ChildStatus)
                                 (and (eq? status.state 'running)
                                      (not (eq? old status.actor)) status.actor)))))))
                [1 2])
               (-> peer 'finish test-protocol)
               (using (status (await (lambda () (status-in supervisor "worker" 'failed))) : ChildStatus)
                 (check status.restarts => 2)
                 (check status.actor => #f)
                 (check status.failure ? IOError?)))))
         config: (SupervisorConfig restart-limit: 2 restart-window: 60)))

      (test-case "temporary children retain failure without restarting"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let (peer (supervisor.start! (ActorParams name: "worker" run: ready-service restart: 'temporary)))
               (-> peer 'crash test-protocol)
               (using (status (await (lambda () (status-in supervisor "worker" 'failed))) : ChildStatus)
                 (check status.restarts => 0)
                 (check status.failure ? Error?)))))))

      (test-case "stop during initialization cancels start and keeps the name for explicit restart"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let* ((entered (gate)) (release (gate))
                    (starter
                     (call-async
                      (lambda ()
                        (supervisor.start!
                         (ActorParams name: "worker" run: (lambda (ready)
                                                           (channel-put entered #t)
                                                           (channel-get release)
                                                           (ready-service ready))))))))
               (channel-get entered)
               (let (stopper (call-async (lambda () (supervisor.stop! "worker"))))
                 (check (join starter) ? ActorError?)
                 (check (try-register host "worker") ? Error?)
                 (channel-put release #t)
                 (check (join stopper) => #t)
                 (check (status-in supervisor "worker" 'stopped) ? ChildStatus?)
                 (check (try-register host "worker") ? Error?)))))))

      (test-case "shutdown acknowledgement is not exit and restart timeout never starts a replacement"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let ((release (gate)) (acknowledged (gate)) (runs 0))
               (using (peer
                       (supervisor.start!
                        (ActorParams name: "worker" shutdown-timeout: .1
                          run: (lambda (ready)
                                 (set! runs (1+ runs))
                                 (completion-post! ready (void))
                                 (<- protocol: proto:/actor/control
                                     ,(@shutdown (channel-put acknowledged #t)
                                                 (channel-get release))))))
                       : LocalActor)
                 (check-exception (supervisor.restart! "worker") ActorError?)
                 (check (channel-get acknowledged) => #t)
                 (check (thread-dead? peer.thread) => #f)
                 (check runs => 1)
                 (check (try-register host "worker") ? Error?)
                 (channel-put release #t)
                 (await (lambda () (status-in supervisor "worker" 'stopped)))
                 (check runs => 1)))))))

      (test-case "Host close timeout retains dependencies and can be retried after the child exits"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((self (interface-instance-object host) : local-host)
                   (supervisor (host.supervisor) : Supervisor)
                   (resolver (host.resolver) : Resolver))
             (let (release (gate))
               (using (peer
                       (supervisor.start!
                        (ActorParams name: "worker" run: (lambda (ready)
                                                           (completion-post! ready (void))
                                                           (channel-get release)
                                                           (receive-service))))
                       : LocalActor)
                 (check-exception (host.close) IOError?)
                 (check (thread-dead? peer.thread) => #f)
                 (check self.closed? => #f)
                 (check (resolver.upstreams) => [])
                 (check (supervisor.lookup "worker") ? ChildStatus?)
                 (check-exception
                  (supervisor.start! (ActorParams name: "other" run: ready-service)) ActorError?)
                 (channel-put release #t)
                 (await (lambda () (thread-dead? peer.thread)))
                 (host.close)
                 (check self.close-done? => #t)))))
         config: (SupervisorConfig shutdown-timeout: .15)))

      (test-case "supervised actors cannot close their Host or synchronously stop themselves"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let (results (gate))
               (supervisor.start!
                (ActorParams name: "worker"
                  run: (lambda (ready)
                         (completion-post! ready (void))
                         (channel-put results (with-catch values (lambda () (host.close))))
                         (channel-put results (with-catch values (lambda () (supervisor.stop! "worker"))))
                         (receive-service))))
               (check (channel-get results) ? ContractViolation?)
               (check (channel-get results) ? ActorError?)
               (check (supervisor.stop! "worker") => #t))))))

      (test-case "completion failure never publishes and competing ordinary registration wins atomically"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((supervisor (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (let* ((registered (gate)) (release (gate))
                    (ordinary (call-async
                               (lambda ()
                                 (call-with-host host
                                   (lambda ()
                                     (register-actor! "ordinary")
                                     (channel-put registered #t)
                                     (channel-get release)))))))
               (channel-get registered)
               (check-exception (supervisor.start! (ActorParams name: "ordinary" run: ready-service)) ActorError?)
               (check (supervisor.lookup "ordinary") => #f)
               (channel-put release #t)
               (join ordinary))
             (check-exception
              (supervisor.start!
               (ActorParams name: "failed" run: (lambda (ready)
                                                   (completion-error! ready (Error "initialization refused"))
                                                   (receive-service))))
              ActorError?)
             (await (lambda () (status-in supervisor "failed" 'failed)))
             (check (actors.lookup "failed") => #f)
             (check (try-register host "failed") ? Handle?)))))

      (test-case "dependencies wait for publication while holding the child name"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((supervisor (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (let* ((entered (gate)) (release (gate)) (runs 0)
                    (upstream
                     (call-async
                      (lambda ()
                        (supervisor.start!
                         (ActorParams name: "database"
                           run: (lambda (ready)
                                  (channel-put entered #t)
                                  (channel-get release)
                                  (ready-service ready))))))))
               (check (channel-get entered 2 'timeout) => #t)
               (let (caller
                     (call-async
                      (lambda ()
                        (supervisor.start!
                         (ActorParams name: "api" dependencies: ["database"]
                           run: (lambda (ready) (set! runs (1+ runs)) (ready-service ready)))))))
                 (using (status (await (lambda () (status-in supervisor "api" 'waiting))) : ChildStatus)
                   (check status.waiting-for => ["database"])
                   (check status.actor => #f))
                 (check runs => 0)
                 (check (actors.lookup "api") => #f)
                 (check (try-register host "api") ? Error?)
                 (channel-put release #t)
                 (check (join upstream) ? LocalActor?)
                 (check (join caller) ? LocalActor?)
                 (check runs => 1)
                 (using (status (supervisor.lookup "api") : ChildStatus)
                   (check status.waiting-for => []))))))))

      (test-case "dependency timeout never runs the child and releases an initial reservation"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (supervisor.start! (ActorParams name: "database" run: ready-service))
             (supervisor.stop! "database")
             (let (runs 0)
               (check-exception
                (supervisor.start!
                 (ActorParams name: "api" startup-timeout: .1
                   dependencies: ["database"]
                   run: (lambda (ready) (set! runs (1+ runs)) (ready-service ready))))
                ActorError?)
               (check (status-in supervisor "api" 'failed) ? ChildStatus?)
               (check (try-register host "api") ? Handle?)
               (supervisor.restart! "database")
               (check runs => 1)
               (check (status-in supervisor "api" 'running) ? ChildStatus?))))))

      (test-case "stop and removal cancel dependency waits without launching"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (supervisor.start! (ActorParams name: "database" run: ready-service))
             (supervisor.stop! "database")
             (let* ((runs 0)
                    (caller
                    (call-async
                     (lambda ()
                       (supervisor.start!
                        (ActorParams name: "api" dependencies: ["database"]
                          run: (lambda (ready) (set! runs (1+ runs)) (ready-service ready))))))))
               (await (lambda () (status-in supervisor "api" 'waiting)))
               (check (supervisor.stop! "api") => #t)
               (check (join caller) ? ActorError?)
               (check (try-register host "api") ? Error?)
               (let (restart (call-async (lambda () (supervisor.restart! "api"))))
                 (await (lambda () (status-in supervisor "api" 'waiting)))
                 (check (supervisor.remove! "api") => #t)
                 (check (join restart) ? ActorError?))
               (check (try-register host "api") ? Handle?)
               (check runs => 0))))))

      (test-case "dependency waiting consumes the same budget as initialization"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let* ((root-release (gate)) (release (gate)) (entered (gate))
                    (root (call-async
                           (lambda ()
                             (supervisor.start!
                              (ActorParams name: "database"
                                run: (lambda (ready)
                                       (channel-get root-release)
                                       (ready-service ready))))))))
               (await (lambda () (status-in supervisor "database" 'starting)))
               (let (caller
                     (call-async
                      (lambda ()
                        (supervisor.start!
                         (ActorParams name: "api" startup-timeout: .5 dependencies: ["database"]
                           run: (lambda (ready)
                                  (channel-put entered (##current-time-point))
                                  (channel-get release)
                                  (ready-service ready)))))))
                 (await (lambda () (status-in supervisor "api" 'waiting)))
                 (thread-sleep! .3)
                 (channel-put root-release #t)
                 (check (join root) ? LocalActor?)
                 (let (entered-at (channel-get entered 2 'timeout))
                   (check (join caller) ? ActorError?)
                   (check (< (- (##current-time-point) entered-at) .4) => #t))
                 (channel-put release #t)
                 (await (lambda () (status-in supervisor "api" 'failed)))))))))

      (test-case "restart joins dependents before prerequisites and waits for all readiness"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let ((events (gate)) (release (gate)) (ready-release (gate))
                   (root-runs 0) (leaf-runs 0))
               (using (root
                       (supervisor.start!
                        (ActorParams name: "database" restart: 'temporary
                          run: (lambda (ready)
                                 (set! root-runs (fx1+ root-runs))
                                 (unwind-protect
                                   (ready-service ready)
                                   (channel-put events 'root-stopped))))) : LocalActor)
                 (supervisor.start!
                  (ActorParams name: "api" restart: 'temporary dependencies: ["database"]
                    run: (lambda (ready)
                           (set! leaf-runs (fx1+ leaf-runs))
                           (when (= leaf-runs 2)
                             (channel-put events 'leaf-starting)
                             (channel-get ready-release))
                           (unwind-protect
                             (ready-service ready)
                             (when (= leaf-runs 1)
                               (channel-put events 'leaf-cleaning)
                               (channel-get release)
                               (channel-put events 'leaf-stopped))))))
                 (let (caller (call-async (lambda () (supervisor.restart! "database"))))
                   (check (channel-get events 2 'timeout) => 'leaf-cleaning)
                   (check (ping-actor root) => 'OK)
                   (check root-runs => 1)
                   (check leaf-runs => 1)
                   (check (thread-dead? caller) => #f)
                   (channel-put release #t)
                   (check (channel-get events 2 'timeout) => 'leaf-stopped)
                   (check (channel-get events 2 'timeout) => 'root-stopped)
                   (check (channel-get events 2 'timeout) => 'leaf-starting)
                   (check (thread-dead? caller) => #f)
                   (channel-put ready-release #t)
                   (check (join caller) ? LocalActor?)
                   (check root-runs => 2)
                   (check leaf-runs => 2)
                   (check (status-in supervisor "api" 'running) ? ChildStatus?))))))))

      (test-case "dependency restart cascades and waits for prerequisite readiness"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (supervisor.start! (ActorParams name: "database" run: ready-service))
             (def middle
               (supervisor.start!
                (ActorParams name: "cache" run: ready-service
                  dependencies: ["database"])))
             (def leaf
               (supervisor.start!
                (ActorParams name: "api" run: ready-service
                  dependencies: ["cache"])))
             (supervisor.stop! "database")
             (check (status-in supervisor "cache" 'stopped) ? ChildStatus?)
             (check (status-in supervisor "api" 'stopped) ? ChildStatus?)
             (check-exception (supervisor.remove! "database") ActorError?)
             (supervisor.restart! "database")
             (using ((cache (await (lambda () (status-in supervisor "cache" 'running))) : ChildStatus)
                     (api (await (lambda () (status-in supervisor "api" 'running))) : ChildStatus))
               (check (eq? cache.actor middle) => #f)
               (check (eq? api.actor leaf) => #f)
               (check cache.restarts => 1)
               (check api.restarts => 1))))))

      (test-case "automatic recovery restarts the closure and charges one restart attempt"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let (root (supervisor.start!
                         (ActorParams name: "database" run: ready-service restart: 'permanent)))
               (supervisor.start!
                (ActorParams name: "cache" run: ready-service restart: 'temporary dependencies: ["database"]))
               (supervisor.start!
                (ActorParams name: "api" run: ready-service restart: 'temporary dependencies: ["cache"]))
               (-> root 'crash test-protocol)
               (await (lambda ()
                        (using (status (supervisor.lookup "api") : ChildStatus)
                          (and (= status.restarts 1) (eq? status.state 'running)))))
               (using (status (supervisor.lookup "database") : ChildStatus)
                 (check status.restarts => 1)
                 (-> status.actor 'crash test-protocol))
               (await (lambda () (status-in supervisor "database" 'failed)))
               (check (status-in supervisor "cache" 'stopped) ? ChildStatus?)
               (check (status-in supervisor "api" 'stopped) ? ChildStatus?)
               ;; Explicit recovery is not limited by the automatic budget.
               (check (supervisor.restart! "database") ? LocalActor?)
               (check (status-in supervisor "api" 'running) ? ChildStatus?))))
         config: (SupervisorConfig restart-limit: 1)))

      (test-case "dependent cleanup timeout fails restart without replaying replacements"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let ((release (gate)) (cleaning (gate)) (runs 0))
               (supervisor.start! (ActorParams name: "database" run: ready-service))
               (supervisor.start!
                (ActorParams name: "api" shutdown-timeout: .1 dependencies: ["database"]
                  run: (lambda (ready)
                         (set! runs (fx1+ runs))
                         (unwind-protect
                           (ready-service ready)
                           (when (= runs 1)
                             (channel-put cleaning #t)
                             (channel-get release))))))
               (let (caller (call-async (lambda () (supervisor.restart! "database"))))
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (check (join caller) ? ActorError?)
                 (check (try-register host "api") ? Error?)
                 (channel-put release #t)
                 (await (lambda () (status-in supervisor "database" 'stopped)))
                 (check runs => 1)
                 (check (status-in supervisor "api" 'stopped) ? ChildStatus?)
                 (check (supervisor.restart! "database") ? LocalActor?)
                 (check runs => 2)))))))

      (test-case "intersecting prerequisite losses cancel an in-flight restart"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let ((cleaning (gate)) (release (gate)) (runs 0))
               (using ((database (supervisor.start!
                                  (ActorParams name: "database" run: ready-service restart: 'permanent)) : LocalActor)
                       (credentials (supervisor.start!
                                     (ActorParams name: "credentials" run: ready-service restart: 'temporary)) : LocalActor))
                 (supervisor.start!
                  (ActorParams name: "api" dependencies: ["database" "credentials"]
                    run: (lambda (ready)
                           (set! runs (fx1+ runs))
                           (unwind-protect
                             (ready-service ready)
                             (begin (channel-put cleaning #t) (channel-get release))))))
                 (-> database 'crash test-protocol)
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (-> credentials 'crash test-protocol)
                 (await (lambda ()
                          (using (status (supervisor.lookup "credentials") : ChildStatus)
                            (not status.actor))))
                 (channel-put release #t)
                 (await (lambda () (status-in supervisor "credentials" 'failed)))
                 (check (status-in supervisor "database" 'stopped) ? ChildStatus?)
                 (check (status-in supervisor "api" 'stopped) ? ChildStatus?)
                 (check runs => 1)))))))

      (test-case "dependent startup failure fails the whole restart and cleans up replacements"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let (runs 0)
               (supervisor.start! (ActorParams name: "database" run: ready-service))
               (supervisor.start!
                (ActorParams name: "api" dependencies: ["database"]
                  run: (lambda (ready)
                         (set! runs (fx1+ runs))
                         (when (= runs 2) (error "replacement startup failure"))
                         (ready-service ready))))
               (check-exception (supervisor.restart! "database") ActorError?)
               (await (lambda () (status-in supervisor "database" 'failed)))
               (check (status-in supervisor "api" 'stopped) ? ChildStatus?)
               (using (status (supervisor.lookup "database") : ChildStatus)
                 (check status.failure ? Error?))
               (check runs => 2)
               (check (supervisor.restart! "database") ? LocalActor?)
               (check runs => 3))))))

      (test-case "logger recovery uses supervisor replacement and restarts its dependents"
        (call-with-temporary-directory "supervised-logger-"
          (lambda (directory)
            (with-supervisor
             (lambda ((host : Host) gate)
               (using (supervisor (host.supervisor) : Supervisor)
                 (using (first
                         (supervisor.start!
                          (new-logger-params
                           (LoggerConfig file: (LogFileConfig compression: 'none))
                           directory: directory on-error: void)) : LocalActor)
                   (let (runs 0)
                     (supervisor.start!
                      (ActorParams name: "application" dependencies: [actor:/sys/logger]
                        run: (lambda (ready)
                               (set! runs (fx1+ runs))
                               (ready-service ready))))
                     (using ((fresh (supervisor.restart! actor:/sys/logger) : LocalActor)
                             (client (new-logger fresh) : Logger)
                             (status (client.status) : LoggerStatus))
                       (check status.state => 'running)
                       (check (eq? first fresh) => #f)
                       (check (thread-dead? first.thread) => #t)
                       (check runs => 2)
                       (check (status-in supervisor "application" 'running) ? ChildStatus?))))))))))

      (test-case "dependency validation and pending removal preserve the graph"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let ((release (gate)) (cleaning (gate)))
               (supervisor.start!
                (ActorParams name: "database"
                  run: (lambda (ready)
                         (unwind-protect
                           (ready-service ready)
                           (begin (channel-put cleaning #t) (channel-get release))))))
               (for-each
                (lambda (dependencies)
                  (check-exception
                   (supervisor.start! (ActorParams name: "api" run: ready-service dependencies: dependencies))
                   ActorError?))
                [["api"]
                 ["missing"]
                 ["database" "database"]])
               (check (supervisor.lookup "api") => #f)
               (let (remover (call-async (lambda () (supervisor.remove! "database"))))
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (check-exception
                  (supervisor.start!
                   (ActorParams name: "api" run: ready-service dependencies: ["database"]))
                  ActorError?)
                 (channel-put release #t)
                 (check (join remover) => #t))
               (check (supervisor.children) => []))))))

      (test-case "ordered shutdown joins independent dependents before their prerequisite"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (using (root (supervisor.start! (ActorParams name: "database" run: ready-service)) : LocalActor)
               (let ((cleaning (gate)) (release (gate)))
                 (for-each
                  (lambda (name)
                    (supervisor.start!
                     (ActorParams name: name dependencies: ["database"]
                       run: (lambda (ready)
                              (unwind-protect
                                (ready-service ready)
                                (begin (channel-put cleaning name) (channel-get release)))))))
                  ["api" "worker"])
                 (let (closer (call-async (lambda () (host.close))))
                   (let ((first (channel-get cleaning 2 'timeout))
                         (second (channel-get cleaning 2 'timeout)))
                     (check (member first ["api" "worker"]) ? pair?)
                     (check (member second ["api" "worker"]) ? pair?)
                     (check (equal? first second) => #f))
                   (check (ping-actor root) => 'OK)
                   (channel-put release #t)
                   (channel-put release #t)
                   (check (join closer) ? void?)
                   (check (thread-dead? root.thread) => #t))))))
         config: (SupervisorConfig shutdown-order: 'dependency)))

      (test-case "ordered shutdown traverses stopped intermediaries"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (using (root (supervisor.start! (ActorParams name: "database" run: ready-service)) : LocalActor)
               (supervisor.start!
                (ActorParams name: "cache" run: ready-service dependencies: ["database"]))
               (let ((release (gate)) (cleaning (gate)))
                 (supervisor.start!
                  (ActorParams name: "api" dependencies: ["cache"]
                    run: (lambda (ready)
                           (unwind-protect
                             (ready-service ready)
                             (begin (channel-put cleaning #t) (channel-get release))))))
                 (using (cache (supervisor.lookup "cache") : ChildStatus)
                   (-> cache.actor 'finish test-protocol))
                 (let (closer (call-async (lambda () (host.close))))
                   (check (channel-get cleaning 2 'timeout) => #t)
                   (check (ping-actor root) => 'OK)
                   (channel-put release #t)
                   (check (join closer) ? void?)
                   (check (thread-dead? root.thread) => #t))))))
         config: (SupervisorConfig shutdown-order: 'dependency)))

      (test-case "ordered shutdown timeout retains prerequisites until an explicit retry"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (using (root (supervisor.start! (ActorParams name: "database" run: ready-service)) : LocalActor)
               (let ((release (gate)) (cleaning (gate)))
                 (supervisor.start!
                  (ActorParams name: "api" shutdown-timeout: .05
                    dependencies: ["database"]
                    run: (lambda (ready)
                           (unwind-protect
                             (ready-service ready)
                             (begin (channel-put cleaning #t) (channel-get release))))))
                 (check-exception (host.close) IOError?)
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (check (ping-actor root) => 'OK)
                 (check-exception (supervisor.stop! "database") ActorError?)
                 (channel-put release #t)
                 (await (lambda () (status-in supervisor "api" 'stopped)))
                 (check (ping-actor root) => 'OK)
                 (host.close)
                 (check (thread-dead? root.thread) => #t)))))
         config: (SupervisorConfig shutdown-order: 'dependency shutdown-timeout: .2)))

      (test-case "a dependent cannot synchronously restart its prerequisite"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (let (result (gate))
               (supervisor.start! (ActorParams name: "database" run: ready-service))
               (supervisor.start!
                (ActorParams name: "api" dependencies: ["database"]
                  run: (lambda (ready)
                         (completion-post! ready (void))
                         (channel-put result (with-catch values (lambda () (supervisor.restart! "database"))))
                         (receive-service))))
               (check (channel-get result 2 'timeout) ? ActorError?)
               (check (status-in supervisor "database" 'running) ? ChildStatus?)
               (check (status-in supervisor "api" 'running) ? ChildStatus?)
               (supervisor.start-supervisor!
                (SupervisorParams name: "group" dependencies: ["database"]
                  initialize: (lambda ((nested : Supervisor))
                                (channel-put result
                                  (with-catch values (lambda () (supervisor.restart! "database")))))))
               (check (channel-get result 2 'timeout) ? ActorError?)
               (check (status-in supervisor "group" 'running) ? ChildStatus?))))))

      (test-case "the aggregate shutdown deadline also prevents later dependency waves"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (using (root (supervisor.start! (ActorParams name: "database" run: ready-service)) : LocalActor)
               (let ((release (gate)) (cleaning (gate)))
                 (supervisor.start!
                  (ActorParams name: "api" shutdown-timeout: 10
                    dependencies: ["database"]
                    run: (lambda (ready)
                           (unwind-protect
                             (ready-service ready)
                             (begin (channel-put cleaning #t) (channel-get release))))))
                 (check-exception (host.close) IOError?)
                 (check (channel-get cleaning 2 'timeout) => #t)
                 ;; The same absolute budget fences the owner, even though
                 ;; this child's independent shutdown timeout has not elapsed.
                 (channel-put release #t)
                 (await (lambda () (status-in supervisor "api" 'stopped)))
                 (check (ping-actor root) => 'OK)
                 (host.close)
                 (check (thread-dead? root.thread) => #t)))))
         config: (SupervisorConfig shutdown-order: 'dependency shutdown-timeout: .15)))

      (test-case "nested initialization owns readiness while the parent remains responsive"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((root (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (let* ((entered (gate)) (release (gate))
                    (caller
                     (call-async
                      (lambda ()
                        (root.start-supervisor!
                         (SupervisorParams name: "group"
                           initialize: (lambda ((nested : Supervisor))
                                         (check (actor-thread? (current-thread)) => #t)
                                         (check-eq? (current-host) host)
                                         (nested.start! (ActorParams name: "group/worker" run: ready-service))
                                         (channel-put entered nested)
                                         (channel-get release))))))))
               (using (nested (channel-get entered 2 'timeout) : Supervisor)
                 (check (actors.lookup "group") => #f)
                 (check (try-register host "group") ? Error?)
                 (check-eq? (root.supervisor "group") nested)
                 (using (status (root.lookup "group") : ChildStatus)
                   (check status.kind => 'supervisor)
                   (check status.state => 'starting))
                 (root.start! (ActorParams name: "independent" run: ready-service))
                 (using (status (root.lookup "independent") : ChildStatus)
                   (check status.kind => 'actor))
                 (check (root.supervisor "independent") => #f)
                 (check (root.supervisor "missing") => #f)
                 (channel-put release #t)
                 (check-eq? (join caller) nested)
                 (check-exception (Closer nested) interface-cast-error?)
                 (check (actors.lookup "group") ? LocalActor?)))))))

      (test-case "recursive restart joins the old subtree and returns fresh facades and actors"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (root (host.supervisor) : Supervisor)
             (let ((starts 0) (cleanups 0))
               (using ((outer
                        (root.start-supervisor!
                         (SupervisorParams name: "group"
                           initialize:
                           (lambda ((nested : Supervisor))
                             (check cleanups => starts)
                             (set! starts (1+ starts))
                             (nested.start-supervisor!
                              (SupervisorParams name: "group/inner"
                                initialize:
                                (lambda ((inner : Supervisor))
                                  (inner.start!
                                   (ActorParams name: "group/leaf"
                                     run: (lambda (ready)
                                            (unwind-protect
                                              (ready-service ready)
                                              (set! cleanups (1+ cleanups))))))))))))
                        : Supervisor)
                       (inner (outer.supervisor "group/inner") : Supervisor)
                       (leaf (inner.lookup "group/leaf") : ChildStatus))
                 (check (root.restart! "group") ? LocalActor?)
                 (using ((fresh (root.supervisor "group") : Supervisor)
                         (fresh-inner (fresh.supervisor "group/inner") : Supervisor)
                         (fresh-leaf (fresh-inner.lookup "group/leaf") : ChildStatus))
                   (check (eq? fresh outer) => #f)
                   (check (eq? fresh-inner inner) => #f)
                   (check (eq? fresh-leaf.actor leaf.actor) => #f)
                   (check (thread-dead? leaf.actor.thread) => #t)
                   (check-exception (outer.children) Closed?)
                   (check-exception (inner.children) Closed?)
                   (check starts => 2)
                   (check cleanups => 1)
                   (check (root.remove! "group") => #t)
                   (check cleanups => 2)
                   (check (root.supervisor "group") => #f)
                   (check (try-register host "group/leaf") ? Handle?))))))))

      (test-case "failed nested initialization retains ownership until descendants finish cleanup"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (root (host.supervisor) : Supervisor)
             (let ((cleaning (gate)) (release (gate)))
               (check-exception
                (root.start-supervisor!
                 (SupervisorParams name: "group"
                   initialize:
                   (lambda ((nested : Supervisor))
                     (nested.start!
                      (ActorParams name: "group/worker"
                        run: (lambda (ready)
                               (unwind-protect
                                 (ready-service ready)
                                 (begin (channel-put cleaning #t) (channel-get release))))))
                     (error "nested startup refused"))))
                ActorError?)
               (check (channel-get cleaning 2 'timeout) => #t)
               (check (status-in root "group" 'stopping) ? ChildStatus?)
               (check (try-register host "group") ? Error?)
               (check (try-register host "group/worker") ? Error?)
               (channel-put release #t)
               (await (lambda () (status-in root "group" 'failed)))
               (check (try-register host "group") ? Handle?)
               (check (try-register host "group/worker") ? Handle?))))))

      (test-case "nested startup timeout owns a blocked initializer and rejects its late admission"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((root (host.supervisor) : Supervisor)
                   (actors (host.actor-host) : ActorHost))
             (let* ((entered (gate)) (release (gate)) (late (gate))
                    (caller
                     (call-async
                      (lambda ()
                        (root.start-supervisor!
                         (SupervisorParams name: "group" startup-timeout: .15 shutdown-timeout: .15
                           initialize:
                           (lambda ((nested : Supervisor))
                             (channel-put entered
                               (nested.start! (ActorParams name: "group/worker" run: ready-service)))
                             (channel-get release)
                             (channel-put late
                               (with-catch values
                                (lambda ()
                                  (nested.start! (ActorParams name: "group/late" run: ready-service))))))))))))
               (using (leaf (channel-get entered 2 'timeout) : LocalActor)
                 (check (join caller) ? ActorError?)
                 (await (lambda () (thread-dead? leaf.thread)))
                 (using (status (root.lookup "group") : ChildStatus)
                   (check status.state => 'stopping)
                   (check (thread-dead? status.actor.thread) => #f))
                 (check (try-register host "group") ? Error?)
                 (check (actors.lookup "group") => #f)
                 (channel-put release #t)
                 (check (channel-get late 2 'timeout) ? ActorError?)
                 (await (lambda () (status-in root "group" 'failed)))
                 (check (actors.lookup "group/late") => #f)
                 (check (try-register host "group") ? Handle?)))))))

      (test-case "nested restart timeout cannot overlap or replay a replacement"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (root (host.supervisor) : Supervisor)
             (let ((starts 0) (release (gate)) (cleaning (gate)))
               (using (nested
                       (root.start-supervisor!
                        (SupervisorParams name: "group" shutdown-timeout: .1
                          initialize:
                          (lambda ((nested : Supervisor))
                            (set! starts (1+ starts))
                            (nested.start!
                             (ActorParams name: "group/worker"
                               run: (lambda (ready)
                                      (unwind-protect
                                        (ready-service ready)
                                        (when (= starts 1)
                                          (channel-put cleaning #t)
                                          (channel-get release)))))))))
                       : Supervisor)
                 (check-exception (root.restart! "group") ActorError?)
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (check starts => 1)
                 (check (nested.children) ? pair?)
                 (channel-put release #t)
                 (await (lambda () (status-in root "group" 'stopped)))
                 (check starts => 1)
                 (check-exception (nested.children) Closed?)
                 (check (try-register host "group") ? Error?)
                 (check (root.restart! "group") ? LocalActor?)
                 (check starts => 2)))))))

      (test-case "initializers and descendants cannot synchronously join ancestor subtrees"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (root (host.supervisor) : Supervisor)
             (let (results (gate))
               (root.start-supervisor!
                (SupervisorParams name: "group"
                  initialize:
                  (lambda ((nested : Supervisor))
                    (channel-put results (with-catch values (lambda () (root.stop! "group"))))
                    (nested.start-supervisor!
                     (SupervisorParams name: "group/inner"
                       initialize:
                       (lambda ((inner : Supervisor))
                         (inner.start!
                          (ActorParams name: "group/leaf"
                            run: (lambda (ready)
                                   (completion-post! ready (void))
                                   (channel-put results (with-catch values (lambda () (root.restart! "group"))))
                                   (channel-put results (with-catch values (lambda () (nested.remove! "group/inner"))))
                                   (receive-service))))))))))
               (for-each (lambda (_) (check (channel-get results 2 'timeout) ? ContractViolation?)) [1 2 3])
               (check (root.stop! "group") => #t))))))

      (test-case "nested restart intensity is independent and does not implicitly escalate"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (root (host.supervisor) : Supervisor)
             (let (starts 0)
               (using (nested
                       (root.start-supervisor!
                        (SupervisorParams name: "group" config: (SupervisorConfig restart-limit: 1)
                          initialize:
                          (lambda ((nested : Supervisor))
                            (set! starts (1+ starts))
                            (nested.start! (ActorParams name: "group/worker" run: ready-service)))))
                       : Supervisor)
                 (using (first (nested.lookup "group/worker") : ChildStatus)
                   (-> first.actor 'crash test-protocol)
                   (using (second
                           (await (lambda ()
                                    (using (status (nested.lookup "group/worker") : ChildStatus)
                                      (and (eq? status.state 'running)
                                           (not (eq? status.actor first.actor)) status))))
                           : ChildStatus)
                     (-> second.actor 'crash test-protocol)))
                 (await (lambda () (status-in nested "group/worker" 'failed)))
                 (using (status (root.lookup "group") : ChildStatus)
                   (check status.state => 'running)
                   (check status.restarts => 0))
                 (check starts => 1)))))
         config: (SupervisorConfig restart-limit: 0)))

      (test-case "nested prerequisites are sibling-scoped and publish subtree readiness"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (root (host.supervisor) : Supervisor)
             (root.start! (ActorParams name: "database" run: ready-service))
             (root.stop! "database")
             (let* ((starts 0)
                    (caller
                     (call-async
                      (lambda ()
                        (root.start-supervisor!
                         (SupervisorParams name: "group"
                           dependencies: ["database"]
                           initialize:
                           (lambda ((nested : Supervisor))
                             (set! starts (1+ starts))
                             (check-exception
                              (nested.start!
                               (ActorParams name: "group/bad" run: ready-service
                                 dependencies: ["database"]))
                              ActorError?)
                             (nested.start! (ActorParams name: "group/worker" run: ready-service)))))))))
               (await (lambda () (status-in root "group" 'waiting)))
               (check (root.supervisor "group") => #f)
               (check starts => 0)
               (root.restart! "database")
               (check (join caller) ? ActorError?)
               (check (root.supervisor "group") ? is-Supervisor?)
               (check starts => 1)
               (root.start!
                (ActorParams name: "api" run: ready-service
                  dependencies: ["group"]))
               (check-exception (root.remove! "group") ActorError?)
               (root.stop! "group")
               (await (lambda () (status-in root "api" 'stopped))))))))

      (test-case "Host shutdown shares its absolute budget across recursive owners"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((self (interface-instance-object host) : local-host)
                   (root (host.supervisor) : Supervisor))
             (let ((release (gate)) (cleaning (gate)))
               (using (outer
                       (root.start-supervisor!
                        (SupervisorParams name: "group"
                          initialize:
                          (lambda ((nested : Supervisor))
                            (nested.start-supervisor!
                             (SupervisorParams name: "group/inner"
                               initialize:
                               (lambda ((inner : Supervisor))
                                 (inner.start!
                                  (ActorParams name: "group/leaf"
                                    run: (lambda (ready)
                                           (unwind-protect
                                             (ready-service ready)
                                             (begin (channel-put cleaning #t) (channel-get release))))))))))))
                       : Supervisor)
                 (def owner
                   (using (status (root.lookup "group") : ChildStatus) status.actor.thread))
                 (check-exception (host.close) IOError?)
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (check self.closed? => #f)
                 (check (outer.children) ? pair?)
                 (channel-put release #t)
                 (await (lambda () (thread-dead? owner)))
                 (host.close)
                 (check self.close-done? => #t)))))
         config: (SupervisorConfig shutdown-timeout: .15)))

      (test-case "reaction Timeout drains its subtree before the parent restarts it"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((registry (faulty-supervision-registry inner: (SupervisionRegistry (interface-instance-object host))
                                                        fail-name: "group/fault" timeout?: #t) : faulty-supervision-registry)
                   (root (call-with-host host
                           (lambda () (new-supervisor (SupervisionRegistry registry) (SupervisorConfig)))) : Supervisor))
             (let ((starts 0) (release (gate)) (cleaning (gate)))
               (unwind-protect
                 (using (nested
                         (root.start-supervisor!
                          (SupervisorParams name: "group"
                            initialize:
                            (lambda ((nested : Supervisor))
                              (set! starts (1+ starts))
                              (nested.start!
                               (ActorParams name: "group/worker"
                                 run: (lambda (ready)
                                        (unwind-protect
                                          (ready-service ready)
                                          (when (= starts 1)
                                            (channel-put cleaning #t)
                                            (channel-get release)))))))))
                         : Supervisor)
                   (check-exception
                    (nested.start! (ActorParams name: "group/fault" run: (lambda (_) (error "startup failure"))))
                    ActorError?)
                   (check (channel-get cleaning 2 'timeout) => #t)
                   (check starts => 1)
                   (check (try-register host "group/worker") ? Error?)
                   (channel-put release #t)
                   (await (lambda ()
                            (using (status (root.lookup "group") : ChildStatus)
                              (and (eq? status.state 'running) (= status.restarts 1)))))
                   (check starts => 2)
                   (check-exception (nested.children) Closed?)
                   (check (eq? (root.supervisor "group") nested) => #f))
                 (begin
                   (channel-close release)
                   (supervisor-shutdown! root))))))))

      (test-case "inspection does not retry failed final reservation release"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((registry
                    (faulty-supervision-registry
                     inner: (SupervisionRegistry (interface-instance-object host))
                     fail-name: "held" persistent?: #t) : faulty-supervision-registry)
                   (root (call-with-host host
                           (lambda ()
                             (new-supervisor (SupervisionRegistry registry)
                                             (SupervisorConfig shutdown-timeout: .2)))) : Supervisor))
             (unwind-protect
               (begin
                 (root.start! (ActorParams name: "held" run: ready-service))
                 (root.stop! "held")
                 (check-exception (supervisor-shutdown! root) IOError?)
                 ;; Wake the owner for its second cleanup attempt; after that
                 ;; failure, further mailbox traffic must leave release paused.
                 (root.children)
                 (await (lambda () (fx>= registry.attempts 2)))
                 (let (attempts registry.attempts)
                   (for-each (lambda (_) (check (root.children) ? pair?)) '(1 2 3))
                   (check registry.attempts => attempts))
                 (set! registry.armed? #f)
                 ;; Successful cleanup still reports the retained owner failure.
                 (check-exception (supervisor-shutdown! root) Error?)
                 (check-exception (root.children) Closed?)
                 (check (try-register host "held") ? Handle?))
               (begin
                 (set! registry.armed? #f)
                 (ignore-errors (supervisor-shutdown! root))))))))

      (test-case "ordered shutdown visits a deep reconverging graph"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using ((supervisor (host.supervisor) : Supervisor)
                   (root (supervisor.start! (ActorParams name: "root" run: ready-service)) : LocalActor))
             (let ((previous ["root"])
                   (cleaning (gate)) (release (gate)))
               ;; Two nodes per layer, each depending on both previous nodes:
               ;; linear graph size but exponentially many paths to the root.
               (for-each
                (lambda (layer)
                  (let (names (map (lambda (side) (string-append (number->string layer) side))
                                   '("/a" "/b")))
                    (for-each
                     (lambda (name)
                       (supervisor.start!
                        (ActorParams name: name
                          dependencies: previous
                          run: (if (= layer 27)
                                 (lambda (ready)
                                   (unwind-protect
                                     (ready-service ready)
                                     (begin (channel-put cleaning #t) (channel-get release))))
                                 ready-service))))
                     names)
                    (set! previous names)))
                (iota 28))
               (let (closer (call-async (lambda () (host.close))))
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (check (channel-get cleaning 2 'timeout) => #t)
                 (check (ping-actor root) => 'OK)
                 (channel-put release #t)
                 (channel-put release #t)
                 (check (join closer) ? void?)
                 (check (thread-dead? root.thread) => #t)))))
         config: (SupervisorConfig shutdown-order: 'dependency)))

      (test-case "policy validation and child snapshots do not expose the mutable startup specification"
        (with-supervisor
         (lambda ((host : Host) gate)
           (using (supervisor (host.supervisor) : Supervisor)
             (check-exception (ActorParams name: "bad" run: ready-service restart: 'unknown)
                              ContractViolation?)
             (check-exception (ActorParams name: "bad" run: ready-service dependencies: [42]) ContractViolation?)
             (check-exception (SupervisorConfig shutdown-order: 'unknown) ContractViolation?)
             (for-each
              (lambda (params) (check-exception (supervisor.start! params) ActorError?))
              [(ActorParams name: "bad" run: ready-service startup-timeout: 0)
               (ActorParams name: "bad" run: ready-service shutdown-timeout: +inf.0)])
             (check (supervisor.children) => [])
             (using (params (ActorParams name: "worker" run: ready-service restart: 'temporary) : ActorParams)
               (def peer (supervisor.start! params))
               (check-exception (set! params.restart 'unknown) ContractViolation?)
               (check params.restart => 'temporary)
               (set! params.restart 'permanent)
               (-> peer 'finish test-protocol)
               (await (lambda () (status-in supervisor "worker" 'stopped)))
               (check (length (supervisor.children)) => 1)))))))))
 (else (begin)))
