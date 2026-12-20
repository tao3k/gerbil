;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Remote resolver administration, discovery, and owned lookup lifetime
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/actor
          :std/format
          :std/interface
          :std/io/tempfile
          :std/net/address
          :std/sync/completion
          :std/sync/threads
          :std/time/time
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          :std/ensemble/host/api
          (prefix-in :std/ensemble/host/resolver/interface discovery/)
          (prefix-in :std/ensemble/host/resolver/proto discovery/)
          (only-in ./resolver/proto !LookupAddresses)
          ./resolver)
  (export resolver-test)

  (def (await-condition (predicate : :procedure))
    => :void
    (let (deadline (+ (current-time-seconds) 5))
      (let loop ()
        (unless (predicate)
          (when (> (current-time-seconds) deadline)
            (error "test condition timed out"))
          (thread-sleep! .01)
          (loop)))))

  (defcall-actor (resolver-status (peer : Peer))
    (->> peer (!Status) proto:/actor/control))

  (def (call-with-resolver-hosts (directory : :string)
                                 (proc      : :procedure)
                                 discovery: (discovery? : :boolean := #t)
                                 path: (path : :string := ":memory:"))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using ((ca (open-capability-context ":memory:" store) : ucan/CapabilityContext)
                (cb (open-capability-context ":memory:" store) : ucan/CapabilityContext))
          (unwind-protect
            (let ((a (store.generate-key!)) (b (store.generate-key!)) (c (store.generate-key!))
                  (expire (+ (current-time-seconds) 7200))
                  (backend (and discovery? (discovery/ResolverConfig rpc-timeout: 5 maximum-query-duration: 6))))
              (ucan/CapabilityContext-add-root! ca a)
              (ucan/CapabilityContext-add-root! cb b)
              (for-each
               (lambda (protocol)
                 (ucan/CapabilityContext-add-input-anchor!
                  cb (ucan/CapabilityContext-grant! ca ucan/DELEGATE a b protocol expire)))
               ["/network" "/ensemble/actor" proto:/sys/resolver proto:/actor/control])
              (for-each
               (lambda (protocol)
                 (ucan/CapabilityContext-add-input-anchor!
                  ca (ucan/CapabilityContext-grant! cb ucan/DELEGATE b a protocol expire)))
               ["/network" "/ensemble/actor" discovery/proto:/ensemble/resolver])
              (using (server (new-host b cb
                              config: (normalize-host-config
                                       (HostConfig address-book-path: path memory-budget: (expt 2 28))
                                       max-connections: 8 max-streams: 16)
                              resolver-config: backend listen: [(InetAddress localhost4 0)])
                             : Host)
                (unwind-protect
                  (using (client (new-host a ca
                                  config: (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                                           max-connections: 8 max-streams: 16)
                                  resolver-config: backend listen: [(InetAddress localhost4 0)])
                                 : Host)
                    (unwind-protect
                      (using ((resolver (client.resolver) : Resolver)
                              (control (server.network-control) : NetworkControl)
                              (supervisor (server.supervisor) : Supervisor))
                        (resolver.add-host! b (control.listening))
                        (supervisor.start!
                         (new-resolver-params (ResolverConfig max-lookups: 1)
                                              directory: directory))
                        (thread-join!/error
                         (spawn/name 'resolver-test-client
                           (lambda ()
                             (call-with-host client
                               (lambda ()
                                 (register-actor!)
                                 (proc client server (new-resolver-client (Handle b actor:/sys/resolver))
                                       a b c)))))))
                      (client.close)))
                  (server.close))))
            (ucan/CapabilityContext-close ca)
            (ucan/CapabilityContext-close cb)))
        (store.close)))
    (void))

  ;; A real remote upstream whose first answer is held by the test. This tests
  ;; the full Host discovery path without altering service implementation state.
  (def (held-upstream-thread (ready   : Completion)
                             (entered : Completion)
                             (release : Completion))
    => :void
    (completion-post! ready (register-actor! "/test/resolver/v0"))
    (let/cc done
      (while #t
        (<- protocol: discovery/proto:/ensemble/resolver
            ((discovery/!ResolveHost query-id: id)
             (unless (completion-ready? entered)
               (completion-post! entered (void)))
             (completion-wait! release)
             (--> (!OK (discovery/!ResolveResult query-id: id
                         status: discovery/resolver-result-not-found registrations: []))))
            protocol: proto:/actor/control
            ,(@ping)
            ,(@shutdown (done (void)))))))

  (def (call-with-held-upstream (client   : Host)
                                (resolver : Resolver)
                                (proc     : :procedure))
    => :void
    (let* ((ready (make-completion))
           (entered (make-completion))
           (release (make-completion))
           (worker (spawn/name 'held-upstream held-upstream-thread ready entered release)))
      (unwind-protect
        (begin
          (await-condition (cut completion-ready? ready))
          (using ((upstream (completion-wait! ready) : Handle)
                  (control (client.network-control) : NetworkControl))
            (resolver.add-host! upstream.host (control.listening))
            (resolver.add-upstream! upstream)
            (proc entered release)))
        (unless (completion-ready? release)
          (completion-post! release (void)))
        (shutdown-actor (LocalActor worker))
        (thread-join!/error worker)))
    (void))

  (def resolver-test
    (test-suite "Resolver administration service"
      (test-case "configuration is readable and lookup capacity must be positive"
        (using (config (read-object-from-string (format "%s" (ResolverConfig max-lookups: 3)))
                       : ResolverConfig)
          (check config.max-lookups => 3))
        (check-exception (ResolverConfig max-lookups: 0) ContractViolation?)
        (check-exception (ResolverConfig max-lookups: -1) ContractViolation?)
        (check-exception (ResolverConfig max-lookups: .5) ContractViolation?))

      (test-case "remote static replacement, aliases, clearing, and discovery disabled"
        (call-with-temporary-directory "resolver-service-"
          (lambda (dir)
            (call-with-resolver-hosts dir
              (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                (let ((address (DNSAddress "service.example" 8443))
                      (replacement (DNSAddress "new.example" 8443))
                      (peer (Handle b actor:/sys/resolver)))
                  (check (resolver.lookup-addresses c) => [])
                  (resolver.add-host! c [address] aliases: ["service"])
                  (check (resolver.lookup-addresses c) => [address])
                  (check (resolver.lookup-hosts "service") => [c])
                  (resolver.add-host! a [address] aliases: ["service"])
                  (check (list-sort string<? (resolver.lookup-hosts "service"))
                         => (list-sort string<? [a c]))
                  (check (length (resolver.lookup-hosts "service" limit: 1)) => 1)
                  (resolver.add-host! c [replacement] aliases: ["replacement"])
                  (check (resolver.lookup-hosts "service") => [a])
                  (check (resolver.lookup-hosts "replacement") => [c])
                  (check-exception (resolver.lookup-hosts "replacement" limit: 0) ActorError?)
                  (check-exception (resolver.lookup-addresses "invalid DID") ActorError?)
                  (check (resolver.lookup-addresses c) => [replacement])
                  (resolver.add-host! c [])
                  (check (resolver.lookup-addresses c) => [])
                  (check (resolver.lookup-hosts "replacement") => [])
                  (check-exception (resolver.add-upstream! (Handle a "/upstream")) ActorError?)
                  (check (resolver.remove-upstream! (Handle a "/upstream")) => #f)
                  (check (resolver.upstreams) => [])
                  (check (ping-actor peer) => 'OK)
                  (using (status (resolver-status peer) : ResolverStatus)
                    (check status.max-lookups => 1)
                    (check status.upstreams => []))))
              discovery: #f))))

      (test-case "upstream admission validates static bootstrap even on duplicate add"
        (call-with-temporary-directory "resolver-service-"
          (lambda (dir)
            (call-with-resolver-hosts dir
              (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                (let ((upstream (Handle a discovery/actor:/ensemble/resolver))
                      (address (InetAddress localhost4 12345)))
                  (check-exception (resolver.add-upstream! upstream) ActorError?)
                  (resolver.add-host! a [address])
                  (check (resolver.add-upstream! upstream) => #t)
                  (check (resolver.add-upstream! upstream) => #f)
                  (check (resolver.upstreams) => [upstream])
                  (resolver.add-host! a [])
                  (check-exception (resolver.add-upstream! upstream) ActorError?)
                  (resolver.add-host! a [address])
                  (check (resolver.remove-upstream! upstream) => #t)
                  (check (resolver.remove-upstream! upstream) => #f)
                  (check (resolver.lookup-addresses a) => [address])))))))

      (test-case "lookups discover remote addresses and aliases through the Host resolver"
        (call-with-temporary-directory "resolver-service-"
          (lambda (dir)
            (call-with-resolver-hosts dir
              (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                (using ((source (client.resolver) : Resolver)
                        (control (client.network-control) : NetworkControl))
                  (let (address (DNSAddress "discovered.example" 8443))
                    (source.add-host! c [address] aliases: ["remote-service"])
                    (resolver.add-host! a (control.listening))
                    (resolver.add-upstream! (Handle a discovery/actor:/ensemble/resolver))
                    (check (resolver.lookup-hosts "remote-service") => [c])
                    (check (resolver.lookup-addresses c) => [address]))))))))

      (test-case "service restart retains upstreams; Host restart retains only static storage"
        (call-with-temporary-directory "resolver-service-"
          (lambda (dir)
            (let ((path (path-expand "addr.db" dir))
                  (saved-host #f)
                  (address (DNSAddress "persistent.example" 8443)))
              (call-with-resolver-hosts dir
                (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                  (set! saved-host a)
                  (resolver.add-host! a [address] aliases: ["saved"])
                  (let (upstream (Handle a discovery/actor:/ensemble/resolver))
                    (resolver.add-upstream! upstream)
                    (using (supervisor (server.supervisor) : Supervisor)
                      (supervisor.restart! actor:/sys/resolver))
                    (check (resolver.upstreams) => [upstream])
                    (check (resolver.lookup-hosts "saved") => [a])))
                path: path)
              (call-with-resolver-hosts dir
                (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                  (check (resolver.lookup-addresses saved-host) => [address])
                  (check (resolver.lookup-hosts "saved") => [saved-host])
                  (check (resolver.upstreams) => []))
                path: path)))))

      (test-case "held discovery leaves administration responsive and capacity is reclaimed"
        (call-with-temporary-directory "resolver-service-"
          (lambda (dir)
            (call-with-resolver-hosts dir
              (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                (call-with-held-upstream client resolver
                  (lambda ((entered : Completion) (release : Completion))
                    (let ((peer (Handle b actor:/sys/resolver))
                          (lookup (spawn/name 'lookup-client
                                    (lambda ()
                                      (register-actor!)
                                      (resolver.lookup-addresses c)))))
                      (unwind-protect
                        (begin
                          (await-condition (cut completion-ready? entered))
                          (using (status (resolver-status peer) : ResolverStatus)
                            (check status.active => 1))
                          (check (ping-actor peer) => 'OK)
                          (check-exception (resolver.lookup-hosts "busy") ActorError?)
                          (resolver.add-host! c [(DNSAddress "while-pending.example" 8443)])
                          (completion-post! release (void))
                          (thread-join!/error lookup)
                          (await-condition
                           (lambda ()
                             (using (status (resolver-status peer) : ResolverStatus)
                               (fxzero? status.active))))
                          (check (resolver.lookup-addresses c) => [(DNSAddress "while-pending.example" 8443)]))
                        (unless (completion-ready? release)
                          (completion-post! release (void)))
                        (thread-join!/error lookup))))))))))

      (test-case "worker reply failure does not stop the controller"
        (call-with-temporary-directory "resolver-service-"
          (lambda (dir)
            (call-with-resolver-hosts dir
              (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                (let (peer (Handle b actor:/sys/resolver))
                  ;; Missing reply continuation forces the subactor to fail after
                  ;; translating the lookup error. Its owner must still reap it.
                  (-> peer (!LookupAddresses host: "invalid DID") proto:/sys/resolver)
                  (await-condition
                   (lambda ()
                     (using (status (resolver-status peer) : ResolverStatus)
                       (fxzero? status.active))))
                  (check (ping-actor peer) => 'OK)
                  (check (resolver.lookup-hosts "missing") => [])))
              discovery: #f))))

      (test-case "shutdown drains a held lookup without closing the borrowed resolver"
        (call-with-temporary-directory "resolver-service-"
          (lambda (dir)
            (call-with-resolver-hosts dir
              (lambda ((client : Host) (server : Host) (resolver : Resolver) a b c)
                (call-with-held-upstream client resolver
                  (lambda ((entered : Completion) (release : Completion))
                    (using (supervisor (server.supervisor) : Supervisor)
                      (let (lookup (spawn/name 'lookup-client
                                     (lambda ()
                                       (register-actor!)
                                       (resolver.lookup-addresses c))))
                        (unwind-protect
                          (begin
                            (await-condition (cut completion-ready? entered))
                            (let (stop (spawn/name 'stop-resolver
                                         (lambda () (supervisor.stop! actor:/sys/resolver))))
                              (unwind-protect
                                (begin
                                  (await-condition
                                   (lambda ()
                                     (using (status (supervisor.lookup actor:/sys/resolver) : ChildStatus)
                                       (eq? status.state 'stopping))))
                                  (check (thread-dead? stop) => #f)
                                  (completion-post! release (void))
                                  (check (thread-join!/error lookup) => [])
                                  (check (thread-join!/error stop) => #t))
                                (unless (completion-ready? release)
                                  (completion-post! release (void)))
                                (thread-join!/error stop)))
                            (using (borrowed (server.resolver) : Resolver)
                              (borrowed.add-host! c [(DNSAddress "after-stop.example" 8443)])
                              (check (borrowed.lookup-addresses c) => [(DNSAddress "after-stop.example" 8443)])))
                          (unless (completion-ready? release)
                            (completion-post! release (void)))
                          (thread-join!/error lookup))))))))))))))
 (else (export)))
