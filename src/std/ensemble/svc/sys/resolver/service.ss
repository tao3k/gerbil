;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver administration actor and bounded lookup subactors
(import :std/actor
        :std/error
        :std/interface
        :std/log
        :std/sync/completion
        :std/ensemble/svc/util
        :std/ensemble/host/interface
        :std/ensemble/host/supervisor/interface
        :std/ensemble/server/config
        ./interface
        ./proto)
(export new-resolver-params)

(deflogger log name: "/ensemble/svc/sys/resolver")

(defclass resolver-service
  ((resolver : Resolver)
   (config   : ResolverConfig)
   (workers  : :list := []))
  final: #t)

;; Evaluate once and translate operation failures before sending the reply.
;; A reply failure propagates; it must not trigger a second reply attempt.
(defrule (resolver-request request operation body ...)
  (with-service-reply request
    (e (log.debug "resolver request failed" operation: operation exception: (exception->string e)))
    (log.verbose "resolver request" operation: operation)
    body ...))

(def (resolver-lookup-thread (self    : resolver-service)
                             (request : Envelope))
  => :void
  (match request.message
    ((!LookupAddresses host: host)
     (resolver-request request 'lookup-addresses
       (self.resolver.lookup-addresses host)))
    ((!LookupHosts alias: alias limit: limit)
     (resolver-request request 'lookup-hosts
       (self.resolver.lookup-hosts alias limit: limit)))))

;; The controller retains each started worker before admitting another request.
;; No extra work queue, mutex, or completion protocol is needed.
(def (resolver-start-lookup! (self    : resolver-service)
                             (request : Envelope))
  => :void
  (prune-workers! self.workers log.debug "error joining resolver lookup")
  (if (fx< (length self.workers) self.config.max-lookups)
    (set! self.workers
      (cons (spawn/name 'resolver-lookup resolver-lookup-thread self request)
            self.workers))
    (begin
      (log.debug "resolver lookup capacity exhausted" maximum: self.config.max-lookups)
      (send-reply! (!Error "resolver lookup capacity exhausted") request))))

(def (resolver-status (self : resolver-service))
  => ResolverStatus
  (prune-workers! self.workers log.debug "error joining resolver lookup")
  (ResolverStatus active: (length self.workers)
                  max-lookups: self.config.max-lookups
                  upstreams: (self.resolver.upstreams)))

(def (resolver-loop (self : resolver-service))
  => :void
  (let/cc done
    (while #t
      (<- protocol: proto:/sys/resolver
          ((or (? !LookupAddresses?) (? !LookupHosts?))
           (resolver-start-lookup! self @envelope))
          ((!AddHost host: host addresses: addresses aliases: aliases)
           (resolver-request @envelope 'add-host!
             (self.resolver.add-host! host addresses aliases: aliases)
             (log.info "static host entry updated" host: host addresses: (length addresses)
                       aliases: (length aliases))
             (void)))
          ((!AddUpstream upstream: upstream)
           (resolver-request @envelope 'add-upstream!
             (let (changed? (self.resolver.add-upstream! upstream))
               (when changed? (log.info "resolver upstream added" upstream: upstream))
               changed?)))
          ((!RemoveUpstream upstream: upstream)
           (resolver-request @envelope 'remove-upstream!
             (let (changed? (self.resolver.remove-upstream! upstream))
               (when changed? (log.info "resolver upstream removed" upstream: upstream))
               changed?)))
          ((!Upstreams)
           (resolver-request @envelope 'upstreams (self.resolver.upstreams)))
          protocol: proto:/actor/control
          ,(@status
           (resolver-request @envelope 'status (resolver-status self)))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

;; Lookups use the Host resolver's own deadlines. Stop admission and drain them
;; before releasing borrowed references; the Host owns and closes the resolver.
(def (resolver-close (self : resolver-service))
  => :void
  (log.info "resolver service stopping" lookups: (length self.workers))
  (join-workers! self.workers log.debug "error joining resolver lookup")
  (set! self.workers [])
  (log.info "resolver service stopped"))

(def (resolver-thread (ready     : Completion)
                      (config    : ResolverConfig)
                      (directory : :string))
  => :void
  (with-service-error ready log.error "resolver service failed"
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (using (host (current-host) : Host)
        (using (self (resolver-service resolver: (host.resolver) config: config) : resolver-service)
          (unwind-protect!
            (begin
              (log.info "resolver service started" max-lookups: config.max-lookups)
              (completion-post! ready (void))
              (resolver-loop self))
            (resolver-close self)))))))

(def (new-resolver-params (config :? ResolverConfig := #f)
                          directory: (directory : :string := (service-directory actor:/sys/resolver)))
  => ActorParams
  (let (directory (path-expand directory))
    (ActorParams name: actor:/sys/resolver
                 run: (lambda (ready)
                        (resolver-thread ready (or config (ResolverConfig))
                                         directory)))))
