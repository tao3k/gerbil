;;; -*- Gerbil -*-
;;; Supervise an HTTP server and expose its request log through the local Logger.
(import :std/actor
        :std/error
        (only-in :std/io default-listen-sockopts)
        :std/log
        :std/net/http/server
        :std/net/http/server/log
        :std/os/pid
        :std/os/sockopt
        :std/sync/channel
        :std/sync/completion
        :std/sync/threads
        (only-in :std/ensemble/config read-config-object write-config-object!)
        (only-in :std/ensemble/host/interface Host Host-supervisor current-host)
        :std/ensemble/host/supervisor/interface
        (only-in :std/ensemble/server/config current-server-directory execution-directory)
        (only-in :std/ensemble/server/release load-active-release!)
        :std/ensemble/svc/sys/exec/interface
        (only-in :std/ensemble/svc/sys/exec/client new-exec-client)
        (only-in :std/ensemble/svc/sys/logger/interface actor:/sys/logger LogFileConfig)
        (only-in :std/ensemble/svc/sys/logger/files LogFiles new-logger-file-sink new-application-log-files)
        (only-in :std/ensemble/svc/sys/logger/service call-with-application-log-files)
        :std/ensemble/svc/util)
(export new-httpd-params new-httpd-worker-params run-http-worker)

(deflogger log name: "/ensemble/svc/app/httpd")

;; Each fresh worker loads the same target-native modules as the owning server.
;; The marker is replaced atomically only after the socket has been bound.
(def (run-http-worker (home : :string) (factory : :string) (address : :string) (incarnation : :string))
  (load-active-release! home)
  (let* ((dir (getenv "GERBIL_EXEC_PRIVATE"))
         (entry (string->symbol factory))
         (make-mux (and (##global-var? entry) (##global-var-ref entry)))
         (sink (new-log-rotate-sink
                (LogRotateOpt dir: dir file: "request.log" write: write-request-log
                              compress: values compress-suffix: ""))))
    (unless (procedure? make-mux)
      (raise-bad-argument run-http-worker "qualified mux factory in the active release" factory))
    (using (server (new-http-server
                    (ServerConfig mux: (make-mux) listen: [address] log: sink
                                  sockopts: (cons [SOL_SOCKET.SO_REUSEPORT . 1] default-listen-sockopts)))
                   : Server)
      (server.start!)
      (unwind-protect
        (begin
          (write-config-object! dir (path-expand "ready" dir) [incarnation (getpid)])
          (thread-sleep! +inf.0))
        (server.stop!)))))

(def (worker-directory (base : :string) (index : :fixnum))
  => :string
  (path-expand (number->string index) (path-expand "replicas" base)))

(def (await-http-workers! (group : ExecutionGroup) (base : :string) (incarnation : :string))
  => :void
  (let (deadline (+ (##current-time-point) 30))
    (let wait ()
      (using (status (group.status) : ExecutionGroupStatus)
        (unless (and (= status.running status.desired)
                     (andmap
                      (lambda ((member :- ExecutionMember))
                        (let (marker (path-expand "ready" (worker-directory base member.index)))
                          (and member.execution (file-exists? marker)
                               (equal? (read-config-object marker) [incarnation member.execution.pid]))))
                      status.members))
          (when (or (>= (##current-time-point) deadline) (eq? status.state 'failed)
                    (ormap (lambda ((member :- ExecutionMember)) (eq? member.state 'failed)) status.members))
            (raise-context-error await-http-workers! "workers did not bind their sockets" status))
          (thread-sleep! .1)
          (wait))))))

(def (call-with-worker-logs (name : :string) (base : :string) (replicas : :fixnum) (run : :procedure))
  (let register ((index 0))
    (if (fx= index replicas)
      (run)
      (call-with-application-log-files
       (string-append name "/worker/" (number->string index))
       (new-application-log-files (worker-directory base index) "request.log")
       (cut register (fx1+ index))))))

(def (http-workers-loop (group : ExecutionGroup) (ready : Completion))
  => :void
  (let/cc done
    (completion-post! ready (void))
    (while #t
      (<- protocol: proto:/actor/control
          ,(@status (--> (!OK (group.status))))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

;; Private directories, PIDs and restart accounting belong to Exec. The HTTP
;; actor registers each file view for the lifetime of the group it creates.
(def (new-httpd-worker-params (name : :string) (group-name : :string)
                              (factory : :string) (address : :string)
                              (replicas :~ exec-positive? :- :fixnum)
                              environment: (environment : :list := [])
                              dependencies: (dependencies : :list := []))
  => ActorParams
  (ActorParams name: name dependencies: [actor:/sys/logger actor:/sys/exec]
    startup-timeout: 60 shutdown-timeout: 30
    run:
    (lambda (ready)
      (with-service-error ready log.error "HTTP worker service failed"
        (using ((host (current-host) : Host)
                (supervisor (host.supervisor) : Supervisor)
                (child (supervisor.lookup actor:/sys/exec) : ChildStatus)
                (exec (new-exec-client child.actor timeout: 30) : Exec))
          (let* ((base (execution-directory group-name))
                 (incarnation (actor-next-interaction-protocol!))
                 (params (ExecParams
                          program: (path-expand "~~bin/gxrun")
                          arguments: ["--entry" "std/ensemble/svc/app/httpd#run-http-worker"
                                      "std/ensemble/svc/app/httpd" (current-server-directory)
                                      factory address incarnation]
                          directory: (current-directory)
                          environment: (env-default environment "GERBIL_LOADPATH=" (path-expand "~~lib")))))
            (using (group (exec.execute-group
                           (ExecutionSpec name: group-name params: params replicas: replicas
                                          dependencies: dependencies restart: 'permanent))
                          : ExecutionGroup)
              (unwind-protect!
                (begin
                  (await-http-workers! group base incarnation)
                  (call-with-worker-logs name base replicas (cut http-workers-loop group ready)))
                (group.remove)))))))))

(def proto:httpd/events "/app/httpd/events/local")
(defstruct !RequestLogError ((exception : :t)))

(def (request-log-thread owner events)
  (match (channel-get events)
    (['error _ e] (-> owner (!RequestLogError e) proto:httpd/events))
    (_ (void))))

(def (new-httpd-params (name   : :string)
                       (listen : :list)
                       (mux    : ServerMux)
                       sink: (name-of-sink : :string := "/net/httpd")
                       log: (options : LogFileConfig := (LogFileConfig file: "request.log")))
  => ActorParams
  (ActorParams name: name dependencies: [actor:/sys/logger]
    run: (lambda (ready)
           (with-service-error ready log.error "HTTP service failed"
             (let (events (make-channel))
               (using ((sink (new-logger-file-sink name-of-sink options events) : LogSink)
                       (server (new-http-server (ServerConfig mux: mux listen: listen log: sink))
                               : Server))
                 (server.start!)
                 (unwind-protect!
                   (begin
                     (match (channel-get events)
                       (['startup _] (void))
                       (['startup-error _ e] (raise e)))
                     (call-with-application-log-files name-of-sink (LogFiles sink)
                       (lambda ()
                         (let (worker (spawn/name 'httpd/request-log request-log-thread (actor-local-peer) events))
                           (unwind-protect!
                             (let/cc done
                               (completion-post! ready (void))
                               (while #t
                                 (<- protocol: proto:httpd/events
                                     ((!RequestLogError e) (raise e))
                                     protocol: proto:/actor/control
                                     ,(@status (--> (!OK listen)))
                                     ,(@ping)
                                     ,(@shutdown (done (void)))
                                     ,@(@unexpected log.warn))))
                             (channel-put events 'stop)
                             (thread-join!/error worker))))))
                   (server.stop!))))))))
