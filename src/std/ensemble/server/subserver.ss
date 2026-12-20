;;; -*- Gerbil -*-
;;; gxrun entry point for a native managed Server.
(import :std/error
        :std/io
        :std/net/address
        (only-in :std/net/netip ip-unspecified?)
        :std/ensemble/host/interface
        :std/ensemble/svc/sys/exec
        (only-in :std/ensemble/svc/sys/exec/interface subserver-port subserver-announcements)
        :std/ensemble/svc/sys/exec/bootstrap
        :std/ensemble/svc/sys/cap
        :std/ensemble/svc/sys/fs
        :std/ensemble/svc/sys/inspect
        :std/ensemble/svc/sys/loader
        :std/ensemble/svc/sys/repl
        :std/ensemble/svc/sys/resolver
        ./interface
        ./runner
        ./util)
(export main)

(def (subserver-addresses (server : Server)
                          (program : ExecSubserver)
                          (network : NetworkControl))
  => :list
  (let (announce (server.announce))
    (if (or program.container program.announce (pair? announce)) announce
      (let (addresses (network.listening))
        (for-each
         (lambda (address)
           (when (InetAddress? address)
             (using (address :- InetAddress)
               (when (ip-unspecified? address.net)
                 (raise-contract-violation ExecSubserver "wildcard listener requires announcement addresses")))))
         addresses)
        addresses))))

(def (open-subserver (bootstrap : SubserverBootstrap) (passphrase : :u8vector) (socket-path : :string))
  => ServerRunner
  (using ((home bootstrap.directory : :string)
          (program bootstrap.program : ExecSubserver))
    (unless (file-exists? home)
      (when program.provisioned
        (raise-context-error ExecSubserver "missing provisioned Server home" home))
      ;; Publish the home only once its identity, databases and listener config exist.
      (call-with-temporary-file-name (path-expand ".server-" (path-directory home))
        (lambda (temporary)
          (using (config (create-server! program.name passphrase directory: temporary) : ServerConfig)
            (set! config.listen [(InetAddress (or program.listen localhost4)
                                              (if program.container 0 (or program.port 0)))])
            (write-server-config! temporary config))
          ;; A completed home is nonempty: POSIX rename cannot replace it.
          ;; The no-replace fallback on systems without renameat2 uses link,
          ;; which cannot publish a directory.
          (rename-file temporary home #t)
          home)))
    (new-server-runner home passphrase
      configure:
      (lambda ((config : ServerConfig))
        (unless (equal? config.name program.name)
          (raise-contract-violation ExecSubserver "Server home name differs from launch name" config.name program.name))
        (cond
         (program.container
          (set! config.listen [(InetAddress (or program.listen inaddr-any4) (subserver-port program))])
          (set! config.announce bootstrap.announce))
         ((and program.announce
               (or (list? program.announce) (null? config.announce)))
          (set! config.announce (subserver-announcements program)))))
      launch: (ServerLaunch executable: (path-expand "~~bin/gxrun")
                            arguments: ["std/ensemble/server/subserver" socket-path]
                            environment: (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                                              (get-environment-variables)))
      roots: bootstrap.roots
      input-anchors: bootstrap.anchors
      system: [(cons actor:/sys/fs new-fs-params)
               (cons actor:/sys/loader new-loader-params)
               (cons actor:/sys/inspect new-inspect-params)
               (cons actor:/sys/resolver new-resolver-params)
               (cons actor:/sys/repl new-repl-params)
               (cons actor:/sys/cap new-cap-params)
               (cons actor:/sys/exec
                 (lambda (config)
                   (using (config (or config (ExecConfig)) : ExecConfig)
                     (when bootstrap.cgroup (set! config.cgroup-root bootstrap.cgroup))
                     (new-exec-params config))))])))

(def (main (path : :string))
  => :void
  (using (peer (unix-connect (UnixAddress path)) : StreamSocket)
    (let (runner #f)
      (unwind-protect
        (begin
          (unwind-protect
            (try
             (call-with-bootstrap peer
               (lambda ((bootstrap : SubserverBootstrap) passphrase)
                 (set! runner (open-subserver bootstrap passphrase path))
                 (using ((running runner : ServerRunner)
                         (server (running.server) : Server)
                         (host (server.host) : Host)
                         (network (host.network-control) : NetworkControl))
                   (bootstrap-send peer
                     (SubserverInfo name: (server.name) did: (network.host)
                                    addresses: (subserver-addresses server bootstrap.program network))))))
             (catch (e) (bootstrap-send peer (exception->string e)) (raise e)))
            (peer.close))
          (using (running runner : ServerRunner)
            (let (status (running.run))
              (unless (fxzero? status) (exit status)))))
        (when runner (using (running runner : ServerRunner) (running.close)))))))
