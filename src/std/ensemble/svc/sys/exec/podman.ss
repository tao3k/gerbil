;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Local rootless or rootful Podman as configured by the Server operator.
(import :std/error
        :std/ensemble/address
        :std/encoding/json
        :std/iter
        :std/list/list-builder
        (only-in :std/list/list delete-duplicates/hash)
        :std/net/address/parser
        (only-in :std/net/address/resolver resolve->host)
        :std/net/address/types
        (only-in :std/net/netip ip-loopback? ip-unspecified?)
        :std/os/process
        (only-in :std/string/path path-absolute?)
        (only-in :std/misc/process invoke)
        ./interface
        ./bootstrap)
(export check-podman! start-container! start-subserver-container! podman-volume subserver-port-mapping?)

(def (check-podman! (config : ExecConfig))
  => :void
  (when config.podman
    (cond-expand
      (linux
       (unless (path-absolute? config.podman)
         (raise-bad-argument ExecConfig "absolute path to the Podman executable" config.podman))
       (when config.registry
         (let* ((parts (string-split config.registry #\/)) (host (car parts)))
           (unless (and (or (equal? host "localhost") (string-index host #\.) (string-index host #\:))
                        (not (string-suffix? ":" host))
                        (not (ormap (cut member <> ["" "." ".."]) parts)))
             (raise-bad-argument ExecConfig "fully qualified registry host and optional namespace" config.registry))))
       (invoke config.podman ["--remote=false" "info" "--format" "{{.Host.OCIRuntime.Name}}"]
               stdout-redirection: #t))
      (else (raise-context-error ExecConfig "Podman execution requires Linux"))))
  (void))

(def (container-image (config : ExecConfig) (spec : ExecContainer))
  => :string
  ;; Resolve local images to an immutable ID before create. Even a missing
  ;; image or a short-name alias must never cause an implicit registry pull.
  (let (ref spec.image)
    (when (or (string-empty? ref) (string-prefix? "-" ref)
              (ormap (lambda (part) (member part ["" "." ".."])) (string-split ref #\/)))
      (raise-bad-argument ExecContainer "image name or ID" ref))
    (when spec.pull
      (unless config.registry (raise-context-error Exec.execute "no Podman registry configured"))
      (set! ref (string-append config.registry "/" ref))
      (invoke config.podman ["--remote=false" "pull" "--quiet" "--" (string-append "docker://" ref)]
              stdout-redirection: #t))
    (: (invoke config.podman ["--remote=false" "image" "inspect" "--format" "{{.Id}}" "--" ref]
               stdout-redirection: #t coprocess: read-line)
       :string)))

(def (container-env (entry : :string))
  => :string
  (unless (alet (pos (string-index entry #\=)) (fxpositive? pos))
    (raise-bad-argument Exec.execute "container environment requires NAME=value"))
  (string-append "--env=" entry))

(def (podman-volume (source : :string)
                    (target : :string)
                    (mode   : :string))
  => :string
  (when (string-index source #\:)
    (raise-bad-argument Exec.execute "colon in Podman volume source" source))
  (string-append "--volume=" source ":" target ":" mode))

(def (subserver-port-mapping? (program : ExecSubserver)
                              (mapping : ExecPort))
  => :boolean
  (and (eq? mapping.protocol 'tcp) (fx= mapping.container-port (subserver-port program))))

(def (start-subserver-container! (config   : ExecConfig)
                                 (params   : ExecParams)
                                 (program  : ExecSubserver)
                                 (endpoint : rendezvous)
                                 (mounts   : :list)
                                 (on-ports : :procedure)
                                 (announce : :list))
  => Process
  (using ((container (struct-copy (: program.container ExecContainer)) : ExecContainer)
          (launch (struct-copy params) : ExecParams))
    (let ((ports (or container.ports []))
          (defaults (subserver-announcements program)))
      (cond
       ((not (ormap (cut subserver-port-mapping? program <>) ports))
        (set! container.ports (cons (ExecPort container-port: (subserver-port program) announce: defaults) ports)))
       (defaults
        (set! container.ports
          (map (lambda ((port : ExecPort))
                 (if (and (not port.announce) (subserver-port-mapping? program port))
                   (using (copy (struct-copy port) : ExecPort)
                     (set! copy.announce defaults)
                     copy)
                   port))
               ports)))))
    (set! container.entrypoint (or container.entrypoint "gxrun"))
    (set! launch.arguments ["std/ensemble/server/subserver" (path-expand "ready" container-rendezvous)])
    (start-container! config launch container
      [(podman-volume (path-directory endpoint.home) container-slot "rw")
       (podman-volume (path-directory endpoint.path) container-rendezvous "ro")
       mounts ...]
      on-ports announce)))

(def (publish-port (port : ExecPort))
  => :string
  (let (host (resolve->host port.bind))
    (string-append "--publish="
      (if (string-index host #\:) (string-append "[" host "]") host)
      ":" (if (fxzero? port.bind.port) "" (number->string port.bind.port))
      ":" (number->string port.container-port) "/" (symbol->string port.protocol))))

(def (port-announcements (request : ExecPort) (bind : InetAddress) (inherited : :list))
  => :list
  (def explicit request.announce)
  (def inherit-loopback?
    (and (not explicit) (ip-loopback? bind.net)))
  (def (with-port (port : :fixnum))
    (if (and explicit (fxpositive? port)) port bind.port))
  (def (mapped-endpoint address)
    (cond
     ((DNSAddress? address)
      (using (address :- DNSAddress)
        (and (not inherit-loopback?)
             (DNSAddress address.host (with-port address.port)))))
     ((InetAddress? address)
      (using (address :- InetAddress)
        (and (not (ip-unspecified? address.net))
             (or (not inherit-loopback?) (equal? address.net bind.net))
             (InetAddress address.net (with-port address.port)))))
     (else #f)))
  (def (route address)
    (if (ScopedAddress? address)
      (using (address :- ScopedAddress)
        (alet (endpoint (mapped-endpoint address.address))
          (ScopedAddress address.scope endpoint)))
      (and (not inherit-loopback?) (mapped-endpoint address))))
  (let (addresses (filter-map route (or explicit inherited)))
    (if (and (not explicit) (null? addresses) (not (ip-unspecified? bind.net)))
      [bind]
      (delete-duplicates/hash addresses from-end?: #t))))

(def (index-port-requests (requests : :list))
  => HashTable
  (let (requested (make-hash-table))
    (for (port requests :- ExecPort)
      (let (key [port.container-port port.protocol port.bind])
        (when (hash-key? requested key)
          (raise-bad-argument Exec.execute "duplicate port mapping" port))
        (hash-put! requested key port)))
    requested))

(def (container-ports (engine : :string) (id : :string) (requested : HashTable) (inherited : :list))
  => :list
  (let* ((output (invoke engine ["--remote=false" "container" "inspect" "--format"
                                 "{{json .HostConfig.PortBindings}}" "--" id]
                         stdout-redirection: #t))
         (ports (string->json output (JSONReadOptions object-as-hash: #t))))
    (with-list-builder (add!)
      (for (([key . bindings] (in-hash ports)))
        (match (string-split key #\/)
          ([number protocol]
           (for (binding bindings)
             (let* ((ip (hash-ref binding "HostIp"))
                    (net (if (string-index ip #\:) (string->ip6-address ip) (string->ip4-address ip)))
                    (bind (InetAddress net (string->number (hash-ref binding "HostPort"))))
                    (port (string->number number))
                    (proto (string->symbol protocol))
                    (request (or (hash-get requested [port proto bind])
                                 (hash-ref requested [port proto (InetAddress net 0)]))))
               (add! (ExecPort container-port: port protocol: proto bind: bind
                               announce: (port-announcements request bind inherited)))))))))))

(def (start-container! (config : ExecConfig) (params : ExecParams) (spec : ExecContainer)
                       (mounts : :list) (on-ports : :procedure := void) (announce : :list := []))
  => Process
  (unless config.podman (raise-context-error Exec.execute "Podman execution is disabled"))
  (when params.cgroup (raise-bad-argument Exec.execute "Podman owns its container scope"))
  (let* ((requested (and (pair? spec.ports) (index-port-requests spec.ports)))
         (image (container-image config spec))
         (env (env-default (or params.environment config.environment) "TERM=" (and params.terminal params.term)))
         (create ["--pull=never" "--restart=no" "--http-proxy=false" "--interactive"
                  (if params.terminal ["--tty"] []) ...
                  (map container-env env) ...
                  (map publish-port (or spec.ports [])) ...
                  mounts ...
                  (if params.directory ["--workdir" params.directory] []) ...
                  (if spec.entrypoint ["--entrypoint" spec.entrypoint] []) ...
                  "--" image params.arguments ...]))
    (start-process! config.podman [config.podman] gxexec: #t helper: config.helper
                    podman-create: create
                    podman-inspect: (and requested
                                         (lambda (id)
                                           (on-ports (container-ports config.podman id requested announce))))
                    terminal: params.terminal rows: params.rows columns: params.columns
                    grace: config.grace)))
