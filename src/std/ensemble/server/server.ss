;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Server ownership and configured service lifecycle
(import :std/error
        :std/interface
        :std/io/interface
        :std/actor
        :std/os/device
        :std/os/file
        :std/os/flock
        (only-in :std/log deflogger log-errors)
        (only-in :std/list/list delete-duplicates/hash)
        (only-in ./release load-active-release!)
        (only-in ../address resolve-announcement-ports)
        :std/ensemble/keystore
        :std/ensemble/ucan/interface
        (only-in :std/ensemble/ucan/context open-capability-context)
        (only-in :std/ensemble/network/auth proto:/network/connect)
        (only-in :std/ensemble/host/proto proto:/ensemble/actor)
        (only-in :std/ensemble/host/api
                 Host Host-close Host-actor-host Host-supervisor Host-network-control NetworkControl NetworkControl-listening
                 HostConfig normalize-host-config new-host call-with-host)
        :std/ensemble/host/supervisor/interface
        (only-in :std/ensemble/host/supervisor/supervisor supervisor-on-failure!)
        (only-in :std/ensemble/host/util defdelegate)
        :std/ensemble/svc/sys/logger
        (only-in :std/ensemble/svc/sys/loader/interface actor:/sys/loader proto:/sys/loader)
        (only-in :std/ensemble/svc/sys/loader/proto !EnsureUploads)
        (only-in :std/ensemble/svc/sys/cap/interface Cap)
        ./interface
        ./capabilities
        ./config)
(export new-server
        call-with-server)

(deflogger log name: "/ensemble/server")
(def server-thread-key (gensym 'server-service))

(defclass local-server
  ((directory  :  :string)
   (config     :? ServerConfig := #f)
   (keys       :? Keystore := #f)
   (host       :? Host := #f)
   (cap        :? Cap := #f)
   (lock       :? FileDevice := #f)
   (supervisor :? Supervisor := #f)
   (services   :  :list := [])
   (configured :  :list := [])
   (system     :  :list := [])
   (modules    :- HashTable := (make-hash-table-string))
   (admit-mx   :  :mutex := (make-mutex 'service-admission))
   (peers      :  :list := [])
   (peers-mx   :  :mutex := (make-mutex 'subserver-peers))
   (state      :~ (one-of opening running closing closed) :- :symbol := 'opening)
   (close-mx   :  :mutex := (make-mutex 'server-close))
   (this       :? Server := #f))
  final: #t)

;; This facade only establishes service context on entry. The existing supervisor
;; still owns all scheduling, dependencies, readiness, and restart decisions.
(defclass service-supervisor
  ((server    : local-server)
   (directory : :string)
   (backend   : Supervisor))
  final: #t)

(def (call-with-server (server : Server)
                      (thunk  : :procedure))
  => :t
  (parameterize ((current-server server)
                 (current-server-directory (server.directory))
                 (current-directory (server.directory)))
    (call-with-host (server.host) thunk)))

(def (call-with-service (self      : local-server)
                       (directory : :string)
                       (thunk     : :procedure))
  => :t
  (call-with-server self.this
    (lambda ()
      (parameterize ((current-directory directory))
        (thunk)))))

(def (service-actor-params (self      : local-server)
                          (directory : :string)
                          (params    : ActorParams))
  => ActorParams
  (using (copy (struct-copy params) : ActorParams)
    (set! copy.run
      (lambda (ready)
        (thread-local-set! server-thread-key self)
        (call-with-service self directory (lambda () (params.run ready)))))
    copy))

(def (service-supervisor-params (self      : local-server)
                               (directory : :string)
                               (params    : SupervisorParams))
  => SupervisorParams
  (using (copy (struct-copy params) : SupervisorParams)
    (set! copy.initialize
      (lambda (backend)
        (thread-local-set! server-thread-key self)
        (call-with-service self directory
          (lambda ()
            (params.initialize
             (Supervisor (service-supervisor server: self directory: directory backend: backend)))))))
    copy))

(def (service-supervisor-start! (self   : service-supervisor)
                               (params : ActorParams))
  => LocalActor
  (self.backend.start! (service-actor-params self.server self.directory params)))

(def (service-supervisor-start-supervisor! (self   : service-supervisor)
                                          (params : SupervisorParams))
  => Supervisor
  (Supervisor
   (service-supervisor server: self.server directory: self.directory
                       backend: (self.backend.start-supervisor!
                                 (service-supervisor-params self.server self.directory params)))))

(def (service-supervisor-supervisor (self : service-supervisor)
                                   (name : :string))
  => (Maybe Supervisor)
  (let (backend (self.backend.supervisor name))
    (and backend
         (Supervisor (service-supervisor server: self.server directory: self.directory backend: backend)))))

(defdelegate (self : service-supervisor) self.backend service-supervisor
  (stop! ((name : :string)) :boolean)
  (restart! ((name : :string)) LocalActor)
  (remove! ((name : :string)) :boolean)
  (lookup ((name : :string)) (Maybe ChildStatus))
  (children () :list))

(implement Supervisor service-supervisor
  (start! __service-supervisor-start!)
  (start-supervisor! __service-supervisor-start-supervisor!)
  (supervisor __service-supervisor-supervisor)
  (stop! __service-supervisor-stop!)
  (restart! __service-supervisor-restart!)
  (remove! __service-supervisor-remove!)
  (lookup __service-supervisor-lookup)
  (children __service-supervisor-children))

;; Factories are local code, not serialized configuration. Both their invocation
;; and every supervised incarnation run in the service's directory and context.
(def (server-load-service! (self       : local-server)
                          (name       : :string)
                          (factory    : :procedure)
                          (dependencies : :list)
                          (default-config : :t := #f))
  => :void
  (create-service-directory! name self.directory)
  (let* ((directory (service-directory name self.directory))
         (config (if (file-exists? (service-config-path name self.directory))
                   (read-service-config name self.directory)
                   default-config))
         (params (call-with-service self directory (lambda () (factory config)))))
    (match params
      ((? ActorParams?)
       (using (params (service-actor-params self directory params) : ActorParams)
         (unless (string=? params.name name)
           (raise-bad-argument new-server "service factory returned a different name" name params.name))
         (set! params.dependencies (delete-duplicates/hash (append dependencies params.dependencies)))
         (self.supervisor.start! params)))
      ((? SupervisorParams?)
       (using (params (service-supervisor-params self directory params) : SupervisorParams)
         (unless (string=? params.name name)
           (raise-bad-argument new-server "service factory returned a different name" name params.name))
         (set! params.dependencies (delete-duplicates/hash (append dependencies params.dependencies)))
         (self.supervisor.start-supervisor! params)))
      (else
       (raise-bad-argument new-server "ActorParams or SupervisorParams from service factory" name))))
  (set! self.services (cons name self.services)))

(def (server-load-services! (self         : local-server)
                           (factories     : :list)
                           (prefix        : :string)
                           (dependencies  : :list))
  => :void
  (for-each
   (lambda (entry)
     (with ([name . factory] entry)
       (unless (and (string? name) (string-prefix? prefix name))
         (raise-bad-argument new-server "service name in configured tree" prefix name))
       (when (member name self.services)
         (raise-bad-argument new-server "duplicate service name" name))
       (server-load-service! self name factory dependencies)))
   factories))

(def (server-check-running! (self : local-server))
  => :void
  (unless (eq? self.state 'running)
    (raise-io-closed Server "Server is not running" self.state)))

(def (server-name (self : local-server))
  => :string
  self.config.name)

(def (server-aliases (self : local-server))
  => :list
  (delete-duplicates/hash (cons self.config.name self.config.aliases)))

;; These observations must not take close-mx: close holds it while joining
;; services, which may themselves be finishing an inspection request.
(def (server-state (self : local-server))
  => :symbol
  self.state)

(def (server-services (self : local-server))
  => :list
  self.configured)

(def (server-directory (self : local-server))
  => :string
  self.directory)

(def (server-host (self : local-server))
  => Host
  (:- self.host Host))

(def (server-capabilities (self : local-server))
  => Cap
  (:- self.cap Cap))

(def (server-service (self : local-server)
                     (name : :string))
  => (Maybe Handle)
  (and (not (eq? self.state 'closed))
       self.supervisor
       (member name self.services)
       (using (status (self.supervisor.lookup name) :? ChildStatus)
         (and status (eq? status.state 'running) status.actor
              (not (thread-dead? status.actor.thread))
              (Handle self.config.identity name)))))

(defcall-actor (server-status (self : local-server)
                             (name : :string)
                             timeout: (timeout : :real := default-reply-timeout))
  (begin
    (unless (server-service self name)
      (raise-io-closed Server.status "service is unavailable" name))
    (using (status (self.supervisor.lookup name) : ChildStatus)
      (->> status.actor (!Status) proto:/actor/control timeout: timeout)))
  error: "service status failed")

(def (server-start! (self : local-server)
                    (name : :string))
  => :void
  (server-check-running! self)
  (unless (member name self.services)
    (raise-bad-argument Server.start! "configured service name" name))
  (unless (server-service self name)
    (self.supervisor.restart! name))
  (void))

(defcall-actor (ensure-service-uploads! (actor : LocalActor) (names : :list))
  (->> actor (!EnsureUploads names: names) proto:/sys/loader)
  error: "loading service module failed")

(def (server-admit-module! (self : local-server) (name : :string) (spec : ServiceModule))
  => :void
  (unless (string-prefix? "/app/" name)
    (raise-bad-argument Server.start-service! "application service name" name))
  (when (or (member name self.configured) (self.supervisor.lookup name))
    (raise-context-error Server.start-service! "service name already in use" name))
  (when (pair? spec.uploads)
    (using (loader (self.supervisor.lookup actor:/sys/loader) :? ChildStatus)
      (unless (and loader loader.actor (eq? loader.state 'running))
        (raise-context-error Server.start-service! "Loader unavailable"))
      (ensure-service-uploads! loader.actor spec.uploads)))
  (let (factory (and (##global-var? spec.entry) (##global-var-ref spec.entry)))
    (unless (procedure? factory)
      (raise-bad-argument Server.start-service! "service factory procedure" spec.entry))
    (try
     (server-load-service! self name factory self.system)
     (catch (e)
       (when (self.supervisor.lookup name) (self.supervisor.remove! name))
       (raise e))))
  (hash-put! self.modules name spec)
  (set! self.configured (append self.configured [name])))

(def (server-start-service! (self : local-server) (name : :string)
                            (spec :? ServiceModule)
                            (persist? : :boolean))
  => Handle
  (do-with-lock self.admit-mx
    (server-check-running! self)
    (unless (string-prefix? "/app/" name)
      (raise-bad-argument Server.start-service! "application service name" name))
    (let (previous (hash-get self.modules name))
      (when (and previous spec (not (equal? previous spec)))
        (raise-context-error Server.start-service! "different service module already admitted" name))
      (when (and persist? (not (or spec previous)))
        (raise-bad-argument Server.start-service! "persistent service requires a module" name))
      (if (and spec (not previous))
        (server-admit-module! self name spec)
        (server-start! self name))
      (when persist?
        (try
         (write-service-module! name (or previous spec) self.directory)
         (catch (e)
           (unless previous
             (self.supervisor.remove! name)
             (hash-remove! self.modules name)
             (set! self.services (remove1 name self.services))
             (set! self.configured (remove1 name self.configured)))
           (raise e))))
      (: (server-service self name) Handle))))

(def (server-stop! (self : local-server)
                   (name : :string))
  => :boolean
  (server-check-running! self)
  (and (member name self.services) (self.supervisor.stop! name)))

(def (server-restart! (self : local-server)
                      (name : :string))
  => :void
  (server-check-running! self)
  (unless (member name self.services)
    (raise-bad-argument Server.restart! "configured service name" name))
  (self.supervisor.restart! name)
  (void))

;; Do not release borrowed storage after a service or Host shutdown timeout. A
;; caller can retry close; successfully stopped children remain stopped.
(def (server-close (self : local-server))
  => :void
  (when (eq? (thread-local-get server-thread-key) self)
    (raise-contract-violation Server.close "service cannot close its owning Server"))
  (do-with-lock self.close-mx
    (unless (eq? self.state 'closed)
      (do-with-lock self.admit-mx (set! self.state 'closing))
      (when self.supervisor
        (for-each (lambda ((name :- :string)) (self.supervisor.stop! name)) self.services))
      (when self.host (self.host.close))
      (when self.keys (self.keys.close))
      (when self.lock (device-close self.lock))
      (set! self.state 'closed))))

;; Each private bootstrap owns its registration, even if two homes use the same DID.
(def (server-register-subserver-peer! (self : local-server) (did : :string))
  => :procedure
  (let (entry [did])
    (do-with-lock self.peers-mx (set! self.peers (cons entry self.peers)))
    (lambda ()
      (do-with-lock self.peers-mx
        (set! self.peers (filter (lambda (peer) (not (eq? entry peer))) self.peers))))))

(def (server-trust-transport? (self : local-server) issuer audience protocol)
  => :boolean
  (and (or (equal? protocol proto:/network/connect) (equal? protocol proto:/ensemble/actor))
       (equal? audience self.config.identity)
       (do-with-lock self.peers-mx (and (assoc issuer self.peers) #t))))

(implement Closer local-server
  (close __server-close))

(implement Server local-server
  (name __server-name)
  (aliases __server-aliases)
  (announce
   (lambda (self)
     self.config.announce))
  (state __server-state)
  (services __server-services)
  (directory __server-directory)
  (host __server-host)
  (capabilities __server-capabilities)
  (register-subserver-peer! __server-register-subserver-peer!)
  (subserver-passphrase
   (lambda (self slot create?)
     (self.keys.get-passphrase slot create?)))
  (start! __server-start!)
  (start-service! __server-start-service!)
  (stop! __server-stop!)
  (service __server-service)
  (status __server-status)
  (restart! __server-restart!))

;; The lists are (service-name . constructor) associations in dependency order.
;; Logger is always first; application factories are not called before sys is ready.
(def (new-server (directory  : :string)
                 (passphrase : :u8vector)
                 configure: (configure : :procedure := void)
                 roots: (roots : :list := [])
                 input-anchors: (anchors : :list := [])
                 system: (system : :list := [])
                 application: (application : :list := [])
                 on-error: (on-error :? :procedure := #f)
                 logger-on-error: (logger-on-error : :procedure := logger-exit-on-error))
  => Server
  (using (self (local-server directory: (path-expand directory)) : local-server)
    (set! self.this (Server self))
    (try
     (set! self.lock (open-output-file/lock (path-expand "server.lock" self.directory) 0 mode: #o600))
     (set! self.config (read-server-config self.directory))
     (configure self.config)
     (set! self.configured
       (cons actor:/sys/logger (append (map car system) (map car application))))
     (set! self.keys (open-persistent-keystore (server-keystore-path self.directory) passphrase))
     (unless (member self.config.identity (self.keys.list-keys))
       (raise-contract-violation new-server "configured identity is absent from keystore" self.config.identity))
     (unless (file-exists? (server-capability-db-path self.directory))
       (raise-contract-violation new-server "capability database does not exist"))
     (using ((config (normalize-host-config self.config.host-config) : HostConfig)
             (supervision
              (if (eq? config.supervisor-config.shutdown-order 'dependency)
                config.supervisor-config
                (using (policy (struct-copy config.supervisor-config) : SupervisorConfig)
                  (set! policy.shutdown-order 'dependency)
                  policy))
              : SupervisorConfig)
             (context (open-capability-context (server-capability-db-path self.directory) self.keys
                                               roots: roots input-anchors: anchors
                                               trust-invocation?: (cut server-trust-transport? self <> <> <>))
                      : CapabilityContext))
       (try
        (set! self.host
          (new-host self.config.identity context config: config supervisor-config: supervision
                    listen: self.config.listen upstreams: self.config.upstreams
                    announced-addresses: self.config.announce
                    aliases: (if (pair? self.config.announce)
                               (delete-duplicates/hash (cons self.config.name self.config.aliases))
                               self.config.aliases)
                    registries: self.config.registries))
        (set! self.cap (new-cap-facade context self.config.identity))
        (catch (e) (context.close) (raise e))))
     (when (pair? self.config.announce)
       (using (network (self.host.network-control) : NetworkControl)
         (set! self.config.announce (resolve-announcement-ports self.config.announce (network.listening)))))
     (set! self.supervisor (self.host.supervisor))
     (when on-error
       (supervisor-on-failure! self.supervisor on-error))
     (server-load-service! self actor:/sys/logger
       (lambda (config) (new-logger-params config on-error: logger-on-error)) [] (LoggerConfig))
     (server-load-services! self system "/sys/" [actor:/sys/logger])
     (set! self.system (reverse self.services))
     (load-active-release! self.directory)
     (server-load-services! self application "/app/" self.system)
     (for-each (lambda (entry)
                 (with ([name spec] entry)
                   (server-admit-module! self name spec)))
               (list-service-modules self.directory))
     (set! self.state 'running)
     (:- self.this Server)
     (catch (e)
       (log-errors log.error (server-close self))
       (raise e)))))
