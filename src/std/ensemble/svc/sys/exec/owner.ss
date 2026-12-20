;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; A registered owner survives client detach and owns exactly one native process.
(import :std/actor
        :std/error
        :std/interface
        :std/io
        (only-in :std/list/list append-map delete-duplicates/hash)
        :std/log
        :std/os/process
        :std/time/time
        :std/sync/completion
        :std/ensemble/host/interface
        (only-in :std/ensemble/server/config server-share-path current-server-directory)
        (only-in :std/ensemble/server/interface current-server Server Server-register-subserver-peer! Server-announce)
        :std/ensemble/svc/util
        ./interface
        ./proto
        ./output
        ./podman
        ./attachment
        ./bootstrap)
(export (struct-out owned-execution !MemberEnded) start-owner! stop-owner! owner-info
        retire-owner! exec-reply)
(deflogger log name: "/ensemble/svc/sys/exec")

(defrule (exec-reply request body ...)
  (with-service-reply request
    (e (log.debug "execution request failed" exception: (exception->string e)))
    body ...))

(defclass owned-execution
  ((peer     :  Handle)
   (protocol :  :string)
   (thread   :  :thread)
   (mutex    :  :mutex := (make-mutex 'execution-info))
   (info     :? ExecutionInfo := #f))
  final: #t)
(defstruct !Exited ((result : :t)) final: #t)
(defstruct !Drained () final: #t)
(defstruct !SubserverReady ((info : SubserverInfo)) final: #t)
(defstruct !Retire () final: #t)
(defstruct !MemberEnded ((result : :t) (stopped? : :boolean)) final: #t)

(def (owner-info (entry : owned-execution))
  => ExecutionInfo
  (do-with-lock entry.mutex (: entry.info ExecutionInfo)))

(defcall-actor (retire-owner! (entry : owned-execution))
  (->> (LocalActor entry.thread) (!Retire) proto:exec/local))

(def (drain-output-thread (source : Reader) (out : replay))
  (using (sink (Writer out) : Writer)
    (unwind-protect! (io-copy! source sink) (sink.close))))

(def (job-directory)
  => :string
  (path-expand (actor-local-name) (path-expand "jobs")))

;; Resolve the deployment in the child's environment before handing the
;; ordinary native launch to gxexec. The supervisor retains the portable spec.
(def (module-params (config  : ExecConfig)
                    (params  : ExecParams)
                    (program : ExecModule)
                    (private : :string))
  => ExecParams
  (unless (equal? program.arch (system-type-string))
    (raise-contract-violation Exec.execute "module architecture mismatch"
                              expected: (system-type-string) actual: program.arch))
  (when (or (string-prefix? ":" program.name) (string-prefix? "-" program.name)
            (ormap (lambda (part) (or (member part '("" "." "..")) (string-prefix? "~" part)))
                   (string-split program.name #\/)))
    (raise-bad-argument Exec.execute "canonical runtime module name" program.name))
  (let ((runner (path-expand "~~bin/gxrun"))
        (lib (path-expand program.library (server-share-path)))
        (home (path-expand ".gerbil" private)))
    (unless (file-exists? runner)
      (raise-context-error Exec.execute "missing gxrun" runner))
    (unless (file-exists? (path-expand (string-append program.name ".o1") lib))
      (raise-context-error Exec.execute "missing deployed module" program.library program.name))
    (create-directory* home #o700)
    (using (copy (struct-copy params) : ExecParams)
      (set! copy.program runner)
      (set! copy.arguments ["--require-arch" program.arch
                            "--require-version" program.version
                            (if params.allow-version-mismatch ["--allow-version-mismatch"] []) ...
                            "--entry" program.entry program.name params.arguments ...])
      (set! copy.environment
        (env-default (env-default (or params.environment config.environment) "GERBIL_LOADPATH=" lib)
                     "GERBIL_PATH=" home))
      copy)))

(def (start-native-process! (config : ExecConfig) (params : ExecParams)
                            (endpoint :? rendezvous))
  => Process
  (let ((directory (if params.directory (path-expand params.directory)
                     (job-directory)))
        (helper (path-expand config.helper))
        (cgroup (and params.cgroup
                     (cond-expand
                       (linux (or config.cgroup-root
                                  (raise-context-error Exec.execute "no delegated cgroup root configured")))
                       (else (raise-context-error Exec.execute "cgroup execution unsupported on this platform"
                                                  (system-type-string)))))))
    (unless (file-exists? helper)
      (raise-context-error Exec.execute "missing gxexec for process group cleanup" helper))
    (unless params.directory (create-directory* directory))
    (let* ((env (or params.environment config.environment))
           (path (if endpoint (path-expand "~~bin/gxrun") params.program))
           (args (if endpoint ["std/ensemble/server/subserver" endpoint.path] params.arguments)))
      (start-process! path (cons path args)
        environment: (env-default env "TERM=" (and params.terminal params.term))
        directory: directory terminal: params.terminal rows: params.rows columns: params.columns
        grace: config.grace gxexec: #t helper: helper cgroup: cgroup delegate: (and cgroup endpoint #t)))))

(def (execution-loop (config : ExecConfig) (params : ExecParams)
                     (entry : owned-execution) (ready : Completion) (member :? LocalActor)
                     (private :? :string) (endpoint :? rendezvous) (mounts : :list))
  (def ports [])
  (using ((host (current-host) : Host)
          (control (host.network-control) : NetworkControl)
          (context (host.capability-context) : CapabilityContext)
          (input (input-source) : input-source)
          (output (replay bytes: (make-u8vector config.replay-size)) : replay)
          (errors (and (not params.terminal) (replay bytes: (make-u8vector config.replay-size)))
                  :? replay)
          (module (and (ExecModule? params.program) params.program) :? ExecModule)
          (subserver (and endpoint params.program) :? ExecSubserver)
          (container (execution-container params.program) :? ExecContainer)
          (proc
           (if container
             (using (server (current-server) :? Server)
               (let ((record-ports! (lambda (bindings) (set! ports bindings)))
                     (announce (if server (server.announce) [])))
                 (if subserver
                   (start-subserver-container! config params subserver endpoint mounts record-ports! announce)
                   (start-container! config params container mounts record-ports! announce))))
             (start-native-process! config
               (if module
                 (module-params config params module (or private (job-directory)))
                 params)
               endpoint))
           : Process))
    (def program (cond (subserver subserver.name) (container container.image)
                       (module module.name) (else params.program)))
    (def subserver-info #f)
    (def release-peer! void)
    (def started (current-time-seconds))
    (def proc-closed? #f)
    (def exit #f)
    (def finished #f)
    (def stopped? #f)
    (def io #f)
    (def waiters [])
    (def workers [])
    (def drains [])
    (def owner (actor-local-peer))
    (def announcements
      (and subserver container
           (delete-duplicates/hash
            (append-map (lambda ((port : ExecPort))
                          (if (subserver-port-mapping? subserver port) port.announce []))
                        ports)
            from-end?: #t)))
    (def (subserver-ready! (info : SubserverInfo))
      (using (server (current-server) : Server)
        (let (release (server.register-subserver-peer! info.did))
          (release-peer!)
          (set! release-peer! release)
          (set! subserver-info info))))
    (def (publish-info!)
      (do-with-lock entry.mutex
        (set! entry.info
          (ExecutionInfo id: entry.peer.actor pid: (proc.pid) program: program
                         started: started finished: finished exit: exit
                         terminal: params.terminal attached: (and io #t)
                         subserver: subserver-info container-id: (proc.container-id) ports: ports
                         scope: (if (or container params.cgroup) 'contained 'group)))))
    (def (stop!)
      (unless finished
        (proc.stop)
        (set! stopped? #t)))
    (def (release!)
      (when io
        (let (previous io)
          (set! io #f)
          (publish-info!)
          (close-attachment! previous))))
    (def (disconnect! preserve?)
      (release!)
      (when (and (not preserve?) (not finished) (eq? params.on-disconnect 'stop))
        (stop!)))
    (def (current-attachment? id)
      (and io (using (active io : attachment) (string=? active.id id))))
    (def (wake-waiters! reply)
      (for-each (lambda (request)
                  (log-errors log.debug (send-reply! reply request)))
                waiters)
      (set! waiters []))
    (def (close-process!)
      (unless proc-closed?
        (proc.close)
        (set! proc-closed? #t)))
    (unwind-protect
      (begin
        (log.info "execution started" id: entry.peer.actor pid: (proc.pid) program: program)
        (set! workers [(spawn-thread (cut input-thread input (proc.stdin)) 'exec-stdin)])
        (set! drains [(spawn-thread (cut drain-output-thread (proc.stdout) output) 'exec-stdout)])
        (when errors
          (set! drains (cons (spawn-thread (cut drain-output-thread (proc.stderr) errors) 'exec-stderr)
                             drains)))
        (set! workers
          (cons (spawn-thread
                 (lambda ()
                   (let (result (try (proc.wait) (catch (e) e)))
                     (when endpoint (endpoint.listener.close))
                     (-> owner (!Exited result) proto:exec/local))
                   (join-workers! drains log.error "error draining process output")
                   (-> owner (!Drained) proto:exec/local))
                 'exec-exit)
                workers))
        (when endpoint
          (subserver-ready! (await-subserver endpoint subserver (proc.cgroup-root) #t announcements))
          (set! workers
            (cons (spawn-thread
                   (lambda ()
                     (try
                      (while #t
                        (let (info (await-subserver endpoint subserver (proc.cgroup-root) #f announcements))
                          (-> owner (!SubserverReady info) proto:exec/local)))
                      (catch (e)
                        (unless (io-closed-error? e)
                          (log.warn "subserver rendezvous closed" exception: (exception->string e))))))
                   'exec-subserver-ready)
                  workers)))
        (publish-info!)
        (completion-post! ready entry)
        (let/cc done
          (while #t
            (<- protocol: entry.protocol
                ,(@status (--> (!OK (owner-info entry))))
                ((!Wait)
                 (cond
                  (exit (--> (!OK exit)))
                  (else
                   (set! waiters (filter (lambda (e) (not (envelope-expired? e))) waiters))
                   (if (fx>= (length waiters) 64)
                     (--> (!Error "too many concurrent execution waiters"))
                     (set! waiters (cons @envelope waiters))))))
                ((!Stop) (exec-reply @envelope (stop!) (void)))
                ((!Signal number: number group: group?)
                 (exec-reply @envelope
                   (when finished (raise-context-error Execution.signal "execution finished"))
                   (proc.signal number group: group?)))
                ((!Attach resume: resume)
                 (exec-reply @envelope
                   (when io (raise-context-error Execution.attach "execution already attached"))
                   (let-values (((active ticket)
                                 (open-attachment! control context
                                   (request-source-host @envelope (control.host))
                                   (+ (current-time-seconds) config.grant-ttl)
                                   input output errors resume)))
                     (set! io active)
                     (publish-info!)
                     ticket)))
                ((!Detach attachment: id preserve: preserve?)
                 (exec-reply @envelope
                   (when (current-attachment? id) (disconnect! preserve?))
                   (void)))
                ((!Resize attachment: id rows: rows columns: columns)
                 (exec-reply @envelope
                   (unless (current-attachment? id)
                     (raise-context-error ExecutionIO.resize "attachment expired"))
                   ;; A retained terminal still serves replay after its PTY closes.
                   (unless (and finished params.terminal)
                     (proc.resize rows columns))
                   (void)))
                protocol: proto:exec/local
                ((!SubserverReady info)
                 (unless finished
                   (subserver-ready! info)
                   (publish-info!)))
                ((!Disconnected id)
                 (when (current-attachment? id) (disconnect! #f)))
                ((!Exited result)
                 (unless (ProcessExit? result) (raise result))
                 (using (result :- ProcessExit)
                   (set! exit (ExecutionExit code: result.code signal: result.signal)))
                 (set! finished (current-time-seconds))
                 (release-peer!)
                 (set! release-peer! void)
                 (publish-info!)
                 (log.info "execution exited" pid: (proc.pid) id: entry.peer.actor)
                 (wake-waiters! (!OK exit)))
                ((!Drained)
                 (close-process!)
                 (when member (-> member (!MemberEnded exit stopped?) proto:exec/local)))
                ((!Retire)
                 (if (and finished (not io))
                   (begin (--> (!OK #t)) (done (void)))
                   (--> (!OK #f))))
                protocol: proto:/actor/control
                ,(@status (--> (!OK (owner-info entry))))
                ,(@ping)
                ,(@shutdown (done (void)))
                ,@(@unexpected log.warn)))))
      (log-errors log.warn (release!))
      (release-peer!)
      (close-input-source! input)
      (when endpoint (endpoint.listener.close))
      (close-process!)
      (join-workers! workers log.debug "error joining execution worker")
      (join-workers! drains log.debug "error joining execution output")
      (wake-waiters! (!Error "execution owner stopped")))))

(def (execution-thread (config : ExecConfig) (params : ExecParams)
                       (ready : Completion) (member :? LocalActor) (private :? :string) (mounts : :list))
  (try
    (let (entry (owned-execution peer: (register-actor!) protocol: (actor-next-interaction-protocol!)
                                 thread: (current-thread)))
      (if (ExecSubserver? params.program)
        (begin
          (unless (null? params.arguments)
            (raise-bad-argument Exec.execute "managed subservers take their arguments from configuration"))
          (call-with-rendezvous params.program
            (or private (current-server-directory)
                (raise-context-error Exec.execute "managed subserver requires a Server directory"))
            (cut execution-loop config params entry ready member private <> mounts)))
        (execution-loop config params entry ready member private #f mounts)))
    (catch (e)
      (if (completion-try-error! ready e)
        (log.debug "could not start execution" program: params.program exception: (exception->string e))
        (begin
          (when member (-> member (!MemberEnded e #f) proto:exec/local))
          (raise e))))))

(def (start-owner! (config : ExecConfig)
                   (params : ExecParams)
                   (member :? LocalActor := #f)
                   (private :? :string := #f)
                   (mounts : :list := []))
  => owned-execution
  (let* ((started (make-completion 'exec-start))
         (worker (spawn/name 'execution execution-thread config params started member private mounts)))
    (try (: (completion-wait! started) owned-execution)
         (catch (e)
           (join-worker! worker log.debug "execution startup failed")
           (raise e)))))

(def (stop-owner! (entry : owned-execution))
  (unless (thread-dead? entry.thread)
    (log-errors log.warn (shutdown-actor (LocalActor entry.thread))))
  (join-worker! entry.thread log.error "error stopping execution" id: entry.peer.actor))
