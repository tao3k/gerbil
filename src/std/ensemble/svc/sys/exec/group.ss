;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Stable replica slots supervised within an execution group.
(import :std/actor
        :std/error
        (only-in :std/list/list duplicates)
        :std/log
        :std/ensemble/svc/util
        :std/ensemble/host/supervisor/interface
        (only-in :std/ensemble/server/config current-server-directory)
        (only-in :std/ensemble/server/interface current-server)
        :std/sync/completion
        ./interface
        (only-in ./podman podman-volume)
        (only-in ./attachment proto:exec/local)
        ./owner)
(export (struct-out execution-group)
        new-execution-group
        execution-replica-count
        execution-start-order
        group-start!
        group-release!
        group-status
        group-entries
        group-entry)

(deflogger log name: "/ensemble/svc/sys/exec")

(defclass replica
  ((index :  :fixnum)
   (name  :  :string)
   (mutex :  :mutex := (make-mutex 'exec-replica))
   (owner :? owned-execution := #f))
  final: #t)

(defclass execution-group
  ((id    : :string)
   (spec  : ExecutionSpec)
   (slots : :vector))
  final: #t)

;; Resolve the CPU count at the execution site, including for relocated homes.
(def (execution-replica-count (spec : ExecutionSpec))
  => :fixnum
  (if (eq? spec.replicas 'cpus) (:- (##cpu-count) :fixnum) (: spec.replicas :fixnum)))

;; Visit prerequisites in their declared order. Validate the entire graph and
;; replica budget before any process, supervisor entry or working directory exists.
(def (execution-start-order (config : ExecConfig))
  => List
  (let ((specs (or config.executions []))
        (by-name (make-hash-table-string))
        (state (make-hash-table-string))
        (ordered []))
    (def (visit! (spec : ExecutionSpec))
      (case (hash-get state spec.name)
        ((done) (void))
        ((visiting)
         (raise-context-error Exec.execute-group "cyclic startup dependency" spec.name))
        (else
         (hash-put! state spec.name 'visiting)
         (for-each
          (lambda (name)
            (visit! (or (hash-get by-name name)
                        (raise-context-error Exec.execute-group "unknown startup dependency" spec.name name))))
          spec.dependencies)
         (hash-put! state spec.name 'done)
         (set! ordered (cons spec ordered)))))
    (let (total
          (foldl
           (lambda ((spec :- ExecutionSpec) count)
             (when (hash-key? by-name spec.name)
               (raise-context-error Exec.execute-group "duplicate group name" spec.name))
             (when (pair? (duplicates spec.dependencies))
               (raise-context-error Exec.execute-group "duplicate startup dependency" spec.name))
             (hash-put! by-name spec.name spec)
             (+ count (execution-replica-count spec)))
           0 specs))
      (when (> total config.capacity)
        (raise-context-error Exec.execute-group "startup groups exceed execution capacity" total config.capacity)))
    (for-each visit! specs)
    (reverse! ordered)))

(def (new-execution-group (spec  : ExecutionSpec)
                          (count : :fixnum))
  => execution-group
  (let (id (actor-next-interaction-protocol!))
    (execution-group id: id spec: spec
      slots: (vector-unfold
              (lambda (i)
                (replica index: i name: (string-append id "/" (number->string i))))
              count))))

(def (current-owner (slot : replica))
  => (Maybe owned-execution)
  (do-with-lock slot.mutex
    (and slot.owner (not (thread-dead? slot.owner.thread)) slot.owner)))

;; Join the previous owner before reusing this slot or its working directory.
(def (release-replica! (slot : replica))
  (alet (owner (do-with-lock slot.mutex (begin0 slot.owner (set! slot.owner #f))))
    (stop-owner! owner)))

(def (group-release! (group : execution-group))
  (vector-for-each release-replica! group.slots))

(def (group-entry (group : execution-group)
                  (index : :fixnum))
  => owned-execution
  (unless (fx< -1 index (vector-length group.slots))
    (raise-bad-argument ExecutionGroup.execution "replica index in group" index))
  (or (current-owner (vector-ref group.slots index))
      (raise-context-error ExecutionGroup.execution "replica has no execution" index)))

(def (group-entries (group : execution-group))
  => List
  (filter-map current-owner (vector->list group.slots)))

(def (replica-params (spec              : ExecutionSpec)
                     (config            : ExecConfig)
                     (home              : :string)
                     (replica-directory : :string))
  => (Values ExecParams List)
  (using (params (struct-copy spec.params) : ExecParams)
    (let ((private (and spec.private replica-directory))
          (shared (and spec.shared (path-expand spec.shared home)))
          (file (path-expand "config" home))
          (container (execution-container params.program))
          (mounts []))
      (def (mount path dest mode)
        (set! mounts (cons (podman-volume path dest mode) mounts))
        dest)
      (for-each create-directory* (filter values [private shared]))
      (when container
        (when private (set! private (mount private "/execution/private" "rw")))
        (when shared (set! shared (mount shared "/execution/shared" "rw")))
        (when (file-exists? file) (mount file "/execution/config" "ro"))
        (set! file "/execution/config"))
      (set! params.directory
        (if params.directory
          (if container params.directory (path-expand params.directory home))
          (or private shared
              (raise-bad-argument Exec.execute-group "working, private or shared directory" spec.name))))
      (let* ((env (or params.environment config.environment))
             (env (env-default env "GERBIL_EXEC_PRIVATE=" private))
             (env (env-default env "GERBIL_EXEC_SHARED=" shared)))
        (set! params.environment (env-default env "GERBIL_EXEC_CONFIG=" file)))
      (values params (:- mounts List)))))

;; The supervisor observes this leaf. The process owner retains the last
;; execution's streams for replay until replacement, group stop, or removal.
(def (replica-thread (slot    : replica)
                     (scope   : Supervisor)
                     (config  : ExecConfig)
                     (params  : ExecParams)
                     (private : :string)
                     (mounts  : List)
                     (ready   : Completion))
  (release-replica! slot)
  (using (entry (start-owner! config params (actor-local-peer) private mounts) : owned-execution)
    (do-with-lock slot.mutex (set! slot.owner entry))
    (completion-post! ready (void))
    (let/cc done
      (while #t
        (<- protocol: proto:exec/local
            ((!MemberEnded result stopped?)
             (when (and (equal? @source (LocalActor entry.thread)) (not stopped?))
               ;; Even a short-lived command reached exec. Allow the supervisor
               ;; to publish that readiness before interpreting its exit.
               (let wait ()
                 (using (child (scope.lookup slot.name) : ChildStatus)
                   (when (eq? child.state 'starting)
                     (thread-yield!)
                     (wait))))
               (unless (ExecutionExit? result) (raise result))
               (using (exit result :- ExecutionExit)
                 (unless (eqv? exit.code 0)
                   (raise-context-error Exec.execute-group "replica exited" slot.index exit))
                 (done (void)))))
            protocol: proto:/actor/control
            ,(@ping)
            ,(@shutdown (release-replica! slot) (done (void)))
            ,@(@unexpected log.warn))))))

(def (group-start! (group        : execution-group)
                   (parent       : Supervisor)
                   (config       : ExecConfig)
                   (directory    : :string)
                   (home         : :string)
                   (dependencies : List))
  (def server-home (current-server-directory))
  (def server (current-server))
  (parent.start-supervisor!
   (SupervisorParams name: group.id config: group.spec.supervisor restart: 'temporary
                     startup-timeout: default-service-startup-timeout
                     shutdown-timeout: group.spec.supervisor.shutdown-timeout
                     dependencies: dependencies
                     initialize:
                     (lambda ((scope : Supervisor))
                       (vector-for-each
                        (lambda ((slot :- replica))
                          (let (private (path-expand (number->string slot.index) (path-expand "replicas" home)))
                            (let-values (((params mounts) (replica-params group.spec config home private)))
                              (scope.start!
                               (ActorParams name: slot.name restart: group.spec.restart
                                            startup-timeout: default-service-startup-timeout
                                            shutdown-timeout: group.spec.supervisor.shutdown-timeout
                                            run: (lambda (ready)
                                                   (parameterize ((current-directory directory)
                                                                  (current-server server)
                                                                  (current-server-directory server-home))
                                                     (replica-thread slot scope config params private mounts ready))))))))
                        group.slots)))))

(def (group-status (group  : execution-group)
                   (parent : Supervisor))
  => ExecutionGroupStatus
  (using ((root (parent.lookup group.id) : ChildStatus)
          (scope (parent.supervisor group.id) :? Supervisor))
    (let (running 0)
      (def members
        (map
         (lambda ((slot :- replica))
           (using ((child (and scope (scope.lookup slot.name)) :? ChildStatus)
                   (entry (current-owner slot) :? owned-execution)
                   (info (and entry (owner-info entry)) :? ExecutionInfo))
             (let (live? (and info (not info.finished) (not (thread-dead? entry.thread))))
               (when live? (set! running (fx1+ running)))
               (ExecutionMember index: slot.index
                 state: (cond
                         ((not child) root.state)
                         ((and (eq? child.state 'running) info info.finished) 'stopped)
                         (else child.state))
                 restarts: (if child child.restarts 0) execution: info
                 failure: (and child child.failure (exception->string child.failure))))))
         (vector->list group.slots)))
      (ExecutionGroupStatus name: group.spec.name state: root.state desired: (vector-length group.slots)
                            running: running members: members))))
