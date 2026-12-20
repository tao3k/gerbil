;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Persistent clients and outbound-only authenticated service calls
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/format
          :std/interface
          :std/io/interface
          :std/io/tempfile
          :std/actor
          :std/net/address
          :std/time/time
          :std/ensemble/keystore
          :std/ensemble/ucan/interface
          :std/ensemble/ucan/ext
          (only-in :std/ensemble/host/api
                   Host Host-network-control Host-resolver
                   NetworkControl NetworkControl-listening
                   Resolver Resolver-add-host! Resolver-lookup-addresses
                   Resolver-lookup-hosts Resolver-upstreams)
          (only-in :std/ensemble/host/proto proto:/ensemble/host)
          :std/ensemble/server
          :std/ensemble/server/util
          :std/ensemble/svc/sys/loader
          :std/ensemble/svc/sys/repl
          ./client
          ./client/util)
  (export client-test)

  (defstruct test-agent ((approve :- :procedure)) final: #t)
  (implement AuthAgent test-agent
    (authorize
     (lambda (self audience request)
       (self.approve audience request))))

  (def passphrase #u8(11 22 33 44))

  (def (with-profile proc)
    (call-with-temporary-directory "ensemble-client-"
      (lambda (root)
        (let (home (client-directory "alice.laptop" root: root))
          (using (config (create-client! "alice.laptop" passphrase directory: home) : ClientConfig)
            (set! config.host-config.memory-budget (expt 2 28))
            (write-client-config! home config)
            (proc root home config))))))

  (def client-test
    (test-suite "Persistent Client"
      (test-case "semantic names, portable configuration and non-overwriting creation"
        (with-profile
         (lambda (root home (config : ClientConfig))
           (check (client-name? "alice.laptop") => #t)
           (check (client-name? "../escape") => #f)
           (check (client-name? "") => #f)
           (using (copy (read-object-from-string (format "%s" config)) : ClientConfig)
             (check copy.name => "alice.laptop")
             (check copy.identity => config.identity))
           (check-exception (create-client! "alice.laptop" passphrase directory: home)
                            file-exists-exception?)
           (check (file-exists? (path-expand "svc" home)) => #f)
           (let (moved (path-expand "moved" root))
             (rename-file home moved)
             (using (copy (read-client-config moved) : ClientConfig)
               (check copy.host-config.address-book-path => (client-address-book-path moved)))
             (using (client (new-client moved passphrase) : Client)
               (unwind-protect
                 (begin
                   (check (client.name) => "alice.laptop")
                   (check (client.identity) => config.identity))
                 (client.close)))))))

      (test-case "reopening preserves identity, capabilities, routes and upstreams"
        (with-profile
         (lambda (root home (config : ClientConfig))
           (let* ((peer (call-with-client-keystore home passphrase
                          (lambda ((keys : Keystore)) (keys.generate-key!))))
                  (address (InetAddress localhost4 43210))
                  (upstream (Handle peer "/ensemble/resolver/v0")))
             (call-with-client-capabilities home passphrase
               (lambda ((context : CapabilityContext))
                 (context.add-root! peer)
                 (context.add-output-anchor!
                  (context.grant! DELEGATE peer config.identity "/sys" (+ (current-time-seconds) 3600)))))
             (call-with-client-address-book home
               (lambda ((resolver : Resolver))
                 (resolver.add-host! peer [address] aliases: ["remote.example"])))
             (set! config.upstreams [upstream])
             (write-client-config! home config)
             (for-each
              (lambda (_)
                (call-with-client config.name passphrase
                  (lambda ((client : Client))
                    (using ((host (client.host) : Host)
                            (network (host.network-control) : NetworkControl)
                            (resolver (host.resolver) : Resolver))
                      (check (current-ensemble-client) => client)
                      (check (client.identity) => config.identity)
                      (check (network.listening) => [])
                      (check (resolver.lookup-addresses peer) => [address])
                      (check (resolver.lookup-hosts "remote.example") => [peer])
                      (check (resolver.upstreams) => [upstream])
                      (check (ActorHost-lookup (actor-local-host) "/sys/logger/v0") => #f)))
                  root: root))
              '(first second))
             (call-with-client-capabilities home passphrase
               (lambda ((context : CapabilityContext))
                 (check (context.roots #f) => [peer])
                 (check (length (context.output-anchors true)) => 1)))))))

      (test-case "ephemeral sessions share contacts and upstreams while the profile is open"
        (with-profile
         (lambda (root home (config : ClientConfig))
           (let* ((peer (call-with-client-keystore home passphrase
                          (lambda ((keys : Keystore)) (keys.generate-key!))))
                  (upstream (Handle peer "/ensemble/resolver/v0"))
                  (address (InetAddress localhost4 12345)))
             (call-with-client-address-book home
               (lambda ((resolver : Resolver))
                 (resolver.add-host! peer [address] aliases: ["dev"])))
             (set! config.upstreams [upstream])
             (write-client-config! home config)
             (call-with-client config.name passphrase
               (lambda (_)
                 (def (session)
                   (using (client (new-ephemeral-client home) : Client)
                     (unwind-protect
                       (using ((host (client.host) : Host)
                               (resolver (host.resolver) : Resolver)
                               (network (host.network-control) : NetworkControl))
                         (check (resolver.lookup-hosts "dev") => [peer])
                         (check (resolver.upstreams) => [upstream])
                         (check (network.listening) => [])
                         (check (equal? (client.identity) config.identity) => #f)
                         (client.identity))
                       (client.close))))
                 (check (equal? (session) (session)) => #f))
               root: root)))))

      (test-case "actor context is isolated and callback failures propagate"
        (with-profile
         (lambda (root home config)
           (using (client (new-client home passphrase) : Client)
             (unwind-protect
               (let ((parent (current-thread)) (ambient (current-ensemble-client)))
                 (check (with-client client
                          (lambda ()
                            (check (current-ensemble-client) => client)
                            (check (eq? (current-thread) parent) => #f)
                            (check (ActorHost-name (actor-local-host)) => (client.identity))
                            (let (actor (actor-local-name))
                              (with-client client
                                (lambda ()
                                  (check (equal? (actor-local-name) actor) => #f)))
                              (check (actor-local-name) => actor))
                            42))
                        => 42)
                 (check-exception (with-client client (lambda () (raise 'callback-error)))
                                  (lambda (e) (eq? e 'callback-error)))
                 (check (current-ensemble-client) => ambient))
               (client.close))
             (client.close)
             (check-exception (client.host) Closed?)))))

      (test-case "failed opening releases ownership and live profiles exclude duplicates"
        (with-profile
         (lambda (root home config)
           (check-exception (new-client home #u8(99 88)) exception?)
           (check-exception (call-with-client "alice.laptop" passphrase
                              (lambda (_) (raise 'callback-error))
                              root: root)
                            (lambda (e) (eq? e 'callback-error)))
           (using (client (open-client "alice.laptop" passphrase root: root) : Client)
             (unwind-protect
               (check-exception (new-client home passphrase) exception?)
               (client.close)))
           (delete-file (client-capability-db-path home))
           (check-exception (new-client home passphrase) ContractViolation?)
           (check (file-exists? (client-capability-db-path home)) => #f))))

      (test-case "short approval is cached without replay; unrelated failures propagate"
        (with-profile
         (lambda (root home (config : ClientConfig))
           (call-with-client-capabilities home passphrase
             (lambda ((ctx : CapabilityContext))
               (let* ((now (current-time-seconds))
                      (request (AuthorizationRequired "refused" config.identity "/inspect" (+ now 3600)))
                      (grant (ctx.grant! DELEGATE config.identity config.identity "/inspect" (+ now 60)))
                      (failure (Timeout "delivery uncertain"))
                      (asked 0) (attempts 0))
                 (parameterize ((current-ensemble-auth-agent
                                 (AuthAgent (test-agent
                                             (lambda (identity e)
                                               (set! asked (1+ asked))
                                               (check (eq? e request) => #t)
                                               [grant])))))
                   (check-exception
                    (with-agent-authorization (ctx config.identity)
                      (set! attempts (1+ attempts))
                      (raise request))
                    (cut eq? <> request))
                   (check (length (ctx.output-anchors true)) => 1)
                   (check-exception
                    (with-agent-authorization (ctx config.identity) (raise failure))
                    (cut eq? <> failure))
                   (check [asked attempts] => [1 1]))))))))

      (test-case "nested requirements distinguish peers and detect a cycle despite a new deadline"
        (with-profile
         (lambda (root home (config : ClientConfig))
           (def signer-did
             (call-with-client-keystore home passphrase (lambda ((keys : Keystore)) (keys.generate-key!))))
           (call-with-client-capabilities home passphrase
             (lambda ((ctx : CapabilityContext))
               (let* ((expiry (+ (current-time-seconds) 3600))
                      (service (AuthorizationRequired "service" config.identity "/service" expiry))
                      (signer (AuthorizationRequired "signer" signer-did "/service" expiry))
                      (again (AuthorizationRequired "cycle" config.identity "/service" (+ expiry 1)))
                      (calls [])
                      (attempts 0)
                      (cycle? #t))
                 (def (authorize audience (request : AuthorizationRequired))
                   (set! calls (cons request.target calls))
                   (cond
                    ((eq? request signer)
                     (when cycle?
                       (with-agent-authorization (ctx audience) (raise again))))
                    ((null? (ctx.output-anchors true))
                     (raise signer)))
                   [(ctx.grant! DELEGATE request.target audience request.protocol expiry)])
                 (def (invoke)
                   (with-agent-authorization (ctx config.identity)
                     (set! attempts (1+ attempts))
                     (if (pair? (ctx.output-anchors (lambda ((token : Token)) (equal? token.issuer config.identity))))
                       'done
                       (raise service))))
                 (parameterize ((current-ensemble-auth-agent (AuthAgent (test-agent authorize))))
                   (check-exception (invoke) (cut eq? <> again))
                   (check (reverse calls) => [config.identity signer-did])
                   (check attempts => 1)
                   (set! calls [])
                   (set! cycle? #f)
                   (check (invoke) => 'done)
                   (check (reverse calls) => [config.identity signer-did config.identity])
                   (check attempts => 3))))))))

      (test-case "one cold REPL request acquires each capability and reopening reuses it"
        (with-profile
         (lambda (root home (config : ClientConfig))
           (let (server-home (path-expand "server" root))
             (using (remote (create-server! "remote.example" passphrase directory: server-home) : ServerConfig)
               (def grant #f)
               (def transport-grants (make-hash-table))
               (def requests [])
               (def untrusted #f)
               (def agent
                 (AuthAgent (test-agent
                             (lambda (audience (request : AuthorizationRequired))
                               (check audience => config.identity)
                               (check request.target => remote.identity)
                               (check (current-ensemble-auth-context) => '(repl remote.example))
                               (set! requests (cons request.protocol requests))
                               [(if (equal? request.protocol proto:/sys/repl)
                                  grant
                                  (hash-ref transport-grants request.protocol))]))))
               (set! remote.listen [(InetAddress localhost4 0)])
               (set! remote.host-config.memory-budget (expt 2 28))
               (write-server-config! server-home remote)
               (call-with-client-capabilities home passphrase
                 (lambda ((local : CapabilityContext))
                   (set! untrusted (local.grant! DELEGATE config.identity config.identity
                                      proto:/actor/control (+ (current-time-seconds) 7200)))
                   (call-with-server-capabilities server-home passphrase
                     (lambda ((context : CapabilityContext))
                       (set! grant (context.grant! DELEGATE remote.identity config.identity
                                      "/sys" (+ (current-time-seconds) 7200)))
                       (for-each
                        (lambda (protocol)
                          ;; Actor traffic can use a shorter grant than the connection it travels over.
                          (hash-put! transport-grants protocol
                            (context.grant! DELEGATE remote.identity config.identity protocol
                                            (+ (current-time-seconds)
                                               (if (equal? protocol "/ensemble/actor/v0") 180 7200))))
                          (local.add-input-anchor!
                           (context.grant! DELEGATE remote.identity config.identity protocol
                                           (+ (current-time-seconds) 7200))))
                        ["/network/connect/v0" "/ensemble/actor/v0"])))))
               (using (server (new-server server-home passphrase logger-on-error: void
                               system: [(cons actor:/sys/loader new-loader-params)
                                        (cons actor:/sys/repl new-repl-params)])
                              : Server)
                 (unwind-protect
                   (begin
                     (call-with-client-address-book home
                       (lambda ((resolver : Resolver))
                         (using ((host (server.host) : Host)
                                 (network (host.network-control) : NetworkControl))
                           (resolver.add-host! remote.identity (network.listening)))))
                     (for-each
                      (lambda (phase)
                        (parameterize ((current-ensemble-auth-context '(repl remote.example)))
                          (call-with-client config.name passphrase
                          (lambda ((client : Client))
                            (using (repl (new-repl-client (Handle remote.identity actor:/sys/repl) timeout: 30) : Repl)
                              (using (session (repl.open) : ReplSession)
                                (unwind-protect
                                  (check (repl-result-values (session.eval '(+ 40 2) mode: 'object)) => [42])
                                  (session.close)))
                              (check (reverse requests) => ["/network/connect/v0" "/ensemble/actor/v0" proto:/sys/repl])
                              (when (eq? phase 'first)
                                (let ((peer (Handle remote.identity actor:/sys/repl)) (asked 0))
                                  (parameterize ((current-ensemble-auth-agent
                                                  (AuthAgent (test-agent
                                                              (lambda _
                                                                (set! asked (1+ asked))
                                                                [untrusted])))))
                                    (let (reply (->> peer (!Ping) proto:/actor/control timeout: 5))
                                      (check (!Error-code reply) => actor-error-auth-required)
                                      (check (!Error-protocol reply) => proto:/ensemble/host))
                                    (check asked => 0)
                                    (check-exception (service-request peer (!Ping) proto:/actor/control timeout: 5)
                                      (lambda ((e : AuthorizationRequired))
                                        (and (equal? e.target remote.identity)
                                             (equal? e.protocol proto:/actor/control)
                                             (> e.expire (current-time-seconds)))))
                                    (check asked => 1))))))
                          root: root agent: agent)))
                      '(first second)))
                   (server.close)))))))))))
 (else))
