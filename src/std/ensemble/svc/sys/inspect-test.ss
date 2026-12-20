;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Inspect inventory, bounded queries, and remote metadata snapshots
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/actor
          :std/interface
          :std/format
          :std/io
          :std/net/address
          :std/os/device
          :std/sync/channel
          :std/sync/completion
          :std/sync/threads
          :std/time/time
          :std/ensemble/host/api
          :std/ensemble/server
          :std/ensemble/server/util
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          (only-in ./logger actor:/sys/logger LoggerStatus?)
          ./inspect)
  (export inspect-test)

  (def passphrase #u8(11 22 33 44))
  (def app-name "/app/test/v0")
  (def tree-name "/app/tree/v0")
  (def stream-protocol "/test/inspect/stream/v0")

  (def (await-condition (predicate : :procedure))
    => :void
    (let (deadline (+ (current-time-seconds) 5))
      (let loop ()
        (unless (predicate)
          (when (> (current-time-seconds) deadline)
            (error "inspection test condition timed out"))
          (thread-sleep! .01)
          (loop)))))

  (def (with-home (proc : :procedure))
    => :void
    (call-with-temporary-directory "inspect-service-"
      (lambda (root)
        (let (home (path-expand "server" root))
          (using (config (create-server! "test.example" passphrase directory: home) : ServerConfig)
            (set! config.host-config
              (normalize-host-config
               (HostConfig address-book-path: "addr/db" memory-budget: (expt 2 28))
               max-connections: 8 max-streams: 16))
            (set! config.listen [(InetAddress localhost4 0)])
            (set! config.announce [(DNSAddress "test.example" 8443)])
            (set! config.aliases ["alias.example" "test.example" "alias.example"])
            (write-server-config! home config))
          (proc home))))
    (void))

  (def (with-client (server : Server)
                    (proc   : :procedure))
    => :void
    (call-with-server server
      (lambda ()
        (thread-join!/error
         (spawn/name 'inspection-test
           (lambda ()
             (register-actor!)
             (proc (new-inspect-client (server.service actor:/sys/inspect))))))))
    (void))

  ;; The callback controls status latency and failures without replacing Server
  ;; or supervisor implementations. A deliberate crash has no restart policy.
  (def (service-params (name  : :string)
                       (reply : :procedure := (lambda () (!OK #f))))
    => ActorParams
    (ActorParams name: name restart: 'temporary
      run: (lambda (ready)
             (completion-post! ready (void))
             (let/cc done
               (while #t
                 (<- protocol: proto:/actor/control
                     ,(@status (--> (reply)))
                     ('crash (error "test service crashed"))
                     ,(@ping)
                     ,(@shutdown (done (void)))))))))

  (def (find-service (entries : :list)
                     (name    : :string))
    => ServiceInfo
    (find (lambda ((entry :- ServiceInfo)) (string=? entry.name name)) entries))

  (defcall-actor (control-status (peer : Peer))
    (->> peer (!Status) proto:/actor/control))

  (defclass stream-handler
    ((streams : Channel := (make-channel)))
    final: #t)

  (implement StreamHandler stream-handler
    (handle-stream!
     (lambda (self stream)
       (channel-put self.streams stream)))
    (on-expire void)
    (on-remove void))

  (def (stream-for (streams : :list)
                   (protocol : :string))
    => (Maybe StreamInfo)
    (find (lambda ((stream :- StreamInfo)) (string=? stream.protocol protocol)) streams))

  ;; Persist peer trust before the Server opens its capability context. The
  ;; client has its own keys/context and reaches Inspect over real actor streams.
  (def (with-remote-client (home : :string)
                           (proc : :procedure))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using ((context (open-capability-context ":memory:" store) : ucan/CapabilityContext)
                (config (read-server-config home) : ServerConfig))
          (unwind-protect
            (let ((a (store.generate-key!)) (b config.identity)
                  (expire (+ (current-time-seconds) 7200)))
              (ucan/CapabilityContext-add-root! context a)
              (call-with-server-capabilities home passphrase
                (lambda ((remote : ucan/CapabilityContext))
                  (for-each
                   (lambda (protocol)
                     (ucan/CapabilityContext-add-input-anchor! remote
                       (ucan/CapabilityContext-grant! context ucan/DELEGATE a b protocol expire)))
                   ["/network" "/ensemble/actor" proto:/sys/inspect proto:/actor/control stream-protocol])
                  (for-each
                   (lambda (protocol)
                     (ucan/CapabilityContext-add-input-anchor! context
                       (ucan/CapabilityContext-grant! remote ucan/DELEGATE b a protocol expire)))
                   ["/network" "/ensemble/actor"])))
              (using (server (new-server home passphrase logger-on-error: void
                              system: [(cons actor:/sys/inspect (lambda (_) (new-inspect-params)))])
                             : Server)
                (unwind-protect
                  (using (client (new-host a context resolver-config: #f
                                  config: (normalize-host-config
                                           (HostConfig memory-budget: (expt 2 28))
                                           max-connections: 8 max-streams: 16))
                                 : Host)
                    (unwind-protect
                      (using ((host (server.host) : Host)
                              (network (host.network-control) : NetworkControl)
                              (resolver (client.resolver) : Resolver))
                        (resolver.add-host! b (network.listening))
                        (call-with-host client
                          (lambda ()
                            (thread-join!/error
                             (spawn/name 'remote-inspection
                               (lambda ()
                                 (register-actor!)
                                 (proc server client (new-inspect-client (Handle b actor:/sys/inspect))
                                       a b)))))))
                      (client.close)))
                  (server.close))))
            (ucan/CapabilityContext-close context)))
        (store.close)))
    (void))

  (def inspect-test
    (test-suite "Inspect service"
      (test-case "readable configuration and positive bounds"
        (using (config (read-object-from-string (format "%s" (InspectConfig max-requests: 3)))
                       : InspectConfig)
          (check config.max-requests => 3)
          (check config.status-workers => 4))
        (check-exception (InspectConfig max-requests: 0) ContractViolation?)
        (check-exception (InspectConfig status-workers: .5) ContractViolation?)
        (check-exception (InspectConfig status-timeout: 0) ContractViolation?))

      (test-case "startup inventory includes unconstructed applications without a readiness cycle"
        (with-home
         (lambda (home)
           (using (server
                   (new-server home passphrase logger-on-error: void
                     system: [(cons actor:/sys/inspect (lambda (_) (new-inspect-params)))]
                     application:
                     [(cons app-name
                        (lambda (_)
                          (using (owner (current-server) : Server)
                            (with-client owner
                              (lambda ((inspect : Inspect))
                                (using ((info (inspect.info) : ServerInfo)
                                        (entry (find-service (inspect.services) app-name) : ServiceInfo))
                                  (check info.state => 'opening)
                                  (check entry.child => #f)
                                  (check entry.error ? string?)))))
                          (service-params app-name)))])
                  : Server)
             (unwind-protect
               (begin
                 (check (server.state) => 'running)
                 (check (server.services) => [actor:/sys/logger actor:/sys/inspect app-name])
                 (check (server.aliases) => ["test.example" "alias.example"]))
               (server.close))
             (check (server.state) => 'closed)
             (check (server.services) => [actor:/sys/logger actor:/sys/inspect app-name])))))

      (test-case "inventory preserves false statuses, errors, stopped and failed services"
        (with-home
         (lambda (home)
           (using (server
                   (new-server home passphrase logger-on-error: void
                     system: [(cons actor:/sys/inspect (lambda (_) (new-inspect-params)))]
                     application:
                     [(cons app-name (lambda (_) (service-params app-name)))
                      (cons "/app/error/v0"
                        (lambda (_)
                          (service-params "/app/error/v0" (lambda () (!Error "unavailable status")))))])
                  : Server)
             (unwind-protect
               (with-client server
                 (lambda ((inspect : Inspect))
                   (let (entries (inspect.services))
                     (using ((entry (find-service entries app-name) : ServiceInfo)
                             (own (find-service entries actor:/sys/inspect) : ServiceInfo)
                             (bad (find-service entries "/app/error/v0") : ServiceInfo))
                       (check entry.child.state => 'running)
                       (check entry.status => #f)
                       (check entry.error => #f)
                       (check own.status ? InspectStatus?)
                       (check own.error => #f)
                       (check bad.error ? string?)))
                   (check (inspect.status app-name) => #f)
                   (check-exception (inspect.status "/app/error/v0") ActorError?)
                   (server.stop! app-name)
                   (using (entry (find-service (inspect.services) app-name) : ServiceInfo)
                     (check entry.child.state => 'stopped)
                     (check entry.error ? string?))
                   (server.start! app-name)
                   (-> (server.service app-name) 'crash proto:/actor/control)
                   (await-condition
                    (lambda ()
                      (using (entry (find-service (inspect.services) app-name) : ServiceInfo)
                        (eq? entry.child.state 'failed))))
                   (using (entry (find-service (inspect.services) app-name) : ServiceInfo)
                     (check entry.child.failure ? string?)
                     (check entry.error ? string?))))
               (server.close))))))

      (test-case "supervision paths use exact names and unavailable subtrees raise"
        (with-home
         (lambda (home)
           (using (server
                   (new-server home passphrase logger-on-error: void
                     system: [(cons actor:/sys/inspect (lambda (_) (new-inspect-params)))]
                     application:
                     [(cons tree-name
                        (lambda (_)
                          (SupervisorParams name: tree-name
                            initialize: (lambda ((supervisor : Supervisor))
                                          (supervisor.start! (service-params "/app/tree/child/v0"))))))])
                  : Server)
             (unwind-protect
               (with-client server
                 (lambda ((inspect : Inspect))
                   (check (andmap ChildInfo? (inspect.supervision)) => #t)
                   (using (child (car (inspect.supervision [tree-name])) : ChildInfo)
                     (check child.name => "/app/tree/child/v0")
                     (check child.state => 'running))
                   (check-exception (inspect.supervision ["/app/missing/v0"]) ActorError?)
                   (server.stop! tree-name)
                   (check-exception (inspect.supervision [tree-name]) ActorError?)))
               (server.close))))))

      (test-case "a slow status has a deadline and does not discard the inventory"
        (with-home
         (lambda (home)
           (let ((release (make-completion)) (name "/sys/slow/v0"))
             (using (server
                     (new-server home passphrase logger-on-error: void
                       system:
                       [(cons name
                          (lambda (_)
                            (service-params name
                              (lambda () (completion-wait! release) (!OK 'slow)))))
                        (cons actor:/sys/inspect
                          (lambda (_) (new-inspect-params (InspectConfig status-timeout: .1))))])
                    : Server)
               (unwind-protect
                 (with-client server
                   (lambda ((inspect : Inspect))
                     (let (entries (inspect.services))
                       (using ((slow (find-service entries name) : ServiceInfo)
                               (logger (find-service entries actor:/sys/logger) : ServiceInfo)
                               (own (find-service entries actor:/sys/inspect) : ServiceInfo))
                         (check slow.child.state => 'running)
                         (check slow.error ? string?)
                         (check logger.status ? LoggerStatus?)
                         (check own.status ? InspectStatus?)))))
                 (completion-post! release (void))
                 (server.close)))))))

      (test-case "bounded queries leave control responsive and shutdown drains owned workers"
        (with-home
         (lambda (home)
           (let ((entered (make-completion)) (release (make-completion)) (name "/sys/held/v0"))
             (using (server
                     (new-server home passphrase logger-on-error: void
                       system:
                       [(cons name
                          (lambda (_)
                            (service-params name
                              (lambda ()
                                (unless (completion-ready? entered)
                                  (completion-post! entered (void)))
                                (completion-wait! release)
                                (!OK 'released)))))
                        (cons actor:/sys/inspect
                          (lambda (_)
                            (new-inspect-params (InspectConfig max-requests: 1 status-timeout: 5))))])
                    : Server)
               (unwind-protect
                 (with-client server
                   (lambda ((inspect : Inspect))
                     (let* ((peer (server.service actor:/sys/inspect))
                            (query (spawn/name 'held-inspection (lambda () (inspect.status name)))))
                       (unwind-protect
                         (begin
                           (await-condition (cut completion-ready? entered))
                           (check (ping-actor peer) => 'OK)
                           (using (status (control-status peer) : InspectStatus)
                             (check status.active => 1))
                           (check-exception (inspect.info) ActorError?)
                           (let (stop (spawn/name 'stop-inspect
                                       (lambda () (server.stop! actor:/sys/inspect))))
                             (unwind-protect
                               (using ((host (server.host) : Host)
                                       (supervisor (host.supervisor) : Supervisor))
                                 (await-condition
                                  (lambda ()
                                    (using (child (supervisor.lookup actor:/sys/inspect) : ChildStatus)
                                      (eq? child.state 'stopping))))
                                 (check (thread-dead? stop) => #f)
                                 (completion-post! release (void))
                                 (check (thread-join!/error query) => 'released)
                                 (check (thread-join!/error stop) => #t))
                               (unless (completion-ready? release)
                                 (completion-post! release (void)))
                               (thread-join!/error stop)))
                           ;; Inspect borrows its Server; the other service survives.
                           (check (server.status name) => 'released))
                         (unless (completion-ready? release)
                           (completion-post! release (void)))
                         (thread-join!/error query)))))
                 (unless (completion-ready? release)
                   (completion-post! release (void)))
                 (server.close)))))))

      (test-case "remote actor inventory includes unsupervised identities and all aliases once"
        (with-home
         (lambda (home)
           (with-remote-client home
             (lambda ((server : Server) (client : Host) (inspect : Inspect) a b)
               (let* ((ready (make-completion))
                      (worker
                       (call-with-server server
                         (lambda ()
                           (spawn/name 'registered-test-actor
                             (lambda ()
                               (completion-post! ready
                                 (register-actor! "/test/actor/v0" "/test/alias/v0"))
                               (let/cc done
                                 (while #t
                                   (<- protocol: proto:/actor/control
                                       ,(@ping)
                                       ,(@shutdown (done (void))))))))))))
                 (using (handle (completion-wait! ready) : Handle)
                   (unwind-protect
                     (let* ((entries (inspect.actors))
                            (matches
                             (filter (lambda ((entry :- ActorInfo)) (equal? entry.handle handle)) entries)))
                       (check (andmap ActorInfo? entries) => #t)
                       (check (length matches) => 1)
                       (using (entry (car matches) : ActorInfo)
                         (check entry.handle.host => b)
                         (check (and (member "/test/actor/v0" entry.aliases) #t) => #t)
                         (check (and (member "/test/alias/v0" entry.aliases) #t) => #t)
                         (check (read-object-from-string (format "%s" entry)) ? ActorInfo?))
                       (check (ormap (lambda ((entry :- ActorInfo))
                                       (and (member actor:/sys/inspect entry.aliases) #t))
                                     entries)
                              => #t)
                       (check (ormap (lambda ((entry :- ActorInfo))
                                       (and (member actor:/sys/logger entry.aliases) #t))
                                     entries)
                              => #t))
                     (shutdown-actor (LocalActor worker))
                     (thread-join!/error worker))
                   (await-condition
                    (lambda ()
                      (not (find (lambda ((entry :- ActorInfo)) (equal? entry.handle handle))
                                 (inspect.actors))))))))))))

      (test-case "remote snapshots include active application and actor streams without IO authority"
        (with-home
         (lambda (home)
           (with-remote-client home
             (lambda ((server : Server) (client : Host) (inspect : Inspect) a b)
               (using ((host (server.host) : Host)
                       (network (host.network-control) : NetworkControl)
                       (outgoing (client.network-control) : NetworkControl)
                       (handler (stream-handler) : stream-handler)
                       (info (inspect.info) : ServerInfo))
                 (check info.name => "test.example")
                 (check info.aliases => ["test.example" "alias.example"])
                 (check info.host => b)
                 (check info.version => (gerbil-version-string))
                 (check (inspect.platform) => (system-type-string))
                 (check (inspect.system) => (gerbil-system-version-string))
                 (check (inspect.configure-command) => (configure-command-string))
                 (check info.state => 'running)
                 (check info.connections => 1)
                 (check (andmap ServiceInfo? (inspect.services)) => #t)
                 (check (inspect.status actor:/sys/logger) ? LoggerStatus?)
                 (check (andmap ConnectionInfo? (inspect.connections)) => #t)
                 (check (stream-for (inspect.streams) proto:/ensemble/actor) ? StreamInfo?)
                 (network.add-stream-handler! stream-protocol (StreamHandler handler))
                 (unwind-protect
                   (using (stream (outgoing.open-stream! b stream-protocol) : Stream)
                     (unwind-protect
                       (using (incoming (channel-get handler.streams 5 #f) : Stream)
                         (unwind-protect
                           (using (snapshot (stream-for (inspect.streams) stream-protocol) : StreamInfo)
                             (check snapshot.peer => a)
                             (check snapshot.id => (stream.id))
                             (check snapshot.direction => DIRECTION-IN)
                             (check snapshot.expire => (incoming.expire))
                             (check (Stream? snapshot) => #f)
                             (check (Connection? snapshot) => #f)
                             (check (NetworkControl? snapshot) => #f)
                             (using (writer (stream.writer) : Writer)
                               (writer.close))
                             ;; A half close retains the reverse stream direction.
                             (check (stream-for (inspect.streams) stream-protocol) ? StreamInfo?)
                             (incoming.close)
                             (await-condition
                              (lambda () (not (stream-for (inspect.streams) stream-protocol))))
                             ;; A retained record remains ordinary readable metadata.
                             (check (read-object-from-string (format "%s" snapshot)) ? StreamInfo?))
                           (incoming.close)))
                       (stream.close)))
                   (network.remove-stream-handler! stream-protocol)))))))))))
 (else (export)))
