;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Offline provisioning and administration through existing component APIs
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/io/tempfile
          :std/ensemble/keystore
          :std/ensemble/ucan/interface
          :std/ensemble/ucan/did
          :std/net/address
          (only-in :std/ensemble/host/interface
                   Resolver
                   Resolver-add-host!
                   Resolver-lookup-hosts
                   Resolver-lookup-addresses)
          :std/ensemble/server/util)
  (export util-test)

  (def test-passphrase #u8(11 22 33 44))

  (def test-peer
    (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 2)))

  (def (with-provisioned-server (proc : :procedure))
    => :void
    (call-with-temporary-directory "gerbil-server-util-"
      (lambda (root)
        (let* ((home (server-directory "test.example" root: root))
               (config (create-server! "test.example" test-passphrase directory: home)))
          (proc home config))
        root))
    (void))

  (def util-test
    (test-suite "Server offline utilities"
      (test-case "provisioning persists identity and storage without overwriting an existing server"
        (with-provisioned-server
         (lambda (home (config : ServerConfig))
           (check config.name => "test.example")
           (check (canonical-did? config.identity) => #t)
           (check config.host-config.address-book-path => (server-address-book-path home))
           (check (file-type (server-keystore-path home)) => 'directory)
           (check (file-type (server-capability-db-path home)) => 'regular)
           (check (file-type (server-address-book-path home)) => 'regular)
           (check (call-with-server-keystore home test-passphrase
                    (lambda ((keys : Keystore)) (keys.list-keys)))
                  => [config.identity])
           (check-exception
            (create-server! "test.example" test-passphrase directory: home)
            file-exists-exception?)
           (using (loaded (read-server-config home) : ServerConfig)
             (check loaded.identity => config.identity)))))
      (test-case "key and capability mutations persist across scoped opens"
        (with-provisioned-server
         (lambda (home config)
           (let (did (call-with-server-keystore home test-passphrase
                       (lambda ((keys : Keystore)) (keys.generate-key!))))
             (check (call-with-server-keystore home test-passphrase
                      (lambda ((keys : Keystore))
                        (and (member did (keys.list-keys)) #t)))
                    => #t))
           (call-with-server-capabilities home test-passphrase
             (lambda ((context : CapabilityContext)) (context.add-root! test-peer)))
           (check (call-with-server-capabilities home test-passphrase
                    (lambda ((context : CapabilityContext))
                      (and (member test-peer (context.roots)) #t)))
                  => #t))))
      (test-case "address administration exposes plain values and closes borrowed facades after errors"
        (with-provisioned-server
         (lambda (home config)
           (let ((address (UnixAddress "/tmp/server-peer.sock")) (saved #f))
             (call-with-server-address-book home
               (lambda ((resolver : Resolver))
                 (resolver.add-host! test-peer [address] aliases: '("peer.example"))))
             (check (call-with-server-address-book home
                      (lambda ((resolver : Resolver)) (resolver.lookup-hosts "peer.example")))
                    => [test-peer])
             (check-exception
              (call-with-server-address-book home
                (lambda ((resolver : Resolver))
                  (set! saved resolver)
                  (check (resolver.lookup-addresses test-peer) => [address])
                  (raise 'callback-failure)))
              (lambda (e) (eq? e 'callback-failure)))
             (using (resolver saved : Resolver)
               (check-exception (resolver.lookup-hosts "peer.example") Closed?))
             (call-with-server-address-book home
               (lambda ((resolver : Resolver)) (resolver.add-host! test-peer [])))
             (check (call-with-server-address-book home
                      (lambda ((resolver : Resolver)) (resolver.lookup-hosts "peer.example")))
                    => [])))))
      (test-case "address administration honors the configured relative path"
        (with-provisioned-server
         (lambda (home (config : ServerConfig))
           (rename-file (server-address-book-path home) (path-expand "addr/custom.db" home))
           (set! config.host-config.address-book-path "addr/custom.db")
           (write-server-config! home config)
           (let (address (DNSAddress "peer.example" 443))
             (call-with-server-address-book home
               (lambda ((resolver : Resolver))
                 (resolver.add-host! test-peer [address] aliases: '("peer.example"))))
             (check (call-with-server-address-book home
                      (lambda ((resolver : Resolver)) (resolver.lookup-addresses test-peer)))
                    => [address]))
           (check (file-exists? (server-address-book-path home)) => #f))))
      (test-case "a relocated server retains identity and usable stores"
        (with-provisioned-server
         (lambda (home (config : ServerConfig))
           (let (moved (path-expand "shipped" (path-directory home)))
             (rename-file home moved)
             (using (loaded (read-server-config moved) : ServerConfig)
               (check loaded.name => config.name)
               (check loaded.identity => config.identity)
               (check loaded.host-config.address-book-path => (server-address-book-path moved)))
             (check (call-with-server-keystore moved test-passphrase
                      (lambda ((keys : Keystore)) (keys.list-keys)))
                    => [config.identity])
             (check (call-with-server-address-book moved
                      (lambda ((resolver : Resolver)) (resolver.lookup-hosts "missing")))
                    => [])))))
      (test-case "missing stores and mismatched identity are never silently recreated"
        (with-provisioned-server
         (lambda (home (config : ServerConfig))
           (delete-file (server-capability-db-path home))
           (check-exception
            (call-with-server-capabilities home test-passphrase void)
            ContractViolation?)
           (check (file-exists? (server-capability-db-path home)) => #f)
           (delete-file (server-address-book-path home))
           (check-exception
            (call-with-server-address-book home void)
            ContractViolation?)
           (check (file-exists? (server-address-book-path home)) => #f)
           (write-server-config! home (ServerConfig name: config.name identity: test-peer))
           (check-exception
            (call-with-server-keystore home test-passphrase void)
            ContractViolation?)
           (write-server-config! home config)
           (check (call-with-server-keystore home test-passphrase
                    (lambda ((keys : Keystore)) (keys.list-keys)))
                  => [config.identity])))))))
 (else
  (begin)))
