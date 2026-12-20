;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Validate, acknowledge, then hand process control to the owning runner
(import :std/actor
        :std/error
        :std/log
        :std/sync/completion
        :std/ensemble/host/supervisor/interface
        :std/ensemble/server/config
        :std/ensemble/server/interface
        :std/ensemble/svc/util
        ./interface
        ./proto)
(export new-control-params)

(deflogger log name: "/ensemble/svc/sys/control")

(defrule (control-reply request operation body ...)
  (with-service-reply request
    (e (log.debug "control request failed" operation: operation exception: (exception->string e)))
    (log.verbose "control request" operation: operation)
    body ...))

(def (control-status (pending : Completion))
  => ControlStatus
  (ControlStatus pending: (and (completion-ready? pending)
                               (completion-wait! pending))))

;; The owner may complete pending exceptionally on terminal failure. Neither
;; outcome resets it, so accepted actions survive supervised actor restarts.
;; Sending the reply can fail; in that case the owner must not be woken.
(def (control-submit! (pending         : Completion)
                      (prepare-restart : :procedure)
                      (request         : Envelope)
                      (action          :~ (one-of shutdown restart))
                      (params          :? RestartParams := #f))
  => :void
  (let (next #f)
    (control-reply request action
      (when (completion-ready? pending)
        (raise-context-error Control "process termination has already been requested"))
      (set! next
        (ControlAction action: action
                       restart: (and (eq? action 'restart)
                                     (:? (prepare-restart params) RestartParams))))
      (void))
    (when next
      (log.info "server process action accepted" action: action source: request.source)
      ;; A terminal owner failure may have won while the reply was being sent.
      (completion-try-post! pending next))
    (void)))

(def (control-loop (pending         : Completion)
                   (prepare-restart : :procedure))
  => :void
  (let/cc done
    (while #t
      (<- protocol: proto:/sys/control
          ((!ShutdownProcess)
           (control-submit! pending prepare-restart @envelope 'shutdown))
          ((!RestartProcess params: params)
           (control-submit! pending prepare-restart @envelope 'restart params))
          ((!StartService name: name module: spec persist: persist?)
           (control-reply @envelope 'start-service
             (when (completion-ready? pending)
               (raise-context-error Control.start-service! "server is shutting down"))
             (using (server (current-server) : Server)
               (server.start-service! name spec persist?))))
          ((!StopService name: name)
           (control-reply @envelope 'stop-service
             (unless (string-prefix? "/app/" name)
               (raise-bad-argument Control.stop-service! "application service name" name))
             (using (server (current-server) : Server)
               (server.stop! name))))
          protocol: proto:/actor/control
          ,(@status
           (control-reply @envelope 'status (control-status pending)))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

(def (control-thread (ready           : Completion)
                     (pending         : Completion)
                     (prepare-restart : :procedure)
                     (directory       : :string))
  => :void
  (with-service-error ready log.error "control service failed"
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (unwind-protect!
        (begin
          (log.info "control service started")
          (completion-post! ready (void))
          (control-loop pending prepare-restart))
        (log.info "control service stopped")))))

;; prepare-restart is the runner's validation policy, not its execution hook.
;; It returns normalized parameters (or #f for the saved launch) or raises.
;; Neither validation nor this actor may close the Server or replace the process.
(def (new-control-params (pending : Completion)
                         prepare-restart: (prepare-restart : :procedure)
                         directory: (directory : :string := (service-directory actor:/sys/control)))
  => ActorParams
  (let (directory (path-expand directory))
    (ActorParams name: actor:/sys/control
                 run: (lambda (ready)
                        (control-thread ready pending prepare-restart directory)))))
