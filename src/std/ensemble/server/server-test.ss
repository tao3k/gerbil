;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Provisioned Server ownership, service ordering, and restart context
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/io
          :std/actor
          :std/sync/channel
          :std/sync/completion
          :std/sync/threads
          :std/ensemble/host/api
          :std/ensemble/svc/sys/logger
          :std/ensemble/svc/sys/control
          :std/ensemble/server
          :std/ensemble/server/util)
  (export server-test)

  (def test-passphrase #u8(11 22 33 44))

  (def (with-server-home (proc : :procedure))
    => :void
    (call-with-temporary-directory "ensemble-server-"
      (lambda (root)
        (let (home (path-expand "server" (path-normalize root)))
          (using (config (create-server! "test.example" test-passphrase directory: home) : ServerConfig)
            (set! config.host-config.memory-budget (expt 2 27))
            (write-server-config! home config))
          (proc home))))
    (void))

  (def (service-factory (name   : :string)
                        (events : Channel)
                        (dependencies : List := []))
    => :procedure
    (lambda (config)
      (using (server (current-server) : Server)
        (channel-put events ['factory name (current-directory) (current-server-directory) (server.name)]))
      (ActorParams
       name: name dependencies: dependencies
       run: (lambda (ready)
              (using (server (current-server) : Server)
                (let ((directory (path-strip-trailing-directory-separator (current-directory)))
                      (home (current-server-directory)))
                  (write-file-string "started" name)
                  (channel-put events ['start name directory home (server.name)])
                  (completion-post! ready (void))
                  (unwind-protect
                    (let/cc done
                      (while #t
                        (<- protocol: proto:/actor/control
                            ,(@status
                             (--> (!OK [name config directory home (server.name)])))
                            ,(@ping)
                            ,(@shutdown (done (void))))))
                    (channel-put events ['stop name
                                         (and (server.service actor:/sys/logger) #t)]))))))))

  (def (take-events (events : Channel)
                    (count  : :fixnum))
    => List
    (let loop ((n count) (result []))
      (if (fxzero? n)
        (reverse! result)
        (loop (fx1- n) (cons (channel-get events 5 'timeout) result)))))

  (def server-test
    (test-suite "Server runtime"
      (test-case "home ownership, metadata, ambient context and Closer downcast"
        (with-server-home
         (lambda (home)
           (let ((before (current-directory)) (ambient (current-server)))
             (using (server (new-server home test-passphrase logger-on-error: void) : Server)
               (unwind-protect
                 (begin
                   (check (server.name) => "test.example")
                   (check (server.directory) => home)
                   (check (server.host) ? Host?)
                   (check (server.service actor:/sys/logger) ? Handle?)
                   (check (server.service "/app/missing/v0") => #f)
                   (check (server.status actor:/sys/logger) ? LoggerStatus?)
                   (check-exception (new-server home test-passphrase logger-on-error: void) Timeout?)
                   (call-with-server server
                     (lambda ()
                       (check (current-server) => server)
                       (check (current-server-directory) => home)
                       (check (current-host) => (server.host))))
                   (check (current-directory) => before)
                   (check (current-server) => ambient))
                 (using (closer (Closer server) : Closer) (closer.close)))
               (server.close)
               (check (server.service actor:/sys/logger) => #f)
               (check-exception (server.start! actor:/sys/logger) Closed?))
             (using (again (new-server home test-passphrase logger-on-error: void) : Server)
               (again.close))))))

      (test-case "system readiness, per-service directories, dependent restart and stop/start"
        (with-server-home
         (lambda (home)
           (let ((events (make-channel))
                 (sys "/sys/test/v0") (app "/app/test/v0"))
             (write-service-config! sys "system-options" home)
             (write-service-config! app "application-options" home)
             (using (server (new-server home test-passphrase
                             system: [(cons sys (service-factory sys events))]
                             application: [(cons app (service-factory app events))]
                             logger-on-error: void) : Server)
               (unwind-protect
                 (begin
                   (check (map car (take-events events 4)) => '(factory start factory start))
                   (check (server.status sys)
                          => [sys "system-options" (service-directory sys home) home "test.example"])
                   (check (server.status app)
                          => [app "application-options" (service-directory app home) home "test.example"])
                   (check (read-file-string (path-expand "started" (service-directory sys home))) => sys)
                   (check (read-file-string (path-expand "started" (service-directory app home))) => app)
                   (let (handle (server.service app))
                     (server.restart! sys)
                     (check (server.service app) => handle))
                   (let (events (take-events events 4))
                     (check (map (lambda (event) (take event 2)) events)
                            => [['stop app] ['stop sys] ['start sys] ['start app]]))
                   (check (server.stop! sys) => #t)
                   (check (take-events events 2) => [['stop app #t] ['stop sys #t]])
                   (check (server.service sys) => #f)
                   (check (server.service app) => #f)
                   (server.start! sys)
                   (check (map cadr (take-events events 2)) => [sys app])
                   (check (server.service app) ? Handle?)
                   (server.start! sys)
                   (check (channel-try-get events 'empty) => 'empty)
                   (check (server.stop! "/app/missing/v0") => #f))
                 (server.close)))
             (check (take-events events 2) => [['stop app #t] ['stop sys #t]])))))

      (test-case "control hands shutdown to the owner before ordered Server close"
        (with-server-home
         (lambda (home)
           (let ((pending (make-completion)) (events (make-channel)) (app "/app/test/v0"))
             (using (server (new-server home test-passphrase
                             system: [(cons actor:/sys/control
                                        (lambda (_)
                                          (new-control-params pending prepare-restart: identity)))]
                             application: [(cons app (service-factory app events))]
                             logger-on-error: void)
                            : Server)
               (unwind-protect
                 (begin
                   (check (map car (take-events events 2)) => '(factory start))
                   (thread-join!/error
                    (spawn/name 'control-owner-test-client
                      (lambda ()
                        (call-with-server server
                          (lambda ()
                            (using (control (new-control-client (server.service actor:/sys/control))
                                            : Control)
                              (control.shutdown!)))))))
                   (using (action (completion-wait! pending) : ControlAction)
                     (check action.action => 'shutdown))
                   (check (server.state) => 'running)
                   (server.close)
                   (check (server.state) => 'closed)
                   (check (take-events events 1) => [['stop app #t]]))
                 (server.close)))))))

      (test-case "system startup failure prevents application construction and releases resources"
        (with-server-home
         (lambda (home)
           (let ((events (make-channel)) (app-called? #f))
             (check-exception
              (new-server home test-passphrase
                system: [(cons "/sys/first/v0" (service-factory "/sys/first/v0" events))
                         (cons "/sys/broken/v0" (lambda (_)
                                               (ActorParams name: "/sys/broken/v0"
                                                            run: (lambda (_) (error "startup failure")))))]
                application: [(cons "/app/test/v0" (lambda (_)
                                                  (set! app-called? #t)
                                                  (error "app must not be constructed")))]
                logger-on-error: void)
              ActorError?)
             (check app-called? => #f)
             (check (map car (take-events events 3)) => '(factory start stop))
             (using (server (new-server home test-passphrase logger-on-error: void) : Server)
               (server.close))))))

      (test-case "subtree actors retain service context after supervised restart"
        (with-server-home
         (lambda (home)
           (let ((events (make-channel)) (subtree #f) (name "/app/tree/v0") (child "/app/tree/worker/v0"))
             (using (server
                     (new-server home test-passphrase logger-on-error: void
                       application:
                       [(cons name (lambda (_)
                                  (SupervisorParams name: name
                                    initialize:
                                    (lambda ((supervisor : Supervisor))
                                      (set! subtree supervisor)
                                      (supervisor.start! ((service-factory child events) "nested"))))))]) : Server)
               (unwind-protect
                 (begin
                   (take-events events 2)
                   (using ((supervisor subtree : Supervisor)
                           (status (supervisor.lookup child) : ChildStatus))
                     (check (->> status.actor (!Status) proto:/actor/control)
                            ? !OK?)
                     (supervisor.restart! child))
                   (let (events (take-events events 2))
                     (check (car (car events)) => 'stop)
                     (check (caddr (cadr events)) => (service-directory name home)))
                   (using ((supervisor subtree : Supervisor)
                           (status (supervisor.lookup child) : ChildStatus))
                     (check (->> status.actor (!Status) proto:/actor/control)
                            => (!OK [child "nested" (service-directory name home) home "test.example"]))))
                 (server.close)))))))

      (test-case "shutdown timeout retains ownership and close can be retried"
        (with-server-home
         (lambda (home)
           (let ((release (make-channel)) (refused (make-channel)) (name "/app/slow/v0"))
             (using (server
                     (new-server home test-passphrase logger-on-error: void
                       application:
                       [(cons name
                          (lambda (_)
                            (ActorParams name: name shutdown-timeout: .05
                              run: (lambda (ready)
                                     (using (owner (current-server) : Server)
                                       (channel-put refused
                                         (try (owner.close) #f (catch (e) (ContractViolation? e)))))
                                     (completion-post! ready (void))
                                     (<- protocol: proto:/actor/control
                                         ((!Shutdown)
                                          (channel-get release)
                                          (--> (!OK 'shutdown))))))))]) : Server)
               (unwind-protect
                 (using ((host (server.host) : Host)
                         (actors (host.actor-host) : ActorHost)
                         (peer (actors.lookup name) : LocalActor))
                   (check (channel-get refused 5 'timeout) => #t)
                   (check-exception (server.close) ActorError?)
                   (check-exception (new-server home test-passphrase logger-on-error: void) Timeout?)
                   (channel-put release #t)
                   (thread-join!/error peer.thread)
                   (server.close))
                 (channel-put release #t)
                 (server.close)))
             (using (again (new-server home test-passphrase logger-on-error: void) : Server)
               (again.close))))))

      (test-case "bad credentials release the home lock without changing stored identity"
        (with-server-home
         (lambda (home)
           (check-exception (new-server home #u8(99) logger-on-error: void) exception?)
           (using (server (new-server home test-passphrase logger-on-error: void) : Server)
             (server.close))))))))
 (else (export)))
