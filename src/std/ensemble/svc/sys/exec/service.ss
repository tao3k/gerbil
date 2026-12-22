;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Supervised Exec controller. Execution grants and native jobs belong to this incarnation.
(import :std/actor
        :std/error
        :std/interface
        :std/log
        :std/time/time
        :std/sync/completion
        :std/ensemble/svc/util
        :std/ensemble/host/interface
        (only-in :std/ensemble/host/util with-first-error)
        :std/ensemble/host/supervisor/interface
        :std/ensemble/server/config
        (only-in :std/ensemble/ucan/interface DELEGATE)
        ./interface
        ./proto
        ./podman
        ./owner
        ./group)
(export new-exec-params)

(deflogger log name: "/ensemble/svc/sys/exec")

(def (exec-thread (ready : Completion) (config : ExecConfig) (directory : :string))
  (def entries [])
  (def groups [])
  (def base (or (current-server-directory) directory))
  (def (all-entries)
    (foldl (lambda (group rest) (append (group-entries group) rest)) entries groups))
  (def (find-group name)
    (find (lambda ((group :- execution-group)) (equal? group.spec.name name)) groups))
  (def (lookup-group name)
    (or (find-group name)
        (raise-context-error Exec.group "unknown execution group" name)))
  (def (finished? entry)
    (using (info (owner-info entry) : ExecutionInfo) info.finished))
  (def (prune!)
    (set! entries
      (filter (lambda ((entry : owned-execution))
                (if (thread-dead? entry.thread)
                  (begin (stop-owner! entry) #f)
                  #t))
              entries)))
  ;; Reserve for every configured replica, including a slot between incarnations.
  (def (reserve! count)
    (prune!)
    (let (available
          (- config.capacity count
             (foldl (lambda ((group :- execution-group) total) (+ total (vector-length group.slots)))
                    0 groups)))
      (when (negative? available)
        (raise-context-error Exec.execute "execution capacity exhausted"))
      (let evict ()
        (when (> (length entries) available)
          (let (old (find (lambda (entry) (and (finished? entry) (retire-owner! entry)))
                           (reverse entries)))
            (unless old (raise-context-error Exec.execute "execution capacity exhausted"))
            (using (old : owned-execution)
              (join-worker! old.thread log.debug "error retiring execution"))
            (set! entries (filter (lambda (item) (not (eq? item old))) entries))
            (evict))))))
  (with-service-error ready log.error "Exec service failed"
    (check-podman! config)
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (using ((host (current-host) : Host)
              (parent (host.supervisor) : Supervisor)
              (control (host.network-control) : NetworkControl)
              (context (host.capability-context) : CapabilityContext))
        (def (remove-group! (group : execution-group))
          (parent.remove! group.id)
          (group-release! group)
          (set! groups (filter (lambda (item) (not (eq? item group))) groups))
          (void))
        (def (start-group! (spec : ExecutionSpec))
          => :string
          (when (find-group spec.name)
            (raise-context-error Exec.execute-group "duplicate group name" spec.name))
          (let ((deps (map (lambda (name)
                             (using (dep (lookup-group name) : execution-group) dep.id))
                           spec.dependencies))
                (count (execution-replica-count spec)))
            (reserve! count)
            (using (group (new-execution-group spec count) : execution-group)
              ;; Own the group through rollback, including a partially started replica set.
              (set! groups (cons group groups))
              (try
               (group-start! group parent config directory (execution-directory spec.name base) deps)
               (log.info "execution group started" group: spec.name replicas: count)
               group.id
               (catch (e)
                 (remove-group! group)
                 (raise e))))))
        (def (ticket (entry : owned-execution) (request : Envelope))
          (ExecutionTicket peer: entry.peer
                           token: (context.grant! DELEGATE (request-source-host request (control.host)) (control.host)
                                                  entry.protocol (+ (current-time-seconds) config.grant-ttl))))
        (unwind-protect
          (let/cc done
            (for-each start-group! (execution-start-order config))
            (log.info "Exec service started" capacity: config.capacity groups: (length groups))
            (completion-post! ready (void))
            (while #t
              (<- protocol: proto:/sys/exec
                  ((!Execute params: params)
                   (exec-reply @envelope
                     (reserve! 1)
                     (using (entry (start-owner! config params) : owned-execution)
                       (try
                        (begin0 (ticket entry @envelope)
                          (set! entries (cons entry entries)))
                        (catch (e) (stop-owner! entry) (raise e))))))
                  ((!ExecuteGroup spec: spec)
                   (exec-reply @envelope (start-group! spec)))
                  ((!Groups)
                   (exec-reply @envelope
                     (map (lambda (group) (group-status group parent)) (reverse groups))))
                  ((!Group name: name)
                   (exec-reply @envelope
                     (using (group (lookup-group name) : execution-group) group.id)))
                  ((? !GroupRequest? request)
                   (exec-reply @envelope
                     (using ((request :- !GroupRequest)
                             (group (or (find (lambda ((item :- execution-group))
                                                (equal? item.id request.id)) groups)
                                        (raise-context-error Exec.group "execution group expired"))
                                    : execution-group))
                       (match request
                         ((!GroupStatus) (group-status group parent))
                         ((!GroupMember index: index) (ticket (group-entry group index) @envelope))
                         ((!GroupStop)
                          (parent.stop! group.id)
                          ;; The dependency closure may include finished slots
                          ;; whose process owners are still serving replay.
                          (for-each (lambda ((item :- execution-group))
                                      (unless (parent.supervisor item.id)
                                        (group-release! item)))
                                    groups)
                          (void))
                         ((!GroupRestart) (parent.restart! group.id) (void))
                         ((!GroupRemove) (remove-group! group))))))
                  ((!Executions)
                   (exec-reply @envelope (prune!) (map owner-info (all-entries))))
                  ((!Execution id: id)
                   (exec-reply @envelope
                     (prune!)
                     (let (entry (find (lambda ((entry : owned-execution)) (string=? id entry.peer.actor))
                                       (all-entries)))
                       (unless entry (raise-context-error Exec.execution "unknown execution" id))
                       (ticket entry @envelope))))
                  protocol: proto:/actor/control
                  ,(@status
                    (prune!)
                    (let* ((entries (all-entries))
                           (retained (length (filter finished? entries))))
                      (--> (!OK (ExecStatus running: (fx- (length entries) retained) retained: retained
                                            podman: (and config.podman #t))))))
                  ,(@ping)
                  ,(@shutdown (done (void)))
                  ,@(@unexpected log.warn))))
          (with-first-error (attempt failed? failure)
            ;; Later groups can depend only on earlier ones. Finish cleanup
            ;; even when the Host is already shutting down its supervisor.
            (for-each (lambda ((group :- execution-group))
                        (attempt (cut parent.remove! group.id))
                        (attempt (cut group-release! group)))
                      groups)
            (for-each (lambda (entry) (attempt (cut stop-owner! entry))) entries)
            (when failed? (raise failure))
            (log.info "Exec service stopped")))))))

(def (new-exec-params (config :? ExecConfig := #f)
                      directory: (directory : :string := (service-directory actor:/sys/exec)))
  => ActorParams
  (let ((config (or config (ExecConfig)))
        (directory (path-expand directory)))
    (ActorParams name: actor:/sys/exec
                 startup-timeout: (cond-expand (darwin 60) (else 10))
                 run: (lambda (ready)
                        (exec-thread ready config directory)))))
