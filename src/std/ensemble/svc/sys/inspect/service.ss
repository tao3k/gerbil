;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Read-only inspection actor with bounded, owned query workers
(import :std/actor
        :std/error
        :std/log
        :std/sync/completion
        :std/ensemble/svc/util
        :std/ensemble/host/supervisor/interface
        :std/ensemble/server/config
        :std/ensemble/server/interface
        ./interface
        ./proto
        ./snapshot)
(export new-inspect-params)

(deflogger log name: "/ensemble/svc/sys/inspect")

(defclass inspect-service
  ((server  : Server)
   (config  : InspectConfig)
   (workers : :list := []))
  final: #t)

;; Translate the operation error before replying, so a failed send cannot cause
;; a second reply. Status payloads belong to the inspected services.
(defrule (inspect-request request operation body ...)
  (with-service-reply request
    (e (log.debug "inspection request failed" operation: operation exception: (exception->string e)))
    (log.verbose "inspection request" operation: operation)
    body ...))

(def (inspect-query-thread (server  : Server)
                           (config  : InspectConfig)
                           (own     : InspectStatus)
                           (request : Envelope))
  => :void
  (match request.message
    ((!Info)
     (inspect-request request 'info (inspect-info server)))
    ((!Platform)
     (inspect-request request 'platform (system-type-string)))
    ((!System)
     (inspect-request request 'system (gerbil-system-version-string)))
    ((!ConfigureCommand)
     (inspect-request request 'configure-command (configure-command-string)))
    ((!Actors)
     (inspect-request request 'actors (inspect-actors server)))
    ((!Services)
     (inspect-request request 'services (inspect-services server config own)))
    ((!ServiceStatus name: name)
     (inspect-request request 'status (inspect-service-status server config own name)))
    ((!Supervision path: path)
     (inspect-request request 'supervision (inspect-supervision server path)))
    ((!Connections)
     (inspect-request request 'connections (inspect-connections server)))
    ((!Streams)
     (inspect-request request 'streams (inspect-streams server)))))

;; Only the controller touches the worker list. Capture its own status here to
;; avoid a recursive RPC while services() gathers the inventory.
(def (inspect-start-query! (self    : inspect-service)
                           (request : Envelope))
  => :void
  (prune-workers! self.workers log.debug "error joining inspection query")
  (let (active (length self.workers))
    (if (fx< active self.config.max-requests)
      (set! self.workers
        (cons (spawn/name 'inspect-query inspect-query-thread
                self.server self.config
                (InspectStatus active: (fx1+ active) max-requests: self.config.max-requests)
                request)
              self.workers))
      (begin
        (log.debug "inspection capacity exhausted" maximum: self.config.max-requests)
        (send-reply! (!Error "inspection capacity exhausted") request)))))

(def (inspect-status (self : inspect-service))
  => InspectStatus
  (prune-workers! self.workers log.debug "error joining inspection query")
  (InspectStatus active: (length self.workers) max-requests: self.config.max-requests))

(def (inspect-loop (self : inspect-service))
  => :void
  (let/cc done
    (while #t
      (<- protocol: proto:/sys/inspect
          ((? !Query?)
           (inspect-start-query! self @envelope))
          protocol: proto:/actor/control
          ,(@status
           (inspect-request @envelope 'status (inspect-status self)))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

;; Stop admission and drain queries before releasing the borrowed Server. Each
;; inventory worker also joins its transient status workgroup before returning.
(def (inspect-close (self : inspect-service))
  => :void
  (log.info "inspect service stopping" queries: (length self.workers))
  (join-workers! self.workers log.debug "error joining inspection query")
  (set! self.workers [])
  (log.info "inspect service stopped"))

(def (inspect-thread (ready     : Completion)
                     (config    : InspectConfig)
                     (directory : :string))
  => :void
  (with-service-error ready log.error "inspect service failed"
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (using (self (inspect-service server: (current-server) config: config) : inspect-service)
        (unwind-protect!
          (begin
            (log.info "inspect service started" max-requests: config.max-requests
                      status-workers: config.status-workers status-timeout: config.status-timeout)
            (completion-post! ready (void))
            (inspect-loop self))
          (inspect-close self))))))

(def (new-inspect-params (config :? InspectConfig := #f)
                         directory: (directory : :string := (service-directory actor:/sys/inspect)))
  => ActorParams
  (let (directory (path-expand directory))
    (ActorParams name: actor:/sys/inspect
                 run: (lambda (ready)
                        (inspect-thread ready (or config (InspectConfig))
                                        directory)))))
