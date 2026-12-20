;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Capability administration actor with bounded, owned request workers
(import :std/actor
        :std/error
        :std/log
        :std/sync/completion
        :std/ensemble/svc/util
        :std/ensemble/host/supervisor/interface
        :std/ensemble/server/config
        :std/ensemble/server/interface
        ./interface
        ./proto)
(export new-cap-params
        cap-thread)

(deflogger log name: "/ensemble/svc/sys/cap")

(defclass cap-service
  ((cap     : Cap)
   (config  : CapConfig)
   (workers : :list := []))
  final: #t)

;; Evaluate once, then reply outside the catch so a send failure cannot trigger
;; a second reply. Report operation failures through the service logger.
(defrule (cap-request request operation mutation? body ...)
  (with-service-reply request
    (e (log.debug "capability request failed" operation: operation exception: (exception->string e)))
    (log.verbose "capability request" operation: operation)
    (let (result (begin body ...))
      (when mutation?
        (log.info "capability policy updated" operation: operation))
      result)))

(def (cap-request-thread (cap     : Cap)
                         (request : Envelope))
  => :void
  (match request.message
    ((!Principals)
     (cap-request request 'principals #f (cap.principals)))
    ((!Roots implicit: implicit?)
     (cap-request request 'roots #f (cap.roots implicit?)))
    ((!AddRoot did: did)
     (cap-request request 'add-root! #t (cap.add-root! did)))
    ((!RemoveRoot did: did)
     (cap-request request 'remove-root! #t (cap.remove-root! did)))
    ((!InputAnchors)
     (cap-request request 'input-anchors #f (cap.input-anchors)))
    ((!OutputAnchors)
     (cap-request request 'output-anchors #f (cap.output-anchors)))
    ((!AddInputAnchor token: token)
     (cap-request request 'add-input-anchor! #t (cap.add-input-anchor! token)))
    ((!RemoveInputAnchor token: token)
     (cap-request request 'remove-input-anchor! #t (cap.remove-input-anchor! token)))
    ((!AddOutputAnchor token: token)
     (cap-request request 'add-output-anchor! #t (cap.add-output-anchor! token)))
    ((!RemoveOutputAnchor token: token)
     (cap-request request 'remove-output-anchor! #t (cap.remove-output-anchor! token)))
    ((!ListTokens)
     (cap-request request 'list-tokens #f (cap.list-tokens)))
    ((!Grant type: type audience: audience subject: subject protocol: protocol expire: expire group: group)
     (cap-request request 'grant! #t (cap.grant! type audience subject protocol expire group)))
    ((!Delegate parent: parent type: type audience: audience subject: subject protocol: protocol expire: expire group: group)
     (cap-request request 'delegate! #t (cap.delegate! parent type audience subject protocol expire group)))
    ((!Verify token: token)
     (cap-request request 'verify #f (cap.verify token)))))

;; Only the controller owns the worker list. Context/database locks serialize
;; storage access; clients await a mutation reply before issuing dependent work.
(def (cap-start-request! (self    : cap-service)
                         (request : Envelope))
  => :void
  (prune-workers! self.workers log.debug "error joining capability request")
  (if (fx< (length self.workers) self.config.max-requests)
    (set! self.workers
      (cons (spawn/name 'cap-request cap-request-thread self.cap request)
            self.workers))
    (begin
      (log.debug "capability request capacity exhausted" maximum: self.config.max-requests)
      (send-reply! (!Error "capability request capacity exhausted") request))))

(def (cap-status (self : cap-service))
  => CapStatus
  (prune-workers! self.workers log.debug "error joining capability request")
  (CapStatus active: (length self.workers) max-requests: self.config.max-requests))

(def (cap-loop (self : cap-service))
  => :void
  (let/cc done
    (while #t
      (<- protocol: proto:/sys/cap
          ((? !Request?)
           (cap-start-request! self @envelope))
          protocol: proto:/actor/control
          ,(@status
           (cap-request @envelope 'status #f (cap-status self)))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

;; The Server closes the owning Host/context only after service shutdown. Drain
;; admitted work here without closing any of the borrowed administration state.
(def (cap-close (self : cap-service))
  => :void
  (log.info "cap service stopping" requests: (length self.workers))
  (join-workers! self.workers log.debug "error joining capability request")
  (set! self.workers [])
  (log.info "cap service stopped"))

(def (cap-thread (ready     : Completion)
                 (cap       : Cap)
                 (config    : CapConfig)
                 (directory : :string))
  => :void
  (with-service-error ready log.error "cap service failed"
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (using (self (cap-service cap: cap config: config) : cap-service)
        (unwind-protect!
          (begin
            (log.info "cap service started" max-requests: config.max-requests)
            (completion-post! ready (void))
            (cap-loop self))
          (cap-close self))))))

(def (new-cap-params (config :? CapConfig := #f)
                     directory: (directory : :string := (service-directory actor:/sys/cap)))
  => ActorParams
  (using (server (current-server) : Server)
    (let ((cap (server.capabilities))
          (config (or config (CapConfig)))
          (directory (path-expand directory)))
      (ActorParams name: actor:/sys/cap
                   run: (lambda (ready)
                          (cap-thread ready cap config directory))))))
