;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Top-level Server ownership and process replacement
(import :std/error
        :std/interface
        :std/io/interface
        :std/log
        :std/os/device
        :std/os/file
        :std/os/exec
        :std/serde/interface
        :std/serde/deserialize
        :std/sync/completion
        :std/ensemble/svc/sys/control
        :std/ensemble/svc/sys/logger/interface
        ./interface
        ./server)
(export (struct-out ServerLaunch)
        (interface-out ServerRunner)
        new-server-runner)

(defclass ServerLaunch
  ((executable  :  :string)
   (arguments   :~ (list-of? string?) :- :list := [])
   (environment :~ (list-of? string?) :- :list := [])
   (directory   :  :string := (current-directory))
   ;; Setting this enables replacement of the Gerbil installation. The saved
   ;; executable must be inside it; a standalone binary leaves this false.
   (gerbil-home :? :string := #f))
  final: #t)

(defobject-untaint ServerLaunch)

(interface (ServerRunner Closer)
  (server)
  => Server
  (launch)
  => ServerLaunch
  ;; Shutdown returns 0; terminal failure returns 1. Successful exec never returns.
  (run)
  => :fixnum
  ;; Notify a terminal application/embedding failure from any thread.
  (fail! (exception : :t))
  => :void)

(defclass server-runner
  ((directory   :  :string)
   (launch      :  ServerLaunch)
   (replacement :? ServerLaunch := #f)
   (server      :? Server := #f)
   (pending     :  Completion := (make-completion 'server-runner))
   (owner       :  :thread := (current-thread))
   (this        :? ServerRunner := #f))
  final: #t)

(def (check-launch-executable! (path : :string))
  => :void
  (unless (and (file-exists? path)
               (eq? (file-info-type (file-info path)) 'regular)
               (file-accessible? path X_OK))
    (raise-bad-argument ServerLaunch "executable regular file" path)))

(def (check-launch-directory! (path : :string))
  => :void
  (unless (and (file-exists? path)
               (eq? (file-info-type (file-info path)) 'directory)
               (file-accessible? path X_OK))
    (raise-bad-argument ServerLaunch "searchable directory" path)))

(def (normalize-server-launch (launch     :  ServerLaunch)
                              (executable :  :string)
                              (home       :? :string))
  => ServerLaunch
  (let* ((directory (path-expand launch.directory))
         (executable (path-expand executable directory))
         (home (and home (path-strip-trailing-directory-separator (path-expand home directory)))))
    (check-launch-directory! directory)
    (check-launch-executable! executable)
    (when home
      (check-launch-directory! (path-expand "lib" home))
      (check-launch-directory! (path-expand "bin" home))
      (unless (string-prefix? (string-append home "/") executable)
        (raise-bad-argument ServerLaunch "executable inside the selected Gerbil installation" executable)))
    (if (and (equal? directory launch.directory)
             (equal? executable launch.executable)
             (equal? home launch.gerbil-home))
      launch
      (using (copy (struct-copy launch) : ServerLaunch)
        (set! copy.directory directory)
        (set! copy.executable executable)
        (set! copy.gerbil-home home)
        copy))))

;; Preserve the executable's relative path across installations.
(def (relocate-launch-path (path : :string)
                           (old  : :string)
                           (new  : :string))
  => :string
  (cond
   ((string=? path old) new)
   ((string-prefix? (string-append old "/") path)
    (string-append new (substring path (string-length old) (string-length path))))
   (else path)))

;; Called by the control actor before acknowledgement. Saved launch settings
;; stay unchanged; only the prepared replacement is handed to run.
(def (runner-prepare-restart (self   : server-runner)
                             (params :? RestartParams))
  => RestartParams
  (let ((executable self.launch.executable) (home self.launch.gerbil-home))
    (when params
      (when params.gerbil-home
        (unless home
          (raise-bad-argument Control.restart! "Gerbil installation replacement is not enabled"))
        (let (new (path-strip-trailing-directory-separator
                   (path-expand params.gerbil-home self.directory)))
          (set! executable (relocate-launch-path executable home new))
          (set! home new)))
      (when params.executable
        (set! executable (path-expand params.executable self.directory))))
    (set! self.replacement (normalize-server-launch self.launch executable home))
    (RestartParams executable: self.replacement.executable
                   gerbil-home: self.replacement.gerbil-home)))

(def (runner-owner! (self : server-runner))
  => :void
  (unless (eq? self.owner (current-thread))
    (raise-contract-violation ServerRunner "run/close must execute in the creating thread")))

(def (runner-fail! (self      : server-runner)
                   (exception : :t))
  => :void
  ;; A contextual Error also preserves an arbitrary raised value, including #f,
  ;; across Completion's exception slot. Only the first terminal outcome wins.
  (when (completion-try-error! self.pending
          (Error "Server failed" where: 'ServerRunner irritants: [exception]))
    (using (console (console-log-sink) : LogSink)
      (deflogger-macros console "/ensemble/server/runner")
      (console.critical "server failed" exception: (exception->string exception)))))

(def (runner-close (self : server-runner))
  => :void
  (runner-owner! self)
  (when self.server (self.server.close)))

;; chdir is process-wide. Run only after Server.close has joined its services.
;; If exec fails, restore the actual OS directory before propagating the error.
(def (runner-exec (launch : ServerLaunch))
  => :void
  ;; The native cwd may belong to another user; O_NOATIME would require ownership.
  (using (cwd (open-file-device "." O_RDONLY 0 noatime: #f) : FileDevice)
    (unwind-protect!
      (begin
        (chdir launch.directory)
        (execve launch.executable (cons launch.executable launch.arguments) launch.environment))
      (unwind-protect!
        (fchdir cwd.fd)
        (device-close cwd)))))

(def (runner-run (self : server-runner))
  => :fixnum
  (runner-owner! self)
  (when (and (not (completion-ready? self.pending)) (eq? (self.server.state) 'closed))
    (raise-io-closed ServerRunner "Server has already been closed"))
  (let ((status 0)
        (action #f))
    (try
     (set! action (completion-wait! self.pending))
     (catch (e) (set! status 1)))
    ;; Failure leaves the owning object available to inspect and retry close.
    (runner-close self)
    (when (and action (using (action : ControlAction) (eq? action.action 'restart)))
      (runner-exec self.replacement))
    status))

(implement Closer server-runner
  (close __runner-close))

(implement ServerRunner server-runner
  (server
   (lambda (self)
     (: self.server Server)))
  (launch
   (lambda (self)
     self.launch))
  (run __runner-run)
  (fail! __runner-fail!))

(def (new-server-runner (directory  : :string)
                        (passphrase : :u8vector)
                        launch: (launch : ServerLaunch)
                        check-restart: (check-restart : :procedure := void)
                        configure: (configure : :procedure := void)
                        roots: (roots : :list := [])
                        input-anchors: (anchors : :list := [])
                        system: (system : :list := [])
                        application: (application : :list := []))
  => ServerRunner
  (using (self (server-runner directory: (path-expand directory)
                             launch: (normalize-server-launch launch launch.executable launch.gerbil-home))
               : server-runner)
    (set! self.this (ServerRunner self))
    (set! self.server
      (new-server self.directory passphrase
        configure: configure roots: roots input-anchors: anchors
        system: (cons
                 (cons actor:/sys/control
                   (lambda (_)
                     (new-control-params self.pending
                       prepare-restart: (lambda (params)
                                          (let (launch (runner-prepare-restart self params))
                                            (check-restart launch)
                                            launch)))))
                 system)
        application: application
        logger-on-error: (lambda (error) (runner-fail! self error))
        on-error: (lambda (service error)
                    (when (or (not service) (string-prefix? "/sys/" service))
                      (runner-fail! self error)))))
    (:- self.this ServerRunner)))
