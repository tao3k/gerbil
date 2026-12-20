;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/cli/getopt
        :std/cli/shell
        :std/encoding/base64
        :std/encoding/json
        :std/error
        :std/io
        :std/iter
        (only-in :std/list/alist aset)
        (only-in :std/list/list append-map delete-duplicates/hash)
        (only-in :std/ensemble/host/addrbook/interface AddressBookLimits)
        :std/net/address
        (only-in :std/ensemble/client/util call-with-client-address-book)
        (only-in :std/ensemble/host/interface Resolver Resolver-add-host! Resolver-lookup-addresses Resolver-lookup-hosts)
        :std/misc/ports
        :std/misc/process
        :std/os/exec
        (only-in :std/os/flock LOCK_EX)
        (only-in :std/os/hostname hostname)
        :std/os/signal
        :std/os/signal-handler
        :std/string/misc
        (only-in :std/string/uuid uuid->string random-uuid)
        :std/string/path
        :std/text/template
        :std/ensemble/agent
        :std/ensemble/auth
        (only-in :std/ensemble/ucan/util marshal-token)
        (only-in :std/ensemble/ucan/cap capability-includes?)
        (only-in :std/ensemble/ucan/interface Token)
        :std/ensemble/config
        :std/ensemble/client/config
        :std/ensemble/keystore/crypto
        :std/ensemble/server/bundle
        :std/ensemble/server/config
        :std/ensemble/server/definition
        :std/ensemble/server/deploy
        :std/ensemble/server/release
        :std/ensemble/ucan/did
        ./common
        (only-in ./options SSHTarget parse-ssh-target ssh-target->string))
(export dispatch-server
        prepare-server-options!
        server-create server-list server-status server-start server-contact server-enroll
        server-seal server-boot server-sync server-plan server-publish server-deploy
        server-revert server-restart server-stop server-purge server-bundle server-image
        server-run-image server-serve)

(defgetopt-dispatch server-handlers
  (create => server-create) (list => server-list) (status => server-status) (start => server-start)
  (contact => server-contact) (enroll => server-enroll) (seal => server-seal) (boot => server-boot)
  (publish => server-publish) (plan => server-plan) (deploy => server-deploy)
  (revert => server-revert) (restart => server-restart) (stop => server-stop) (purge => server-purge)
  (sync => server-sync) (serve => server-serve) (bundle => server-bundle)
  (image => server-image) (run-image => server-run-image))

(def (dispatch-server action opt)
  (prepare-server-options! action opt)
  (getopt-dispatch server-handlers action opt))

(def (read-release path)
  (if (eq? (file-type path) 'directory)
    (read-server-bundle path)
    (resolve-server-release path)))

(def (operator-did opt)
  (cond
   ((hash-get opt 'operator) => normalize-did)
   (else (let-values (((profile _) (existing-profile opt)))
           (ClientConfig-identity profile)))))

(def (with-release opt proc)
  (let-values (((release sources) (read-release (hash-ref opt 'definition))))
    (using (release : ServerRelease)
      (let ((home (or (hash-get opt 'home) (server-directory release.settings.name)))
            (operator (operator-did opt)))
        (proc (path-expand home) release sources operator)))))

(def (remote-command (target : SSHTarget) command (write-input #f) (capture? #f))
  (let (args [(if write-input "-T" "-nT") (if target.port ["-p" target.port] []) ...
              "--" target.host command])
    (if write-input
      (invoke "ssh" args stdin-redirection: #t
        coprocess:
        (lambda (port)
          (write-input port)
          (close-output-port port)))
      (invoke "ssh" args stdout-redirection: capture?))))

(def (remote-release-command opt command . flags)
  (escape-shell-tokens
   ["gerbil" "ensemble" "server" command "--operator" (operator-did opt)
    (cond ((hash-get opt 'home) => (lambda (home) ["--home" home])) (else [])) ...
    flags ... "--" (hash-ref opt 'definition)]))

(def (server-plan opt)
  (cond
   ((hash-get opt 'ssh)
    => (lambda (host) (remote-command host (remote-release-command opt "plan"))))
   (else
    (with-release opt
      (lambda (home release _ operator)
        (for-each pretty-print (server-deployment-plan home release operator)))))))

(def (explicit-secret? opt)
  (or (hash-get opt 'secret-file) (hash-get opt 'stdin)))

(def (with-explicit-secret opt proc)
  (let (secret (cond
                ((hash-get opt 'secret-file) => read-file-u8vector)
                (else (read-all-as-u8vector (current-input-port)))))
    (unwind-protect! (proc secret) (wipe-keystore-bytes! secret))))

(def (with-profile-secret opt name target create? proc (credential (or (hash-get opt 'credential) name)))
  (let (leaf (last (string-split credential #\/)))
    (unless (and (server-credential-name? credential) (equal? leaf name))
      (raise-bad-argument gxensemble "credential must end with the declared server name" name))
    (let-values (((profile home) (existing-profile opt)))
      (using (profile : ClientConfig)
        (let (socket (or (hash-get opt 'agent-socket) (agent-socket-path profile.name home)))
          (let-values (((name did) (agent-identity socket)))
            (unless (and (equal? profile.name name) (equal? profile.identity did))
              (raise-context-error gxensemble "agent does not serve the selected profile")))
          (call-with-agent-server-passphrase socket credential target create? proc))))))

;; Bind a credential selection to the destination the operator authorized.
;; A different SSH login, port, or home needs its own selection.
(def (with-deployment-secret opt (name :~ ensemble-name? :- :string) home operation create? proc)
  (let-values (((_ directory) (profile-options opt)))
    (using (host (hash-get opt 'ssh) :? SSHTarget)
      (let* ((ssh (and host (ssh-target->string host)))
             (key [ssh home])
             (path (subpath directory "deployment-credentials" name)))
        (def (selections)
          (if (file-exists? path) (read-config-object path) []))
        (let* ((saved (aget key (selections)))
               (credential (or (hash-get opt 'credential) saved
                               (hash-get opt 'default-credential) (and (not host) name)))
               (target (string-append operation (if ssh (string-append " ssh " ssh " ") " ") home)))
          (unless credential
            (raise-bad-argument gxensemble "select --credential [group/]name for the first deployment to this SSH destination" ssh home))
          (begin0 (with-profile-secret opt name target create? proc credential)
            (when (equal? operation "deploy")
              (remember-deployment! directory name ssh home))
            (unless (equal? saved credential)
              (call-with-config-lock directory LOCK_EX
                (lambda ()
                  (create-directory* (path-directory path) #o700)
                  (write-config-object! directory path (aset (selections) key credential)))))))))))

;; A remote preflight reports only public metadata. The initiating workstation
;; selects the credential and checks the declared name before sending any bytes.
(def (with-secret opt home name operation proc)
  (cond
   ((hash-get opt 'describe-credential)
    (displayln (json->string [name (path-expand home) (not (file-exists? home #f))])))
   ((explicit-secret? opt) (with-explicit-secret opt proc))
   (else (with-deployment-secret opt name (path-expand home) operation (not (file-exists? home #f)) proc))))

(def (remote-with-secret opt (host : SSHTarget) operation command)
  (def (send secret)
    (remote-command host (command "--passphrase-stdin")
      (lambda (port) (write-subu8vector secret 0 (u8vector-length secret) port))))
  (if (explicit-secret? opt)
    (with-explicit-secret opt send)
    (begin
      (match (string->json (remote-command host (command "--describe-credential") #f #t))
        (["host-credential"]
         (unless (equal? operation "restart") (raise-io-error gxensemble "unexpected credential response"))
         (remote-command host (command "--host-credential")))
        ([(? string? name) (? string? home) (? boolean? create?)]
         (with-deployment-secret opt name home operation create? send))))))

(def (server-home-operation opt command operation)
  (let ((home (hash-ref opt 'home)) (operator (operator-did opt)))
    (cond
     ((hash-get opt 'ssh)
      => (lambda (host)
           (remote-with-secret opt host command
             (lambda (flag)
               (escape-shell-tokens ["gerbil" "ensemble" "server" command "--operator" operator flag "--" home])))))
     ((and (equal? command "restart") (not (explicit-secret? opt)) (deployed-server-credential? home))
      (if (hash-get opt 'describe-credential)
        (displayln (json->string ["host-credential"]))
        (displayln (operation home operator))))
     ((hash-get opt 'host-credential)
      (raise-context-error server-restart "running server lacks a host credential" home))
     (else
      (with-secret opt home (ServerConfig-name (read-server-config home)) command
        (lambda (secret) (displayln (operation home operator secret))))))))

(def (server-start opt)
  (server-home-operation opt "start" start-deployed-server!))

(def (server-revert opt)
  (server-home-operation opt "revert" revert-server!))

(def (server-restart opt)
  (server-home-operation opt "restart" restart-deployed-server!))

(def (profile-registry-routes opt aliases)
  (let-values (((profile directory) (existing-profile opt)))
    (using (profile : ClientConfig)
      (let* ((policy (or (and profile.host-config.resolver-config
                              profile.host-config.resolver-config.address-book-limits)
                         (AddressBookLimits)))
             (limit (using (policy : AddressBookLimits) policy.maximum-name-limit))
             (names (make-hash-table-string)))
        (call-with-client-address-book directory
          (lambda ((resolver : Resolver))
            (for (alias (delete-duplicates/hash aliases))
              (let (dids (resolver.lookup-hosts alias limit: limit))
                (when (null? dids)
                  (raise-context-error server-deploy "unknown registry alias" alias))
                (when (= (length dids) limit)
                  (raise-context-error server-deploy "registry group reached the address book lookup limit" alias limit))
                (for (did dids)
                  (hash-put! names did (cons alias (hash-ref names did []))))))
            (map (lambda (did)
                   (let (addresses (resolver.lookup-addresses did))
                     (when (null? addresses)
                       (raise-context-error server-deploy "registry has no addresses" did))
                     [(hash-ref names did) did (map address->string addresses)]))
                 (list-sort string<? (hash-keys names)))))))))

(def (server-deploy opt)
  (let ((routes (cond
                 ((pair? (hash-get opt 'publish-to))
                  (profile-registry-routes opt (hash-ref opt 'publish-to)))
                 ((hash-get opt 'registry-routes) => string->json)
                 ((hash-get opt 'registry-route) => (lambda (route) [(string->json route)]))
                 (else [])))
        (aliases (hash-ref opt 'aliases [])))
    (cond
     ((hash-get opt 'ssh)
      => (lambda (host)
           (remote-with-secret opt host "deploy"
             (lambda (flag)
               (let (flags (match routes
                             ([] [])
                             ([[[name] did addresses]]
                              ["--registry-route" (json->string [name did addresses])])
                             (else ["--registry-routes" (json->string routes)])))
                 (apply remote-release-command opt "deploy" flag
                        (append flags (append-map (lambda (name) ["--alias" name]) aliases))))))))
     (else
      (with-release opt
        (lambda (home (release : ServerRelease) sources operator)
          (with-secret opt home release.settings.name "deploy"
            (lambda (secret)
              (displayln (deploy-server! home release sources operator secret
                                         aliases: aliases registries: routes))))))))))

;; The workstation agent delegates to a verified public DID. The SSH process
;; carries only the signed grants, which the running target checks and persists.
(def (server-enroll opt)
  (let ((home (hash-ref opt 'home))
        (did (normalize-did (hash-ref opt 'did)))
        (target (hash-get opt 'ssh)))
    (cond
     ((hash-get opt 'signed)
      (when target (raise-bad-argument server-enroll "local target for --signed-stdin"))
      (enroll-deployed-server! home did (string->json (read-line))))
     (else
      (let-values (((profile directory) (existing-profile opt)))
        (using (profile : ClientConfig)
          (let* ((socket (or (hash-get opt 'agent-socket) (agent-socket-path profile.name directory)))
                 (scopes (cons* "/network/connect/v0" "/ensemble/actor/v0" (hash-ref opt 'protocols))))
            (let-values (((name identity) (agent-identity socket)))
              (unless (and (equal? profile.name name) (equal? profile.identity identity))
                (raise-context-error server-enroll "agent does not serve the selected profile")))
            (parameterize ((current-ensemble-auth-context ["enroll server" did home]))
              (let (tokens (with-grant-duration (hash-ref opt 'duration)
                             (agent-authorize socket did scopes)))
                (unless (andmap (lambda (scope)
                                  (ormap (lambda ((token : Token)) (capability-includes? token.protocol scope))
                                         tokens))
                                scopes)
                  (raise-context-error server-enroll "required enrollment grants were declined"))
                (let (encoded (map (lambda (token) (base64-encode (marshal-token token))) tokens))
                  (if target
                    (remote-command target
                      (escape-shell-tokens ["gerbil" "ensemble" "server" "enroll" "--signed-stdin" "--" home did])
                      (lambda (port) (display (json->string encoded) port) (newline port)))
                    (enroll-deployed-server! home did encoded))))))))))))

(def (target-contact opt home)
  (cond
   ((hash-get opt 'ssh)
    => (lambda (host)
         (string->json
          (remote-command host
            (escape-shell-tokens ["gerbil" "ensemble" "server" "contact" "--" home]) #f #t))))
   (else (deployed-server-contact home))))

(def (deployment-target-path (directory : :string) (name :~ ensemble-name? :- :string))
  => :string
  (subpath directory "deployments" name))

;; Earlier profiles stored only the SSH destination, or #f for local sync.
(def (read-deployment path)
  (and (file-exists? path)
       (match (read-config-object path)
         ([ssh (? string? home)] [ssh home])
         (ssh [ssh #f]))))

(def (server-list opt)
  (let-values (((_ directory) (existing-profile opt)))
    (let (base (subpath directory "deployments"))
      (when (file-exists? base)
        (for (name (list-sort string<? (directory-files base)))
          (match (read-deployment (subpath base name))
            ([ssh home]
             (write [name: name target: (if ssh ['ssh ssh] 'local) home: (or home 'unrecorded)])
             (newline))))))))

(def (server-status opt)
  (let (home (hash-ref opt 'home))
    (cond
     ((hash-get opt 'ssh)
      => (lambda (host)
           (remote-command host (escape-shell-tokens ["gerbil" "ensemble" "server" "status" "--" home]))))
     (else (for-each pretty-print (deployed-server-status home))))))

(def (saved-deployment opt name)
  (let-values (((profile directory) (existing-profile opt #f)))
    (and profile (read-deployment (deployment-target-path directory name)))))

(def (remember-deployment! directory name ssh home (select? #f))
  (let ((path (deployment-target-path directory name)) (target [ssh home]))
    (call-with-config-lock directory LOCK_EX
      (lambda ()
        (let (saved (read-deployment path))
          ;; create/contact --save selects the default. A one-off deployment
          ;; can fill a missing record without redirecting an existing one.
          (when (and (not (equal? target saved))
                     (or select? (not saved) (equal? saved [ssh #f])))
            (create-directory* (path-directory path) #o700)
            (write-config-object! directory path target)))))))

(def (select-deployment! opt name required?)
  (match (saved-deployment opt name)
    ([ssh (? string? home)]
     (when ssh (hash-put! opt 'ssh (parse-ssh-target ssh)))
     (hash-put! opt 'home home))
    ([_ #f]
     (raise-context-error gxensemble "record the Server home once with server contact --save" name))
    (else
     (when required?
       (raise-context-error gxensemble "no deployment saved in the selected profile" name)))))

(def (prepare-server-options! action opt)
  (let ((selected (hash-get opt 'deployment))
        (explicit? (or (hash-get opt 'ssh) (hash-get opt 'home))))
    (cond
     (selected
      (when explicit?
        (raise-bad-argument gxensemble "--server NAME already selects both the SSH destination and home"))
      (select-deployment! opt selected #t))
     ((and (memq action '(status start stop restart revert contact purge)) (not (hash-get opt 'home)))
      (raise-bad-argument gxensemble "Server home or --server NAME"))
     ((and (memq action '(create publish)) (not explicit?)
           (not (hash-get opt 'operator)) (not (explicit-secret? opt)))
      (let-values (((_ directory) (profile-options opt)))
        (when (file-exists? (subpath directory "deployments"))
          (let (source (path-expand (hash-ref opt 'definition) (or (hash-get opt 'project) ".")))
            (when (eq? (file-type source) 'regular)
              (using (decl (read-server-definition source) : ServerDefinition)
                (select-deployment! opt decl.settings.name #f))))))))))

(def (save-contact! opt contact)
  (match contact
    ([name (? canonical-did? did) addresses aliases _]
     (when (null? addresses)
       (raise-context-error server-contact "server has no announced address" name))
     (let-values (((_ directory) (existing-profile opt)))
       (call-with-client-address-book directory
         (lambda ((resolver : Resolver))
           (let (names (if (member name aliases) aliases (cons name aliases)))
             (resolver.add-host! did (map string->address addresses) aliases: names))))
       (using (ssh (hash-get opt 'ssh) :? SSHTarget)
         (let (home (hash-ref opt 'home))
           (remember-deployment! directory name (and ssh (ssh-target->string ssh))
                                 (if ssh home (path-expand home)) #t)))))))

(def (server-contact opt)
  (let (contact (target-contact opt (hash-ref opt 'home)))
    (when (hash-get opt 'save) (save-contact! opt contact))
    (displayln (json->string contact))))

;; A temporary target-native bundle is only a transfer workspace. Deployment
;; owns the complete retained release before the workspace is removed.
(def (call-with-server-bundle opt proc)
  (cond
   ((hash-get opt 'ssh)
    => (lambda (host)
         (let* ((tmp (string-append "/tmp/gerbil-ensemble-" (uuid->string (random-uuid))))
                (bundle (path-expand "release" tmp)))
           (remote-command host (escape-shell-tokens ["mkdir" "-m" "700" "--" tmp]))
           (unwind-protect!
             (begin
               (hash-put! opt 'destination bundle)
               (server-bundle opt)
               (proc bundle))
             (remote-command host (escape-shell-tokens ["rm" "-rf" "--" tmp]))))))
   (else
    (let (source (path-expand (hash-ref opt 'definition) (or (hash-get opt 'project) ".")))
      (if (eq? (file-type source) 'directory)
        (proc source)
        (call-with-temporary-directory "ensemble-bundle-"
          (lambda (tmp)
            (let (bundle (path-expand "release" tmp))
              (write-server-bundle! source bundle)
              (proc bundle)))))))))

(def (server-publish opt)
  (call-with-server-bundle opt
    (lambda (bundle)
      (hash-put! opt 'definition bundle)
      (server-plan opt)
      (force-output)
      (server-deploy opt))))

(def (server-create opt)
  (call-with-server-bundle opt
    (lambda (source)
      (hash-put! opt 'definition source)
      (let (metadata
            (cond
             ((hash-get opt 'ssh)
              => (lambda (host)
                   (string->json (remote-command host
                                   (remote-release-command opt "deploy" "--describe-credential") #f #t))))
             (else
              (with-release opt
                (lambda (home (release : ServerRelease) _sources _operator)
                  [release.settings.name home (not (file-exists? home #f))])))))
        (with ([name home _] metadata)
          (hash-put! opt 'home home)
          (hash-put! opt 'default-credential name)
          (server-deploy opt)
          (let (contact (target-contact opt home))
            (match contact
              ([(? (cut equal? name <>)) did _addresses _aliases publishes?]
               (hash-put! opt 'did did)
               (hash-put! opt 'protocols (if publishes? ["/ensemble/resolver/register/v0"] []))
               (server-enroll opt)
               (save-contact! opt contact)
               (displayln name " " did)
               (for-each displayln _addresses)))))))))

;; Seal exactly one server credential on its deployment host. systemd-creds
;; consumes binary stdin and binds the encrypted blob to the unit credential id.
(def (server-seal opt)
  (let* ((name (hash-ref opt 'name))
         (dest (hash-ref opt 'destination))
         (host (hash-get opt 'ssh))
         (args [(string-append "--name=ensemble-" name ".key") "encrypt" "--" "-" dest]))
    (unless (server-name? name) (raise-bad-argument server-seal "server name" name))
    (def (seal bytes)
      (def (send port) (write-subu8vector bytes 0 (u8vector-length bytes) port))
      (if host
        (remote-command host (escape-shell-tokens ["systemd-creds" args ...]) send)
        (invoke "systemd-creds" args stdin-redirection: #t
                coprocess: (lambda (port) (send port) (close-output-port port)))))
    (if (explicit-secret? opt)
      (with-explicit-secret opt seal)
      (with-profile-secret opt name
        (string-append "seal systemd credential " (if host (using (host : SSHTarget) host.remote) "locally") " " dest)
        #f seal))))

;; Boot the selected release in the foreground. Pass only the credential path
;; across exec; the runner reads and cleanses a fresh buffer on each start.
(def (server-boot opt)
  (let ((home (path-expand (hash-ref opt 'home)))
        (credential (hash-get opt 'secret-file))
        (program (path-expand "~~bin/gxrun")))
    (unless credential (raise-bad-argument server-boot "--secret-file PATH"))
    (let (secret (read-file-u8vector credential))
      (unwind-protect! (prepare-deployed-boot! home secret) (wipe-keystore-bytes! secret)))
    (execv program [program "std/ensemble/server/local-runner" home "boot" (path-expand credential)])))

;; Both sides use rsync's protected argument protocol. SSH aliases can supply
;; the remote login, port and identity in the operator's SSH configuration.
(def (server-sync opt)
  (def file (path-expand (hash-ref opt 'definition) (or (hash-get opt 'project) ".")))
  (using ((decl (read-server-definition file) : ServerDefinition)
          (target (or (hash-get opt 'ssh)
                      (alet* ((saved (saved-deployment opt decl.settings.name))
                              (ssh (car saved)))
                        (parse-ssh-target ssh)))
                  :? SSHTarget))
    (def mappings (server-content-mappings file decl))
    (unless target
      (for-each
       (lambda (mapping)
         (let (target (path-maybe-normalize (cdr mapping)))
           (when (ormap (lambda (other)
                          (let (source (path-normalize (car other)))
                            (or (subpath? target source) (subpath? source target))))
                        mappings)
             (raise-context-error server-sync "source and destination directories overlap" target))))
       mappings))
    (for-each
     (lambda (entry)
       (invoke "rsync"
         ["--recursive" "--times" "--checksum" "--mkpath" "--secluded-args" "--itemize-changes"
          (if target [(if target.port (string-append "--rsh=ssh -p " target.port) "--rsh=ssh")] []) ...
          (if (hash-get opt 'dry-run) ["--dry-run"] []) ...
          (if (hash-get opt 'delete) ["--delete-delay"] []) ...
          "--" (string-append (car entry) "/")
          (string-append (if target (string-append target.remote ":") "") (cdr entry) "/")]))
     mappings)))

(def (purge-target-did opt)
  (let ((name (hash-get opt 'deployment))
        (did (and (hash-get opt 'did) (normalize-did (hash-ref opt 'did)))))
    (cond
     (name
      (let-values (((_ directory) (existing-profile opt)))
        (call-with-client-address-book directory
          (lambda ((resolver : Resolver))
            (match (resolver.lookup-hosts name limit: 2)
              ([expected]
               (when (and did (not (equal? did expected)))
                 (raise-bad-argument server-purge "--did differs from saved contact" name did))
               expected)
              (else (raise-bad-argument server-purge "expected a single saved Server DID" name)))))))
     (did did)
     (else (raise-bad-argument server-purge "--did is required with an explicit Server home")))))

(def (server-purge opt)
  (let ((home (hash-ref opt 'home)) (did (purge-target-did opt))
        (operator (operator-did opt)) (force? (and (hash-get opt 'force) #t)))
    (cond
     ((hash-get opt 'ssh)
      => (lambda (host)
           (remote-command host
             (escape-shell-tokens
              ["gerbil" "ensemble" "server" "purge" "--did" did "--operator" operator
               (if force? ["--force"] []) ... "--" home]))))
     (else
      (purge-deployed-server! home operator did force?
        (lambda (path identity running? mounts)
          (parameterize ((current-output-port (current-error-port)))
            (displayln "WARNING: PERMANENT DATA LOSS")
            (displayln "Machine: " (hostname))
            (displayln "Server DID: " identity)
            (displayln "Delete entire Server home, including service data: " path)
            (for (mount mounts) (displayln "Retain mounted storage; unmount before purge: " mount))
            (displayln "Server state: " (if running? "running; stop it before purge" "stopped"))
            (unless force? (displayln "Preview only. Use --force to delete this stopped Server."))
            (force-output))))))))

(def (server-stop opt)
  (let (home (hash-ref opt 'home))
    (cond
     ((hash-get opt 'ssh)
      => (lambda (host)
           (remote-command host (escape-shell-tokens ["gerbil" "ensemble" "server" "stop" "--" home]))))
     (else (stop-deployed-server! (path-expand home))))))

;; Keep the runtime process attached to the container lifetime. The private
;; input is wiped before waiting; PID 1 forwards termination through Control.
(def (server-serve opt)
  (with-release opt
    (lambda (home (release : ServerRelease) sources operator)
      (let (child #f)
        (with-secret opt home release.settings.name "serve"
          (lambda (secret)
            (deploy-server! home release sources operator secret started: (cut set! child <>))))
        (unless child (raise-context-error server-serve "server home is already running" home))
        (add-signal-handler! SIGTERM (cut stop-deployed-server! home))
        (unwind-protect!
          (unless (zero? (process-status child))
            (raise-context-error server-serve "server exited unsuccessfully" home))
          (remove-signal-handler! SIGTERM)
          (close-port child))))))

(def containerfile #<<CONTAINERFILE
ARG GERBIL_BASE
FROM ${GERBIL_BASE} AS build
WORKDIR /project
COPY . .
ENV GERBIL_PATH=/build/gerbil
ARG DEFINITION
RUN gxpkg deps install && gxpkg build && gerbil ensemble server bundle "$DEFINITION" /release
FROM ${GERBIL_BASE}
COPY --from=build /release /opt/ensemble/release
ENTRYPOINT ["gerbil","ensemble","server","serve"]
CMD ["--help"]

CONTAINERFILE
)

(def remote-build-template #<<SH
set -eu
origin=$PWD
d=$(mktemp -d "\${TMPDIR:-/tmp}/ensemble-XXXXXXXX")
trap 'rm -rf "$d"' 0
mkdir "$d/project"
cd "$d/project"
tar -xf -
${command}
SH
)

(def native-bundle-template #<<SH
export GERBIL_PATH="$d/gerbil"
gxpkg deps install
gxpkg build
cd "$origin"
gerbil ensemble server bundle -- "$d/project"/${definition} ${destination}
SH
)

(def (installation-image)
  (let* ((dir (path-expand "share/images/alpine" (gerbil-home)))
         (id (string-trim (read-file-string (path-expand "gerbil.id" dir)))))
    (invoke "podman" ["image" "exists" id]
      check-status: (lambda (status _)
                      (unless (zero? status)
                        (invoke "podman" ["load" "-i" (path-expand "gerbil.tar" dir)]))))
    id))

(def (compose-image project definition tag base)
  (call-with-temporary-directory "ensemble-image-"
    (lambda (tmp)
      (let ((recipe (path-expand "Containerfile" tmp)) (ignore (path-expand "ignore" tmp)))
        (write-file-string recipe containerfile)
        (write-file-string ignore
          (string-append
           (or (ormap (lambda (name)
                        (let (path (path-expand name project))
                          (and (file-exists? path) (read-file-string path))))
                      '(".containerignore" ".dockerignore")) "")
           "\n.git\n.gerbil\n"))
        (invoke "podman" ["build" "--pull=never" "--ignorefile" ignore "-f" recipe "-t" tag
                          "--build-arg" (string-append "GERBIL_BASE=" (or base (installation-image)))
                          "--build-arg" (string-append "DEFINITION=" definition) project])
        tag))))

(def (with-project-definition opt proc)
  (let* ((project (path-normalize (or (hash-get opt 'project) ".")))
         (definition (subpath? (path-normalize (path-expand (hash-ref opt 'definition) project)) project)))
    (unless (and definition (not (string-empty? definition)))
      (raise-bad-argument with-project-definition "declaration inside the project" project))
    (proc project definition)))

;; Run the build in a private checkout of HEAD. The caller's command can use
;; $origin for persistent paths relative to the SSH login directory.
(def (remote-project-build host project command)
  (call-with-temporary-file-name "ensemble-project-"
    (lambda (archive)
      (invoke "git" ["-C" project "archive" "--format=tar" "-o" archive "HEAD"])
      (remote-command host
        (write-template #f remote-build-template command: command)
        (lambda (port)
          (call-with-file-reader archive
            (lambda (reader) (call-with-buffered-writer port (cut io-copy! reader <>)))))))))

(def (server-bundle opt)
  (let ((destination (hash-ref opt 'destination)) (host (hash-get opt 'ssh)))
    (if host
      (with-project-definition opt
        (lambda (project definition)
          (remote-project-build host project
            (write-template #f native-bundle-template
              definition: (escape-shell-token definition)
              destination: (escape-shell-token destination)))))
      (displayln
       (write-server-bundle! (path-expand (hash-ref opt 'definition) (or (hash-get opt 'project) "."))
                             destination)))))

(def (server-image opt)
  (with-project-definition opt
    (lambda (project definition)
      (let ((tag (hash-ref opt 'tag)) (base (hash-get opt 'base)))
        (cond
         ((hash-get opt 'ssh)
          => (lambda (host)
               (remote-project-build host project
                 (escape-shell-tokens ["gerbil" "ensemble" "server" "image"
                                       (if base ["--base" base] []) ... "--" definition tag]))))
         (else (compose-image project definition tag base)))))))

;; Run the composed image in the foreground so that its terminal, exit status
;; and lifetime belong to the caller (or its systemd unit).
(def (server-run-image opt)
  (let ((name (hash-ref opt 'instance))
        (tag (hash-ref opt 'tag)))
    (unless (server-name? name)
      (raise-bad-argument server-run-image "Server name" name))
    (let* ((container (string-append "ensemble-" name))
           (scope? (hash-get opt 'scope))
           (args ["podman" "run" (if scope? ["--cgroups=split"] []) ... "--pull=never" "--rm" "--name" container
                  "--volume" (string-append container "-home:/data")
                  "--secret" (string-append container "-key,target=server-key")
                  (hash-ref opt 'podman-options []) ... "--" tag
                  "--home" "/data/server" "--operator" (operator-did opt)
                  "--secret-file" "/run/secrets/server-key" "/opt/ensemble/release"]))
      (if scope?
        (execvp "systemd-run"
          ["systemd-run" "--user" "--scope" "--property=Delegate=yes" "--expand-environment=no"
           "--unit" (string-append container ".scope") "--" args ...])
        (execvp "podman" args)))))
