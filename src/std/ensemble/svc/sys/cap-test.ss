;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Live capability administration, persistence, authorization, and worker lifetime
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
          (only-in :std/ensemble/host/util defdelegate)
          (only-in ./cap/service cap-thread)
          (only-in ./cap/proto !Roots)
          ./cap)
  (export cap-test)

  (def passphrase #u8(11 22 33 44))

  (def (await-condition (predicate : :procedure))
    => :void
    (let (deadline (+ (current-time-seconds) 5))
      (let loop ()
        (unless (predicate)
          (when (> (current-time-seconds) deadline)
            (error "capability test condition timed out"))
          (thread-sleep! .01)
          (loop)))))

  (def (with-home (proc : :procedure))
    => :void
    (call-with-temporary-directory "cap-service-"
      (lambda (root)
        (let (home (path-expand "server" root))
          (using (config (create-server! "test.example" passphrase directory: home) : ServerConfig)
            (set! config.host-config
              (normalize-host-config
               (HostConfig address-book-path: "addr/db" memory-budget: (expt 2 28))
               max-connections: 8 max-streams: 16))
            (set! config.listen [(InetAddress localhost4 0)])
            (write-server-config! home config))
          (proc home))))
    (void))

  (def (with-client (server : Server)
                    (proc   : :procedure))
    => :void
    (call-with-server server
      (lambda ()
        (thread-join!/error
         (spawn/name 'capability-test
           (lambda ()
             (register-actor!)
             (proc (new-cap-client (server.service actor:/sys/cap))))))))
    (void))

  ;; Persist peer trust before the Server opens its capability context. The
  ;; client has its own keys/context and reaches Cap over real actor streams.
  (def (with-remote-client (home : :string)
                          (proc : :procedure)
                          authorized: (authorized? : :boolean := #t))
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
                   (append ["/network" "/ensemble/actor" proto:/actor/control]
                           (if authorized? [proto:/sys/cap] [])))
                  (for-each
                   (lambda (protocol)
                     (ucan/CapabilityContext-add-input-anchor! context
                       (ucan/CapabilityContext-grant! remote ucan/DELEGATE b a protocol expire)))
                   ["/network" "/ensemble/actor"])))
              (using (server (new-server home passphrase logger-on-error: void
                              system: [(cons actor:/sys/cap (lambda (_) (new-cap-params)))])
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
                             (spawn/name 'remote-cap
                               (lambda ()
                                 (register-actor!)
                                 (proc server client (new-cap-client (Handle b actor:/sys/cap))
                                       context a b)))))))
                      (client.close)))
                  (server.close))))
            (ucan/CapabilityContext-close context)))
        (store.close)))
    (void))

  (defcall-actor (control-status (peer : Peer))
    (->> peer (!Status) proto:/actor/control))

  (def (with-server (home : :string)
                    (proc : :procedure))
    => :void
    (using (server (new-server home passphrase logger-on-error: void
                    system: [(cons actor:/sys/cap new-cap-params)])
                   : Server)
      (unwind-protect (proc server) (server.close)))
    (void))

  (def (valid? (cap   : Cap)
               (token : ucan/Token))
    => :boolean
    (using (result (cap.verify token) : CapVerification)
      result.valid?))

  (def (has-token? (tokens : :list)
                   (token  : ucan/Token))
    => :boolean
    (ormap (lambda ((other :- ucan/Token)) (equal? other.signature token.signature)) tokens))

  ;; Hold an actual facade operation at its entry so capacity and shutdown tests
  ;; do not depend on cryptographic speed or filesystem timing.
  (defclass held-cap
    ((backend : Cap)
     (entered : Completion)
     (release : Completion))
    final: #t)

  (defdelegate (self : held-cap) self.backend held-cap
    (principals () :list)
    (add-root! ((did : :string)) :void)
    (remove-root! ((did : :string)) :void)
    (input-anchors () :list)
    (output-anchors () :list)
    (add-input-anchor! ((token : ucan/Token)) :void)
    (remove-input-anchor! ((token : ucan/Token)) :void)
    (add-output-anchor! ((token : ucan/Token)) :void)
    (remove-output-anchor! ((token : ucan/Token)) :void)
    (list-tokens () :list)
    (grant! ((type : :fixnum) (audience : :string) (subject : :string)
             (protocol : :string) (expire : :integer) (group :? :string)) ucan/Token)
    (delegate! ((parent : ucan/Token) (type : :fixnum) (audience : :string) (subject : :string)
                (protocol : :string) (expire : :integer) (group :? :string)) ucan/Token)
    (verify ((token : ucan/Token)) CapVerification))

  (implement Cap held-cap
    (roots
     (lambda (self implicit?)
       (completion-post! self.entered (void))
       (completion-wait! self.release)
       (self.backend.roots implicit?)))
    (principals held-cap-principals)
    (add-root! held-cap-add-root!)
    (remove-root! held-cap-remove-root!)
    (input-anchors held-cap-input-anchors)
    (output-anchors held-cap-output-anchors)
    (add-input-anchor! held-cap-add-input-anchor!)
    (remove-input-anchor! held-cap-remove-input-anchor!)
    (add-output-anchor! held-cap-add-output-anchor!)
    (remove-output-anchor! held-cap-remove-output-anchor!)
    (list-tokens held-cap-list-tokens)
    (grant! held-cap-grant!)
    (delegate! held-cap-delegate!)
    (verify held-cap-verify))

  (def cap-test
    (test-suite "Capability administration service"
      (test-case "configuration and verification results are readable"
        (using (config (read-object-from-string (format "%s" (CapConfig max-requests: 3)))
                       : CapConfig)
          (check config.max-requests => 3))
        (check-exception (CapConfig max-requests: 0) ContractViolation?)
        (check-exception (CapConfig max-requests: .5) ContractViolation?)
        (using (result (read-object-from-string
                       (format "%s" (CapVerification valid?: #f reason: "untrusted")))
                       : CapVerification)
          (check result.valid? => #f)
          (check result.reason => "untrusted")))

      (test-case "remote issuance saves tokens and delegates with existing scope checks"
        (with-home
         (lambda (home)
           (with-remote-client home
             (lambda ((server : Server) (client : Host) (cap : Cap)
                      (context : ucan/CapabilityContext) a b)
               (check (cap.principals) => [b])
               (check (cap.list-tokens) => [])
               (let (expire (+ (current-time-seconds) 600))
                 (using ((parent (cap.grant! ucan/DELEGATE b a "/test" expire) : ucan/Token)
                         (broadcast (cap.grant! ucan/BROADCAST "*" "*" "/test" expire "/group")
                                    : ucan/Token))
                   (check parent.issuer => b)
                   (check parent.audience => b)
                   (check parent.subject => a)
                   (check (valid? cap parent) => #t)
                   (check (has-token? (cap.list-tokens) parent) => #t)
                   (check broadcast.audience => "*")
                   (check broadcast.group => "/group")
                   (using (child (cap.delegate! parent ucan/INVOKE a parent.subject "/test/read" (1+ expire))
                                 : ucan/Token)
                     (check child.issuer => b)
                     (check child.audience => a)
                     (check child.subject => a)
                     (check child.expire => expire)
                     (check (valid? cap child) => #t)
                     (check (has-token? (cap.list-tokens) child) => #t))
                   (check-exception (cap.delegate! parent ucan/INVOKE a parent.subject "/outside" expire) ActorError?)
                   (check-exception (cap.delegate! parent ucan/INVOKE a parent.subject "/test" expire "/group") ActorError?)
                   (check-exception (cap.delegate! broadcast ucan/INVOKE a broadcast.subject "/test" expire) ActorError?)
                   (using (wrong (cap.grant! ucan/DELEGATE a "*" "/test" expire) : ucan/Token)
                     (check-exception (cap.delegate! wrong ucan/INVOKE a wrong.subject "/test" expire) ActorError?))
                 (check-exception (cap.grant! ucan/INVOKE "bad-did" "bad-did" "/test" expire) ActorError?)
                 (using (status (control-status (Handle b actor:/sys/cap)) : CapStatus)
                   (check status.max-requests => 16))
                 (check (ping-actor (Handle b actor:/sys/cap)) => 'OK))))))))

      (test-case "remote roots and anchors update live trust without duplicating context"
        (with-home
         (lambda (home)
           (with-remote-client home
             (lambda ((server : Server) (client : Host) (cap : Cap)
                      (context : ucan/CapabilityContext) a b)
               (let (expire (+ (current-time-seconds) 600))
                 (using ((token (ucan/CapabilityContext-grant! context ucan/DELEGATE a b "/test" expire)
                                : ucan/Token)
                         (local (server.capabilities) : Cap))
                   (check (valid? cap token) => #f)
                   (cap.add-root! a)
                   (check (and (member a (local.roots)) #t) => #t)
                   (check (valid? cap token) => #t)
                   (cap.remove-root! a)
                   (check (valid? cap token) => #f)
                   (cap.add-output-anchor! token)
                   (check (has-token? (cap.output-anchors) token) => #t)
                   (check (valid? cap token) => #f)
                   (cap.add-input-anchor! token)
                   (check (has-token? (cap.input-anchors) token) => #t)
                   (check (valid? cap token) => #t)
                   (cap.remove-input-anchor! token)
                   (check (valid? cap token) => #f)
                   (cap.remove-output-anchor! token)
                   (check (has-token? (cap.output-anchors) token) => #f)
                   (using (bad (struct-copy token) : ucan/Token)
                     (set! bad.protocol "/tampered")
                     (check (valid? cap bad) => #f)
                     (check-exception (cap.add-input-anchor! bad) ActorError?)
                     (check-exception (cap.add-output-anchor! bad) ActorError?))
                   (using (expired (ucan/CapabilityContext-grant!
                                    context ucan/DELEGATE a b "/test" (1- (current-time-seconds)))
                                   : ucan/Token)
                     (check (valid? cap expired) => #f)
                     (check-exception (cap.add-input-anchor! expired) ActorError?))
                   (check (valid? local token) => #f))))))))

      (test-case "remote policy and issued tokens survive reopening the Server"
        (with-home
         (lambda (home)
           (let ((saved #f) (anchor #f) (root #f))
             (with-remote-client home
               (lambda ((server : Server) (client : Host) (cap : Cap)
                        (context : ucan/CapabilityContext) a b)
                 (set! root a)
                 (set! anchor (ucan/CapabilityContext-grant!
                               context ucan/DELEGATE a b "/persist" (+ (current-time-seconds) 600)))
                 (cap.add-root! a)
                 (cap.add-input-anchor! anchor)
                 (cap.add-output-anchor! anchor)
                 (set! saved (cap.grant! ucan/INVOKE a a "/persist" (+ (current-time-seconds) 600)))))
             (with-server home
               (lambda ((server : Server))
                 (using (cap (server.capabilities) : Cap)
                   (check (and (member root (cap.roots)) #t) => #t)
                   (check (has-token? (cap.input-anchors) anchor) => #t)
                   (check (has-token? (cap.output-anchors) anchor) => #t)
                   (check (has-token? (cap.list-tokens) saved) => #t)
                   (check (valid? cap saved) => #t))))))))

      (test-case "service stop and restart preserve borrowed resources"
        (with-home
         (lambda (home)
           (with-server home
             (lambda ((server : Server))
               (using (cap (server.capabilities) : Cap)
                 (let (principals (cap.principals))
                   (check-exception (Closer cap) interface-cast-error?)
                   ;; A :void annotation does not discard unspecified backend
                   ;; values. The facade must never return its storage caches.
                   (check-eq? (cap.add-root! (car principals)) (void))
                   (check-eq? (cap.remove-root! (car principals)) (void))
                   (using (token (cap.grant! ucan/DELEGATE (car principals) "*" "/test"
                                            (+ (current-time-seconds) 600))
                                 : ucan/Token)
                     (check-eq? (cap.add-input-anchor! token) (void))
                     (check-eq? (cap.remove-input-anchor! token) (void))
                     (check-eq? (cap.add-output-anchor! token) (void))
                     (check-eq? (cap.remove-output-anchor! token) (void)))
                   (check (server.stop! actor:/sys/cap) => #t)
                   (check (cap.principals) => principals)
                   (server.start! actor:/sys/cap)
                   (with-client server
                     (lambda ((remote : Cap))
                       (check (remote.principals) => principals))))))))))

      (test-case "network admission does not authorize capability administration"
        (with-home
         (lambda (home)
           (with-remote-client home
             (lambda ((server : Server) (client : Host) (cap : Cap)
                      (context : ucan/CapabilityContext) a b)
               (check (ping-actor (Handle b actor:/sys/cap)) => 'OK)
               ;; Host authorization may drop a rejected request without a reply.
               (using (denied (new-cap-client (Handle b actor:/sys/cap) timeout: 1) : Cap)
                 (check-exception (denied.roots) (lambda (e) (or (ActorError? e) (Timeout? e))))
                 (check-exception (denied.add-root! a) (lambda (e) (or (ActorError? e) (Timeout? e)))))
               (using (local (server.capabilities) : Cap)
                 (check (and (member a (local.roots)) #t) => #f)))
             authorized: #f))))

      (test-case "worker reply failure does not stop the controller"
        (with-home
         (lambda (home)
           (with-server home
             (lambda ((server : Server))
               (with-client server
                 (lambda ((cap : Cap))
                   (let (peer (server.service actor:/sys/cap))
                     (-> peer (!Roots) proto:/sys/cap)
                     (await-condition
                      (lambda ()
                        (using (status (control-status peer) : CapStatus)
                          (fxzero? status.active))))
                     (check (ping-actor peer) => 'OK)
                     (check (cap.principals) ? pair?)))))))))

      (test-case "bounded workers keep control responsive and drain before shutdown"
        (with-home
         (lambda (home)
           (let ((entered (make-completion)) (release (make-completion)))
             (using (server
                     (new-server home passphrase logger-on-error: void
                       system:
                       [(cons actor:/sys/cap
                          (lambda (_)
                            (using (owner (current-server) : Server)
                              (let ((cap (Cap (held-cap backend: (owner.capabilities)
                                                       entered: entered release: release)))
                                    (directory (current-directory)))
                                (ActorParams name: actor:/sys/cap
                                  run: (lambda (ready)
                                         (cap-thread ready cap (CapConfig max-requests: 1) directory)))))))])
                     : Server)
               (unwind-protect
                 (with-client server
                   (lambda ((cap : Cap))
                     (let* ((peer (server.service actor:/sys/cap))
                            (query (spawn/name 'held-cap-query (lambda () (cap.roots)))))
                       (unwind-protect
                         (begin
                           (await-condition (cut completion-ready? entered))
                           (check (ping-actor peer) => 'OK)
                           (using (status (control-status peer) : CapStatus)
                             (check status.active => 1))
                           (check-exception (cap.principals) ActorError?)
                           (let (stop (spawn/name 'stop-cap (lambda () (server.stop! actor:/sys/cap))))
                             (unwind-protect
                               (using ((host (server.host) : Host)
                                       (supervisor (host.supervisor) : Supervisor))
                                 (await-condition
                                  (lambda ()
                                    (using (child (supervisor.lookup actor:/sys/cap) : ChildStatus)
                                      (eq? child.state 'stopping))))
                                 (check (thread-dead? stop) => #f)
                                 (completion-post! release (void))
                                 (check (thread-join!/error query) ? list?)
                                 (check (thread-join!/error stop) => #t))
                               (unless (completion-ready? release)
                                 (completion-post! release (void)))
                               (thread-join!/error stop)))
                           (using (local (server.capabilities) : Cap)
                             (check (local.principals) ? pair?)))
                         (unless (completion-ready? release)
                           (completion-post! release (void)))
                         (thread-join!/error query)))))
                 (unless (completion-ready? release)
                   (completion-post! release (void)))
                 (server.close))))))))))
 (else (export)))
