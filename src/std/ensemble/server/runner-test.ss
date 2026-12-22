;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Process replacement is exercised only in disposable child processes
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/format
          :std/interface
          :std/io
          :std/actor
          :std/misc/process
          :std/os/error
          :std/sync/completion
          :std/sync/threads
          :std/ensemble/host/api
          :std/ensemble/server
          :std/ensemble/server/util
          :std/ensemble/svc/sys/control)
  (export runner-test)

  (def passphrase #u8(11 22 33 44))

  (def (with-home (proc : :procedure))
    => :void
    (call-with-temporary-directory "server-runner-"
      (lambda (root)
        (let (home (path-expand "server" (path-normalize root)))
          (using (config (create-server! "runner.example" passphrase directory: home) : ServerConfig)
            (set! config.host-config.memory-budget (expt 2 27))
            (set! config.host-config.supervisor-config.restart-limit 0)
            (write-server-config! home config))
          (proc home))))
    (void))

  (def (call-control (runner : ServerRunner)
                      (proc   : :procedure))
    => :t
    (thread-join!/error
     (spawn/name 'runner-test-client
       (lambda ()
         (using (server (runner.server) : Server)
           (call-with-server server
             (lambda ()
               (proc (new-control-client (server.service actor:/sys/control))))))))))

  (def (failing-service (name : :string)
                        (gate : Completion))
    => :procedure
    (lambda (_)
      (ActorParams name: name restart: 'permanent
        run: (lambda (ready)
               (completion-post! ready (void))
               (completion-wait! gate)
               (error "service failure")))))

  (def (run-child (body : :t))
    => :string
    (invoke "gxi"
      ["-e" (format "%s"
               `(begin
                  (import :std/ensemble/server :std/ensemble/server/util
                          :std/ensemble/svc/sys/control :std/ensemble/host/api
                          :std/sync/completion :std/sync/threads :std/actor
                          :std/os/pid :std/os/error :std/os/file :std/os/exec :std/misc/process)
                  ,body))]
      stdout-redirection: #t))

  ;; The control call runs in an actor with the Server's routing context.
  (def (child-control (action : :t))
    => :t
    `(thread-join!/error
      (spawn/name 'control-client
        (lambda ()
          (call-with-server server
            (lambda ()
              (using (control (new-control-client (server.service actor:/sys/control)) : Control)
                ,action)))))))

  (def (application-params _)
    (ActorParams name: "/app/control-test/v0"
                 run: (lambda (ready)
                        (completion-post! ready (void))
                        (let/cc done
                          (<- protocol: proto:/actor/control
                              ,(@shutdown (done (void))))))))

  (def runner-test
    (test-suite "Server process runner"
      (test-case "Control starts, stops and restores an application factory"
        (with-home
         (lambda (home)
           (def name "/app/control-test/v0")
           (def entry 'std/ensemble/server/runner-test#application-params)
           (def spec (ServiceModule uploads: [] entry: entry))
           (using (runner (new-server-runner home passphrase
                            launch: (ServerLaunch executable: "/bin/sh")) : ServerRunner)
             (unwind-protect
               (call-control runner
                 (lambda ((control : Control))
                   (check-exception (control.start-service! name (ServiceModule uploads: [] entry: 'missing-factory)) ActorError?)
                   (check (control.start-service! name spec #t) ? Handle?)
                   (check (control.start-service! name spec) ? Handle?)
                   (check-exception (control.stop-service! actor:/sys/control) ActorError?)
                   (check (control.stop-service! name) => #t)
                   (check (control.start-service! name) ? Handle?)))
               (runner.close)))
           (using (server (new-server home passphrase logger-on-error: void) : Server)
             (unwind-protect
               (check (server.service name) ? Handle?)
               (server.close))))))
      (test-case "shutdown closes ownership and rejects invalid replacement before acceptance"
        (with-home
         (lambda (home)
           (using ((runner (new-server-runner home passphrase
                             launch: (ServerLaunch executable: "/bin/sh")) : ServerRunner)
                   (server (runner.server) : Server))
             (unwind-protect
               (begin
                 (using (launch (runner.launch) : ServerLaunch)
                   (check launch.environment => []))
                 (call-control runner
                   (lambda ((control : Control))
                     (check-exception (control.restart! (RestartParams executable: "/nonexistent/runner")) Error?)
                     (check-exception (control.restart! (RestartParams gerbil-home: home)) Error?)
                     (using (status (control.status) : ControlStatus)
                       (check status.pending => #f))
                     (control.shutdown!)))
                 (check (runner.run) => 0)
                 (check (server.state) => 'closed))
               (runner.close))
             (using (again (new-server home passphrase logger-on-error: void) : Server)
               (again.close))))))
      (test-case "terminal failure accepts arbitrary raised values"
        (with-home
         (lambda (home)
           (using (runner (new-server-runner home passphrase
                           launch: (ServerLaunch executable: "/bin/sh")) : ServerRunner)
             (unwind-protect
               (begin
                 (runner.fail! #f)
                 (check (runner.run) => 1))
               (runner.close))))))
      (test-case "exhausted system recovery is terminal"
        (with-home
         (lambda (home)
           (let (gate (make-completion))
             (using (runner (new-server-runner home passphrase
                             launch: (ServerLaunch executable: "/bin/sh")
                             system: [(cons "/sys/broken/v0" (failing-service "/sys/broken/v0" gate))])
                            : ServerRunner)
               (unwind-protect
                 (begin
                   (completion-post! gate (void))
                   (check (runner.run) => 1))
                 (runner.close)))))))
      (test-case "exhausted application recovery does not terminate the process"
        (with-home
         (lambda (home)
           (let (gate (make-completion))
             (using ((runner (new-server-runner home passphrase
                              launch: (ServerLaunch executable: "/bin/sh")
                              application: [(cons "/app/broken/v0" (failing-service "/app/broken/v0" gate))])
                             : ServerRunner)
                     (server (runner.server) : Server))
               (unwind-protect
                 (begin
                   (completion-post! gate (void))
                   (let loop ((attempts 500))
                     (when (and (server.service "/app/broken/v0") (fxpositive? attempts))
                       (thread-sleep! .01)
                       (loop (fx1- attempts))))
                   (check (server.service "/app/broken/v0") => #f)
                   (call-control runner (lambda ((control : Control)) (control.shutdown!)))
                   (check (runner.run) => 0))
                 (runner.close)))))))
      (test-case "failed close retains ownership until cooperative cleanup finishes"
        (with-home
         (lambda (home)
           (let ((release (make-completion)) (thread #f))
             (using ((runner (new-server-runner home passphrase
                              launch: (ServerLaunch executable: "/bin/sh")
                              application:
                              [(cons "/app/slow/v0"
                                 (lambda (_)
                                   (ActorParams name: "/app/slow/v0" shutdown-timeout: .05
                                     run: (lambda (ready)
                                            (set! thread (current-thread))
                                            (completion-post! ready (void))
                                            (<- protocol: proto:/actor/control
                                                ((!Shutdown)
                                                 (completion-wait! release)
                                                 (--> (!OK 'shutdown))))))))])
                             : ServerRunner)
                     (server (runner.server) : Server))
               (unwind-protect
                 (begin
                   (call-control runner (lambda ((control : Control)) (control.shutdown!)))
                   (check-exception (runner.run) ActorError?)
                   (check (server.state) => 'closing)
                   (check-exception (new-server home passphrase logger-on-error: void) Timeout?)
                   (completion-post! release (void))
                   (thread-join!/error thread)
                   (check (runner.run) => 0))
                 (completion-try-post! release (void))
                 (runner.close)))))))
      (test-case "replacement preserves PID and applies argv, environment and native cwd"
        (with-home
         (lambda (home)
           (let* ((output
                   (run-child
                    `(using ((runner (new-server-runner ,home ',passphrase
                                       launch: (ServerLaunch executable: "/bin/sh"
                                                arguments: '("-c" "printf '%s\\n' \"$$\" \"$PWD\" \"$VALUE\" \"$1\"" "sh" "argument")
                                                environment: '("VALUE=explicit") directory: ,home)
                                       application:
                                       [(cons "/app/cleanup/v0"
                                          (lambda (_)
                                            (ActorParams name: "/app/cleanup/v0"
                                              run: (lambda (ready)
                                                     (completion-post! ready (void))
                                                     (let/cc done
                                                       (<- protocol: proto:/actor/control
                                                           ((!Shutdown)
                                                             (--> (!OK 'shutdown))
                                                             (call-with-output-file ,(path-expand "cleaned" home)
                                                               (lambda (port) (display "cleaned" port)))
                                                             (done (void)))))))))])
                                      : ServerRunner)
                             (server (runner.server) : Server))
                       (displayln (getpid))
                       (force-output)
                       ,(child-control '(control.restart!))
                       (runner.run))))
                  (lines (string-split output #\newline)))
             (check (car lines) => (cadr lines))
             (check (take (cddr lines) 3) => [home "explicit" "argument"]))
           (check (read-file-string (path-expand "cleaned" home)) => "cleaned")
           (using (again (new-server home passphrase logger-on-error: void) : Server)
             (again.close)))))
      (test-case "installation replacement relocates the executable and passes the explicit environment"
        (with-home
         (lambda (home)
           (let ((old (path-expand "old" home)) (new (path-expand "new" home)))
             (for-each
              (lambda (root)
                (create-directory* (path-expand "bin" root))
                (create-directory* (path-expand "lib" root))
                (call-with-output-file (path-expand "bin/runtime" root)
                  (lambda (port)
                    (display "#!/bin/sh\nself=$0\nshift\nexec /bin/sh -c \"$1\" \"$self\"\n" port)))
                (invoke "chmod" ["700" (path-expand "bin/runtime" root)]))
              [old new])
             (check
              (run-child
               `(using ((runner (new-server-runner ,home ',passphrase
                                  launch: (ServerLaunch executable: ,(path-expand "bin/runtime" old)
                                           gerbil-home: ,old
                                           arguments: '("-c" "printf '%s\\n' \"$0\" \"$GERBIL_HOME\" \"$PATH\" \"$GAMBOPT\"")
                                           environment: ',[(string-append "GERBIL_HOME=" old)
                                                           (string-append "PATH=" old "/bin:/bin")
                                                           (string-append "GAMBOPT=m100,~~lib=" old "/lib")]))
                                 : ServerRunner)
                         (server (runner.server) : Server))
                  ,(child-control `(control.restart! (RestartParams gerbil-home: ,new)))
                  (runner.run)))
              => (string-append new "/bin/runtime\n" old "\n" old "/bin:/bin\n"
                   "m100,~~lib=" old "/lib\n"))))))
      (test-case "exec failure after acknowledgement propagates and restores native cwd"
        (with-home
         (lambda (home)
           (let (executable (path-expand "shell" home))
             (copy-file "/bin/sh" executable)
             (invoke "chmod" ["700" executable])
             (check
              (run-child
               `(begin
                  (chdir "/")
                  (using ((runner (new-server-runner ,home ',passphrase
                                    launch: (ServerLaunch executable: ,executable directory: ,home))
                                   : ServerRunner)
                          (server (runner.server) : Server))
                    ,(child-control '(control.restart!))
                    (delete-file ,executable)
                    (try (runner.run)
                      (catch (e)
                        (unless (os-error? e) (raise e))
                        (unless (eq? (server.state) 'closed) (error "Server is still open"))
                        (execve "/bin/pwd" '("pwd") '()))))))
              => "/\n"))))))))
 (else (export)))
