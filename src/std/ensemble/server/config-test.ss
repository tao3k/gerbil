;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Server configuration persistence and serialization boundaries
(import :std/test
        :std/error
        :std/interface
        :std/format
        :std/io/tempfile
        (only-in :std/misc/ports read-all-as-string)
        :std/serde/interface
        :std/serde/deserialize
        :std/time/time
        :std/time/timeout
        :std/actor/message
        :std/net/address
        :std/ensemble/host/config
        :std/ensemble/network/config
        (only-in :std/ensemble/host/addrbook/interface AddressBookLimits)
        (only-in :std/ensemble/host/resolver/interface ResolverConfig)
        (only-in :std/ensemble/host/publisher/interface PublisherConfig)
        (only-in :std/ensemble/host/supervisor/interface SupervisorConfig)
        :std/ensemble/ucan/did
        (only-in :std/ensemble/client/config client-directory)
        :std/ensemble/server/config)
(export config-test)

(defclass BrokenConfig () final: #t)

(implement ObjectWriter BrokenConfig
  (write (lambda (self (writer : BufferedWriter) ctx)
           (writer.write-u8 40)
           (raise 'serializer-failure))))

(def test-identity
  (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 1)))

(def (with-config-directory (proc : :procedure))
  => :void
  (call-with-temporary-directory "gerbil-server-config-"
    (lambda (root)
      (let (home (server-directory "test.example" root: root))
        (create-server-directory! (string-append home "/"))
        (parameterize ((current-server-directory home))
          (proc home)))
      root))
  (void))

(def config-test
  (test-suite "Server configuration"
    (test-case "XDG separates server and client homes and an explicit root takes precedence"
      (let (original (getenv "XDG_DATA_HOME" #f))
        (unwind-protect!
          (begin
            (setenv "XDG_DATA_HOME" "/data")
            (check (server-directory "site") => "/data/gerbil/ensemble/servers/site")
            (check (client-directory "site") => "/data/gerbil/ensemble/clients/site")
            (check (server-directory "site" root: "/explicit") => "/explicit/ensemble/site")
            (check (client-directory "site" root: "/explicit") => "/explicit/ensemble/site")
            (for-each
             (lambda (value)
               (if value (setenv "XDG_DATA_HOME" value) (setenv "XDG_DATA_HOME"))
               (cond-expand
                 (linux
                  (check (server-directory "site") => (path-expand "~/.local/share/gerbil/ensemble/servers/site"))
                  (check (client-directory "site") => (path-expand "~/.local/share/gerbil/ensemble/clients/site")))
                 (else
                  (check (server-directory "site") => (path-expand "ensemble/site" (gerbil-path)))
                  (check (client-directory "site") => (path-expand "ensemble/site" (gerbil-path))))))
             [#f "" "relative"]))
          (if original (setenv "XDG_DATA_HOME" original) (setenv "XDG_DATA_HOME")))))
    (test-case "network endpoints and actor destinations survive configuration round trips"
      (with-config-directory
       (lambda (home)
         (let ((address (InetAddress localhost4 19000))
               (peer (Handle test-identity "/ensemble/resolver/v0")))
           (write-server-config! home
             (ServerConfig name: "test.example" identity: test-identity
                           listen: [address] announce: [address]
                           aliases: ["alias.example"] upstreams: [peer] registries: [peer]))
           (using (config (read-server-config home) : ServerConfig)
             (check config.listen => [address])
             (check config.announce => [address])
             (check config.aliases => ["alias.example"])
             (check config.upstreams => [peer])
             (check config.registries => [peer]))))))

    (test-case "DNS server names have no label or total-name length limit"
      (for-each
       (lambda (name)
         (check (server-name? name) => #t)
         (using (config (ServerConfig name: name identity: test-identity) : ServerConfig)
           (check config.name => name)))
       ["localhost" "0" "Node-42.example" "xn--bcher-kva.example"
        (make-string 128 #\a)
        (string-join (make-list 6 (make-string 60 #\a)) ".")])
      (for-each
       (lambda (name)
         (check (server-name? name) => #f)
         (check-exception (server-directory name) ContractViolation?))
       '("bad name" "host_name" "-host.example" "host-.example"
         "host..example" ".host" "host." "host:1234" "host\n"))
      (check-exception (server-name? #f) ContractViolation?)
      (check (service-directory "http_admin" "/tmp/server")
             => "/tmp/server/svc/http_admin")
      (for-each
       (lambda (name)
         (check-exception (service-directory name "/tmp/server") ContractViolation?))
       '("" "/" "." ".." "../escape" "/a/../escape" "/a/./b"
         "/a//b" "//a" "/a/" "/a/config/b")))
    (test-case "packaged execution configuration follows a relocated Server home"
      (with-config-directory
       (lambda (home)
         (def name "site/web")
         (create-execution-directory! name)
         (let (asset (path-expand "asset" (execution-directory name)))
           (call-with-output-file asset (lambda (out) (display "site" out)))
           (write-execution-config! name '("port" 8080))
           (create-execution-directory! name)
           (write-execution-config! name '("port" 9000) home)
           (check (execution-config-path name) => (path-expand "exec/site/web/config" home))
           (check (call-with-input-file asset read-line) => "site"))
         (let (moved (string-append home "-moved"))
           (rename-file home moved)
           (check (read-execution-config name moved) => '("port" 9000))
           (check (file-exists? (path-expand "asset" (execution-directory name moved))) => #t))
         (for-each
          (lambda (bad) (check-exception (execution-directory bad home) ContractViolation?))
          '("" "/site" "site/" "site//web" ".." "site/../web" "site/config" "site/replicas/0")))))

    (test-case "service directories preserve parent and child configurations and state"
      (with-config-directory
       (lambda (home)
         (let (names '("/ensemble" "/ensemble/resolver/v0" "/%2Fensemble" "/.hidden"))
           (for-each
            (lambda (name)
              (write-service-config! name (ServerConfig name: "test.example" identity: test-identity))
              (check (file-type (service-directory name home)) => 'directory))
            names)
           (check (service-directory "/ensemble/resolver/v0" home)
                  => (path-expand "svc/ensemble/resolver/v0" home))
           (check (service-directory "ensemble/resolver/v0" home)
                  => (service-directory "/ensemble/resolver/v0" home))
           (using (config (read-service-config "ensemble/resolver/v0") : ServerConfig)
             (check config.name => "test.example"))
           (call-with-output-file (path-expand "svc/ensemble/state" home)
             (lambda (port) (display "service state" port)))
           (create-directory* (path-expand "svc/empty" home))
           (check (list-service-configs) => (list-sort string<? names))
           (remove-service-config! "/ensemble")
           (check (file-exists? (path-expand "svc/ensemble/state" home)) => #t)
           (using (config (read-service-config "/ensemble/resolver/v0") : ServerConfig)
             (check config.name => "test.example"))
           (check (list-service-configs)
                  => (list-sort string<? (cdr names)))))))
    (test-case "service utilities accept ambient and explicit Server homes"
      (with-config-directory
       (lambda (home)
         (let (config (ServerConfig name: "test.example" identity: test-identity))
           (check (current-server-directory) => home)
           (check (server-config-path) => (path-expand "config" home))
           (check (server-keystore-path) => (path-expand "keys" home))
           (check (server-capability-db-path) => (path-expand "cap/db" home))
           (check (server-address-book-path) => (path-expand "addr/db" home))
           (check (service-directory "/ensemble/resolver/v0")
                  => (service-directory "/ensemble/resolver/v0" home))
           (check (service-config-path "/ensemble/resolver/v0")
                  => (path-expand "config" (service-directory "/ensemble/resolver/v0")))
           (create-service-directory! "/ensemble/resolver/v0")
           (check (file-type (service-directory "/ensemble/resolver/v0")) => 'directory)
           (check (file-exists? (service-config-path "/ensemble/resolver/v0")) => #f)
           (write-service-config! "/ensemble/resolver/v0" config)
           (parameterize ((current-server-directory #f))
             (check-exception (service-directory "/ensemble/resolver/v0") ContractViolation?)
             (check-exception (read-service-config "/ensemble/resolver/v0") ContractViolation?)
             (check (service-directory "/ensemble/resolver/v0" home)
                    => (path-expand "svc/ensemble/resolver/v0" home))
             (check (server-config-path home) => (path-expand "config" home))
             (check (service-config-path "/ensemble/resolver/v0" home)
                    => (path-expand "svc/ensemble/resolver/v0/config" home))
             (write-service-config! "/ensemble/resolver/v0" config home)
             (create-service-directory! "/ensemble/resolver/v0" home)
             (using (copy (read-service-config "/ensemble/resolver/v0" home) : ServerConfig)
               (check copy.name => "test.example"))
             (check (list-service-configs home) => '("/ensemble/resolver/v0"))
             (remove-service-config! "/ensemble/resolver/v0" home))
           (check (current-server-directory) => home)
           (check (list-service-configs) => [])))))
    (test-case "component configuration and nested limits round-trip"
      (with-config-directory
       (lambda (home)
         (let (config
               (ServerConfig
                name: "test.example" identity: test-identity
                host-config:
                (HostConfig address-book-path: "addr/db" message-ttl: 120
                            network-config: (NetworkConfig handshake-timeout: 17
                                             stream-input-timeout: (IOTimeout 3.5)
                                             stream-output-timeout: (IOTimeout (InexactTime 12345.0)))
                            network-limits: (NetworkLimits
                                             connection-limits: (ConnectionLimits
                                                                  stream-limits: (StreamLimits recv-window: 65536)))
                            supervisor-config: (SupervisorConfig shutdown-order: 'dependency)
                            resolver-config: (ResolverConfig address-book-limits: (AddressBookLimits maximum-aliases: 12))
                            publisher-config: (PublisherConfig publication-interval: 900))))
           (write-server-config! home config)
           (using (copy (read-server-config home) : ServerConfig)
             (check copy.host-config.message-ttl => 120)
             (check copy.host-config.network-config.handshake-timeout => 17)
             (check copy.host-config.network-config.stream-input-timeout.t => 3.5)
             (check (InexactTime-time copy.host-config.network-config.stream-output-timeout.t) => 12345.0)
             (check copy.host-config.network-limits.connection-limits.stream-limits.recv-window => 65536)
             (check copy.host-config.supervisor-config.shutdown-order => 'dependency)
             (check copy.host-config.resolver-config.address-book-limits.maximum-aliases => 12)
             (check copy.host-config.publisher-config.publication-interval => 900)))
         (write-server-config! home (ServerConfig name: "test.example" identity: test-identity
                                     host-config: (HostConfig resolver-config: #f publisher-config: #f)))
         (using (copy (read-server-config home) : ServerConfig)
           (check copy.host-config.resolver-config => #f)
           (check copy.host-config.publisher-config => #f)))))
    (test-case "stored paths stay portable while loaded paths resolve against the Server home"
      (with-config-directory
       (lambda (home)
         (write-server-config! home (ServerConfig name: "test.example" identity: test-identity))
         (using (loaded (read-server-config home) : ServerConfig)
           (check loaded.host-config.address-book-path => (path-expand "addr/db" home))
           (write-server-config! home loaded)
           (check loaded.host-config.address-book-path => (path-expand "addr/db" home)))
         (using (stored (read-object-from-string
                          (call-with-input-file (server-config-path home) read-all-as-string))
                         : ServerConfig)
           (check stored.host-config.address-book-path => "addr/db"))
         (parameterize ((current-directory (path-directory home)))
           (using (loaded (read-server-config home) : ServerConfig)
             (check loaded.host-config.address-book-path => (path-expand "addr/db" home))))
         (let (moved (path-expand "moved.example" (path-directory home)))
           (rename-file home moved)
           (using (loaded (read-server-config moved) : ServerConfig)
             (check loaded.host-config.address-book-path => (path-expand "addr/db" moved)))
           (for-each
            (lambda (path)
              (write-server-config! moved
                (ServerConfig name: "test.example" identity: test-identity
                              host-config: (HostConfig address-book-path: path)))
              (using (loaded (read-server-config moved) : ServerConfig)
                (check loaded.host-config.address-book-path => path)))
            '(":memory:" "/tmp/external-server-addresses.db"))))))
    (test-case "every component configuration validates deserialized slots"
      (with-config-directory
       (lambda (home)
         (for-each
          (lambda (entry)
            (let ((config (car entry)) (slot (cadr entry)) (bad (caddr entry)))
              (slot-set! config slot bad)
              (write-service-config! "invalid" config)
              (check-exception (read-service-config "invalid") ContractViolation?)))
          (list (list (HostConfig) 'message-ttl "invalid")
                (list (NetworkConfig) 'handshake-timeout 0)
                (list (NetworkLimits) 'pending-connections -1)
                (list (ConnectionLimits) 'pending-streams -1)
                (list (StreamLimits) 'recv-window 3)
                (list (SupervisorConfig) 'shutdown-order 'invalid)
                (list (ResolverConfig) 'rpc-timeout "invalid")
                (list (AddressBookLimits) 'maximum-aliases 0)
                (list (PublisherConfig) 'publication-interval "invalid"))))))
    (test-case "portable paths and exclusive home creation"
      (with-config-directory
       (lambda (home)
         (check (file-type (path-expand "svc" home)) => 'directory)
         (check (file-type (path-expand "cap" home)) => 'directory)
         (check (file-type (path-expand "addr" home)) => 'directory)
         (check (server-keystore-path home) => (path-expand "keys" home))
         (check (server-capability-db-path home) => (path-expand "cap/db" home))
         (check (server-address-book-path home) => (path-expand "addr/db" home))
         (check-exception (create-server-directory! home) file-exists-exception?)))
      (for-each
       (lambda (name)
         (check-exception (server-directory name) ContractViolation?))
       '("" "." ".." "../escape" "/absolute" "nested/name")))
    (test-case "configuration objects round-trip through the format reader"
      (with-config-directory
       (lambda (home)
         (write-server-config! home (ServerConfig name: "test.example" identity: test-identity))
         (using (config (read-server-config home) : ServerConfig)
           (check config.name => "test.example")
           (check config.identity => test-identity))
         (write-service-config! "listener" (ServerConfig name: "first" identity: test-identity))
         (using (config (read-service-config "listener") : ServerConfig)
           (check config.name => "first"))
         (check (list-service-configs) => '("/listener"))
         (remove-service-config! "listener")
         (check (list-service-configs) => []))))
    (test-case "untaint validates persisted object slots"
      (with-config-directory
       (lambda (home)
         (let (bad (ServerConfig name: "first" identity: test-identity))
           (slot-set! bad 'name "bad name")
           (write-service-config! "bad" bad)
           (check-exception (read-service-config "bad") ContractViolation?))
         (let (bad (ServerConfig name: "test.example" identity: test-identity))
           (slot-set! bad 'identity "not a DID")
           (write-server-config! home bad)
           (check-exception (read-server-config home) ContractViolation?)))))
    (test-case "failed serialization preserves the previous configuration and releases the lock"
      (with-config-directory
       (lambda (home)
         (write-service-config! "listener" (ServerConfig name: "first" identity: test-identity))
         (check-exception
          (write-service-config! "listener" (BrokenConfig))
          (lambda (e) (eq? e 'serializer-failure)))
         (using (config (read-service-config "listener") : ServerConfig)
           (check config.name => "first"))
         (write-service-config! "listener" (ServerConfig name: "second" identity: test-identity))
         (using (config (read-service-config "listener") : ServerConfig)
           (check config.name => "second"))
         (check (list-service-configs) => '("/listener")))))))
