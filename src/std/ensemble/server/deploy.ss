;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Local reconciliation of a declarative Server home.
(import :std/crypto/digest
        :std/encoding/hex
        :std/error
        :std/io
        :std/iter
        (only-in :std/list/list delete-duplicates/hash)
        :std/net/address
        (only-in :std/actor/message Handle)
        (only-in :std/ensemble/host/interface Resolver Resolver-add-host!)
        (only-in :std/ensemble/host/resolver/interface actor:/ensemble/resolver)
        :std/os/device
        (only-in :std/os/file same-file-mount?)
        :std/os/flock
        :std/serde/interface
        :std/serde/deserialize
        :std/string/path
        :std/time/timeout
        :std/ensemble/agent/proto
        :std/ensemble/config
        (only-in :std/ensemble/host/config HostConfig)
        :std/ensemble/ucan/interface
        ./definition
        ./release
        ./util)
(export server-deployment-plan
        deploy-server!
        revert-server!
        prepare-deployed-boot!
        deployed-server-credential?
        enroll-deployed-server!
        deployed-server-contact
        restart-deployed-server!
        start-deployed-server!
        deployed-server-status
        stop-deployed-server!
        purge-deployed-server!)

(defclass Revision
  ((did      : :string)
   (operator : :string)
   (files    : :list)
   (code     :? :string := #f)
   (uploads  :? :list := #f) ;; Older revision records.
   (content  :~ (maybe list?) := [])
   (aliases   :~ (maybe list?) := [])  ;; Aliases assigned at provisioning.
   (registries :? :list := #f))        ;; Absent in older revisions.
  final: #t)
(defobject-untaint Revision)

(def (checksum bytes) (hex-encode (sha256 bytes)))
(def (state-path home) (path-expand "deploy/state" home))
(def (journal-path home) (path-expand "deploy/pending" home))
(def (blob-path home digest) (path-expand digest (path-expand "deploy/blobs" home)))
(def (file-hash path)
  (and (file-exists? path #f)
       (begin
         (unless (eq? (file-info-type (file-info path #f)) 'regular)
           (raise-context-error deploy-server! "expected a regular managed file" path))
         (release-file-digest path))))

(def {R} (with-home-lock (home : :string) (name : :string) (proc : (Fn () R)) (timeout 0))
  => R
  (let (lock (open-output-file/lock (path-expand name home) timeout mode: #o600))
    (unwind-protect (proc) (device-close lock))))

(def (running? home)
  (and (file-exists? (path-expand "server.lock" home))
       (try (with-home-lock home "server.lock" false)
            (catch (timeout-error? _) #t))))

(def (stop-deployed-server! (home : :string))
  => :void
  (when (running? home)
    (let (path (path-expand "deploy/control" home))
      (check-agent-directory! path)
      (using (peer (unix-connect (UnixAddress path)) : StreamSocket)
        (unwind-protect! (write-agent-message peer ["stop"]) (peer.close))))
    (with-home-lock home "server.lock" void 60))
  (void))

;; Verify the whole tree before detaching it. Check mount boundaries again
;; during removal. Symbolic links are unlinked as directory entries.
(def (walk-purge-tree! path home-mount remove? mounted!)
  (let (kind (file-info-type (file-info path #f)))
    (cond
     ((eq? kind 'symbolic-link) (when remove? (delete-file path)))
     ((not (same-file-mount? home-mount path)) (mounted! path))
     ((eq? kind 'directory)
      (for (name (directory-files [path: path ignore-hidden: 'dot-and-dot-dot]))
        (walk-purge-tree! (string-append path "/" name) home-mount remove? mounted!))
      (when remove? (delete-directory path)))
     (remove? (delete-file path)))))

(def (purge-deployed-server! (directory : :string) (operator : :string) (did : :string)
                             (force? : :boolean) (report : :procedure))
  => :void
  (let* ((path (path-strip-trailing-directory-separator (path-expand directory)))
         (home (path-strip-trailing-directory-separator (path-normalize path #f)))
         (parent (path-directory home)))
    (unless (and (eq? (file-info-type (file-info path #f)) 'directory)
                 (not (member home ["/" (path-strip-trailing-directory-separator (path-normalize "~" #f))])))
      (raise-bad-argument purge-deployed-server! "dedicated Server directory" path))
    ;; Refuse redirected deployment metadata before taking any file lock.
    (for (name '("config" "config.lock" "server.lock" "deploy/state" "deploy/lock"))
      (let (file (release-relative-path home name))
        (unless (eq? (file-info-type (file-info file #f)) 'regular)
          (raise-context-error purge-deployed-server! "expected a regular deployment file" file))))
    (with-home-lock home "deploy/lock"
      (lambda ()
        (using ((state (revision-at home operator) : Revision)
                (config (read-server-config home) : ServerConfig))
          (unless (and (equal? did state.did) (equal? did config.identity))
            (raise-context-error purge-deployed-server! "Server identity differs from expected DID"
                                 home did state.did config.identity)))
        (let ((running (running? home)) (mounts []))
          (walk-purge-tree! home parent #f (lambda (path) (set! mounts (cons path mounts))))
          (report home did running (reverse! mounts))
          (when force?
            (when (or running (pair? mounts))
              (raise-context-error purge-deployed-server! "stop the Server and unmount retained storage first" home))
            (with-home-lock home "server.lock"
              (lambda ()
                ;; Detach under both locks. A new deployment at the original
                ;; path cannot be reached by this deletion, even on a retry.
                (let (detached (make-temporary-file-name (path-expand ".ensemble-purge-" parent)))
                  (call-with-config-lock home LOCK_EX
                    (lambda ()
                      (using (config (read-config-object (server-config-path home)) : ServerConfig)
                        (unless (equal? config.identity did)
                          (raise-context-error purge-deployed-server! "Server identity changed" home)))
                      (rename-file home detached)))
                  (parameterize ((current-output-port (current-error-port)))
                    (displayln "Removing detached Server home " detached)
                    (force-output))
                  (walk-purge-tree! detached parent #t
                    (lambda (path)
                      (raise-context-error purge-deployed-server! "mounted storage in detached home" path)))))))))))
  (void))

(def (start! home passphrase (started close-port))
  ;; The runner outlives the deploying command. Redirect fd 2 before exec so
  ;; SSH can deliver EOF at readiness and startup diagnostics stay in the home.
  (let (child (open-process [path: "/bin/sh" directory: home
                             arguments: ["-c" "exec \"$@\" 2>>deploy/runner.log" "ensemble-runner"
                                         (path-expand "~~bin/gxrun") "std/ensemble/server/local-runner"
                                         (path-expand home)]
                             stdin-redirection: #t stdout-redirection: #t stderr-redirection: #f]))
    (try
      (begin
        (write-subu8vector passphrase 0 (u8vector-length passphrase) child)
        (close-output-port child)
        ;; Gambit can print native linker diagnostics to stdout during startup.
        (let wait-ready ()
          (let (line (read-line child))
            (cond
             ((or (eof-object? line) (equal? line "failed"))
              (let* ((cause (and (string? line) (read-line child #f)))
                     (message (if (and (string? cause) (not (string-empty? cause)))
                                (string-append "server failed before readiness: " cause)
                                "server failed before readiness")))
                (raise-context-error deploy-server! message
                                     (path-expand "deploy/runner.log" home) (process-status child))))
             ((not (equal? line "ready"))
              (call-with-output-file [path: (path-expand "deploy/runner.log" home) append: #t]
                (lambda (log) (display line log) (newline log)))
              (wait-ready)))))
        (started child))
      (catch (e) (close-port child) (raise e)))))

(def (provisioned-registries home (old :? Revision))
  (or (and old old.registries)
      (let (path (path-expand "deploy/registry" home))
        (if (file-exists? path) [(read-config-object path)] []))))

(def (desired home (release : ServerRelease) did operator aliases registries)
  (using (settings release.settings : ServerSettings)
    (unless (and (equal? release.arch (system-type-string))
                 (equal? release.version (gerbil-version-string)))
      (raise-context-error deploy-server! "release and runtime differ" release.arch release.version))
    (let* ((host (struct-copy settings.host-config))

           (config (ServerConfig name: settings.name identity: did host-config: host listen: settings.listen
                                 announce: settings.announce
                                 aliases: (delete-duplicates/hash (append settings.aliases aliases) from-end?: #t)
                                 upstreams: settings.upstreams
                                 registries: (delete-duplicates/hash (append registries settings.registries)))))
      (unless (or settings.registry? (pair? settings.upstreams))
        (using (host : HostConfig) (set! host.resolver-config #f)))
      (let ((active (config-bytes (release-id release)))
            (files (cons* ["config" (config-bytes config)] ["services" (config-bytes release.modules)]
                   (map (match <> ([name bytes]
                                    (unless (or (string-prefix? "/app/" name) (string-prefix? "/sys/" name))
                                      (raise-bad-argument deploy-server! "service name" name))
                                    [(path-enough (service-config-path name home) home) bytes]))
                        release.configs))))
        (values (Revision did: did operator: operator aliases: aliases registries: registries
                          files: (map (match <> ([path bytes] (cons path (checksum bytes)))) files)
                          content: (cons (cons "deploy/active" (checksum active)) (release-content-targets release))
                          code: (checksum (config-bytes release.artifacts)))
                (cons ["deploy/active" active] files))))))

(def (managed-files (revision : Revision))
  (append revision.files (or revision.content [])))

(def (runtime-changed? (old : Revision) (new : Revision))
  (not (and (equal? old.files new.files) (equal? old.code new.code))))

(def (paths old new)
  (delete-duplicates/hash (append (map car old) (map car new))))

(def (verify-files! home before after (names (paths before after)))
  (let* ((previous (list->hash-table-string before))
         (desired (if (eq? before after) previous (list->hash-table-string after))))
    (for (name names)
      (let (actual (file-hash (release-relative-path home name)))
        (unless (or (equal? actual (hash-get previous name)) (equal? actual (hash-get desired name)))
          (raise-context-error deploy-server! "managed file differs from its recorded revision" name))))))

(def (file-changes before after)
  (let ((old (list->hash-table-string before)) (new (list->hash-table-string after)))
    (filter-map
     (lambda (name)
       (let (digest (hash-get new name))
         (and (not (equal? digest (hash-get old name)))
              [(if digest 'write 'remove) name])))
     (paths before after))))

(def (revision-at home operator)
  (unless (file-exists? (state-path home))
    (raise-context-error deploy-server! "existing server home has no deployment state" home))
  (using (state (read-config-object (state-path home)) : Revision)
    (unless (equal? state.operator operator)
      (raise-context-error deploy-server! "different deployment operator" state.operator))
    state))

(def (server-deployment-plan (directory : :string) (release : ServerRelease) (operator : :string))
  => :list
  (let (home (path-expand directory))
    (using (old (and (file-exists? home) (revision-at home operator)) :? Revision)
      (let-values (((next files) (desired home release (if old old.did operator) operator
                                         (or (and old old.aliases) []) (provisioned-registries home old))))
        (using (next : Revision)
          (when (file-exists? (journal-path home))
            (raise-context-error server-deployment-plan "interrupted deployment; deploy again to recover" home))
          (let ((before (if old (managed-files old) [])) (after (managed-files next)))
            (when old (verify-files! home before before (paths before after)))
          (append (if old [] [['create release.settings.name]])
                  (let* ((id (release-id release)) (root (release-directory home id)))
                    (if (file-exists? root)
                      (begin (verify-server-release! root release) [])
                      [['stage-release id]]))
                  (file-changes before after)
                  (cond
                   ((not (running? home)) [['start]])
                   ((runtime-changed? old next) [['restart]])
                   (else [])))))))))

(def (save-blob! home path bytes)
  (unless (file-exists? path) (write-config-bytes! home path bytes)))

(def (write-config-bytes! home path bytes)
  (create-directory* (path-directory path) #o700)
  (call-with-temporary-file-name (path-expand ".deploy-" home)
    (lambda (tmp)
      (write-file-u8vector [path: tmp permissions: #o600] bytes)
      (rename-file tmp path #t)
      path)))

(def (install-files! home before after live?)
  (def (install!)
      (call-with-config-lock home LOCK_EX
        (lambda ()
          ;; A crash can leave any subset of files at the intended revision.
          (verify-files! home before after)
          (let (desired (list->hash-table-string after))
            (for (name (paths before after))
              (let ((path (release-relative-path home name)) (digest (hash-get desired name)))
                (unless (equal? (file-hash path) digest)
                  (if digest
                    (copy-release-file! (blob-path home digest) path digest)
                    (delete-file path)))))))))
  (if live? (install!) (with-home-lock home "server.lock" install!)))

(def (initialize! home (release : ServerRelease) operator secret)
  (create-directory* (path-directory home) #o700)
  (call-with-temporary-file-name (path-expand ".provision-" (path-directory home))
    (lambda (tmp)
      (using (config (create-server! release.settings.name secret directory: tmp) : ServerConfig)
        (call-with-server-capabilities tmp secret (lambda ((ctx : CapabilityContext)) (ctx.add-root! operator)))
        (create-directory* (path-expand "deploy/blobs" tmp) #o700)
        (let* ((bytes (read-file-u8vector (server-config-path tmp))) (digest (checksum bytes)))
          (save-blob! tmp (blob-path tmp digest) bytes)
          (write-config-object! tmp (state-path tmp)
            (Revision did: config.identity operator: operator files: [(cons "config" digest)])))
        (rename-file tmp home #t)
        home))))

(def (deployed-server-contact (home : :string))
  => :list
  (let (path (path-expand "deploy/control" home))
    (check-agent-directory! path)
    (using (peer (unix-connect (UnixAddress path)) : StreamSocket)
      (unwind-protect!
        (begin (write-agent-message peer ["contact"]) (read-agent-message peer))
        (peer.close)))))

(def (enroll-deployed-server! (home : :string) (did : :string) (grants : :list))
  => :void
  (let (path (path-expand "deploy/control" home))
    (check-agent-directory! path)
    (using (peer (unix-connect (UnixAddress path)) : StreamSocket)
      (unwind-protect!
        (begin
          (write-agent-message peer ["enroll" did grants])
          (match (read-agent-message peer)
            (["ok"] (void))
            (["error" reason] (raise-context-error enroll-deployed-server! reason))
            (else (raise-io-error enroll-deployed-server! "unexpected enrollment reply"))))
        (peer.close)))))

;; Old runners close an unrecognized control request without acknowledging it.
(def (control-flag home request)
  (let (path (path-expand "deploy/control" home))
    (check-agent-directory! path)
    (using (peer (unix-connect (UnixAddress path)) : StreamSocket)
      (unwind-protect!
        (begin
          (write-agent-message peer [request])
          (using (reader (peer.reader) : Reader)
            (let (ack (make-u8vector 1))
              (and (= 1 (reader.read ack)) (= 1 (u8vector-ref ack 0))))))
        (peer.close)))))

(def (deployed-server-credential? (home : :string))
  => :boolean
  (and (running? home) (control-flag home "credential?")))

;; The replacement connects after exec, when the old services have closed.
;; Activate files before supplying the fresh credential. Wait for application
;; readiness on this same connection, independently of the accepted Control reply.
(def (restart-running! home secret switch! restore! restored!)
  (let (path (path-expand "deploy/restart" home))
    (check-agent-directory! path)
    ;; The caller holds deploy/lock, including across recovery of a stale endpoint.
    (when (file-exists? path #f) (delete-file path))
    (using (listener (unix-listen (UnixAddress path)) : ServerSocket)
      (def (with-peer expected proc)
        (listener.set-input-timeout! (timeout->deadline 60))
        (using (peer (listener.accept) : StreamSocket)
          (unwind-protect!
            (begin
              (peer.set-input-timeout! (timeout->deadline 60))
              (unless (equal? (read-agent-message peer) [expected])
                (raise-io-error restart-running! "unexpected restart handshake" expected))
              (peer.set-input-timeout! !NoTimeout)
              (proc peer))
            (peer.close))))
      (def (unlock (peer : StreamSocket))
        (if secret
          (begin
            (write-agent-message peer ["unlock" (u8vector-length secret)])
            (using (writer (peer.writer) : Writer) (writer.write secret)))
          (write-agent-message peer ["host-credential"]))
        (read-agent-message peer))
      (unwind-protect!
        (if (control-flag home "restart")
          (begin
            (with-peer "prepare" void)
            (with-peer "start"
              (lambda ((peer : StreamSocket))
                (switch!)
                (match (unlock peer)
                  (["ready"] (void))
                  (["failed" message]
                   (restore!)
                   (write-agent-message peer ["retry"])
                   (with-peer "start"
                     (lambda (retry)
                       (unless (equal? (unlock retry) '("ready"))
                         (raise-context-error restart-running! "previous release failed to restart"))))
                   (restored!)
                   (raise-context-error restart-running! "replacement failed before readiness" message))
                  (else (raise-io-error restart-running! "unexpected readiness reply"))))))
          (begin
            ;; A pre-handoff runner can upgrade once through its shutdown protocol.
            (stop-deployed-server! home)
            (switch!)
            (start! home secret)))
        (listener.close)
        (delete-file path)))))

(def (previous-path home) (path-expand "deploy/previous" home))

(def (recover! home passphrase (resume? #t))
  (with ([old next running . history] (read-config-object (journal-path home)))
    (let (live? (and running (running? home) (not (runtime-changed? old next))))
      (unless live? (stop-deployed-server! home))
      (install-files! home (managed-files next) (managed-files old) live?)
      (when (and resume? running (not live?)) (start! home passphrase)))
    (write-config-object! home (state-path home) old)
    (when (pair? history)
      (cond
       ((car history) => (cut write-config-object! home (previous-path home) <>))
       ((file-exists? (previous-path home)) (delete-file (previous-path home)))))
    (delete-file (journal-path home))))

;; A service manager owns the foreground process. Recover a pending activation
;; before cold boot without spawning a detached copy of the old server.
(def (prepare-deployed-boot! (home : :string) (secret : :u8vector))
  => :void
  (with-home-lock home "deploy/lock" (cut prepare-boot! home secret)))

(def (prepare-boot! home secret)
  (when (running? home)
    (raise-context-error prepare-deployed-boot! "server is already running" home))
  (when (file-exists? (journal-path home))
    (call-with-server-keystore home secret void)
    (recover! home secret #f))
  (unless (file-exists? (path-expand "deploy/active" home))
    (raise-context-error prepare-deployed-boot! "server has no active deployment" home)))

(def (start-deployed-server! (directory : :string) (operator : :string) (secret : :u8vector))
  => :string
  (let (home (path-expand directory))
    (with-home-lock home "deploy/lock"
      (lambda ()
        (using (revision (revision-at home operator) : Revision)
          (prepare-boot! home secret)
          (start! home secret)
          revision.did)))))

(def (deployed-server-status (directory : :string))
  => :list
  (let (home (path-expand directory))
    (with-home-lock home "deploy/lock"
      (lambda ()
        (using (config (read-server-config home) : ServerConfig)
          (let (active (path-expand "deploy/active" home))
            [[name: config.name] [did: config.identity] [home: home]
             [state: (if (running? home) 'running 'stopped)]
             [release: (and (file-exists? active) (read-config-object active))]
             [pending: (file-exists? (journal-path home))]]))))))

;; The journal saves rollback history too: a failed revert must remain retryable.
(def (activate! home old next secret running start? started)
  (let ((previous (and (file-exists? (previous-path home)) (read-config-object (previous-path home))))
        (live? (and running (not (runtime-changed? old next))))
        (restored? #f))
    (def (switch!) (install-files! home (managed-files old) (managed-files next) live?))
    (write-config-object! home (journal-path home) [old next running previous])
    (try
     (if (and running (not live?))
       (restart-running! home secret switch!
         (cut install-files! home (managed-files next) (managed-files old) #f)
         (cut set! restored? #t))
       (begin
         (switch!)
         (when (and start? (not live?)) (start! home secret started))))
     (write-config-object! home (previous-path home) old)
     (write-config-object! home (state-path home) next)
     (delete-file (journal-path home))
     (catch (e)
       (if restored? (delete-file (journal-path home)) (recover! home secret))
       (raise e)))))

(def (restart-deployed-server! (directory : :string) (operator : :string) (secret :? :u8vector := #f))
  => :string
  (let (home (path-expand directory))
    (with-home-lock home "deploy/lock"
      (lambda ()
        (using (revision (revision-at home operator) : Revision)
          (if secret
            (call-with-server-keystore home secret void)
            (unless (deployed-server-credential? home)
              (raise-context-error restart-deployed-server! "server needs an unlock credential")))
          (when (file-exists? (journal-path home))
            (unless secret (raise-context-error restart-deployed-server! "deploy to recover interrupted activation"))
            (recover! home secret))
          (unless (running? home) (raise-context-error restart-deployed-server! "server is stopped" home))
          (restart-running! home secret void void void)
          revision.did)))))

(def (revert-server! (directory : :string) (operator : :string) (secret : :u8vector))
  => :string
  (let (home (path-expand directory))
    (with-home-lock home "deploy/lock"
      (lambda ()
        (revision-at home operator)
        (call-with-server-keystore home secret void)
        (when (file-exists? (journal-path home)) (recover! home secret))
        (using ((old (revision-at home operator) : Revision)
                (previous (and (file-exists? (previous-path home))
                               (read-config-object (previous-path home))) :? Revision))
          (unless (and previous previous.code)
            (raise-context-error revert-server! "no previous complete release" home))
          (let* ((pointer (aget "deploy/active" previous.content))
                 (id (read-config-object (blob-path home pointer)))
                 (root (release-directory home id))
                 (running (running? home)))
            (using (release (read-config-object (path-expand "release" root)) : ServerRelease)
              (unless (equal? id (release-id release))
                (raise-context-error revert-server! "retained release identity mismatch" id))
              (verify-server-release! root release))
            (let (before (managed-files old))
              (verify-files! home before before (paths before (managed-files previous))))
            (activate! home old previous secret running running close-port)
            old.did))))))

(def (deploy-server! (directory : :string) (release : ServerRelease) (sources : HashTable)
                     (operator : :string) (passphrase : :u8vector)
                     registry: (registry :? :list := #f)
                     registries: (routes : :list := [])
                     aliases: (aliases :~ (list-of? string?) :- :list := [])
                     started: (started : :procedure := close-port))
  => :string
  (let (home (path-expand directory))
    (unless (file-exists? home)
      (desired home release operator operator aliases [])
      (initialize! home release operator passphrase))
    (with-home-lock home "deploy/lock"
      (lambda ()
        (revision-at home operator)
        ;; Verify the credential before disturbing a running Server.
        (call-with-server-keystore home passphrase void)
        ;; Older callers pass one route with a single alias.
        (when registry (set! routes (cons registry routes)))
        (when (file-exists? (journal-path home)) (recover! home passphrase))
        (using (old (revision-at home operator) : Revision)
          (let* ((registries
                  (if (null? routes)
                    (provisioned-registries home old)
                    (call-with-server-address-book home
                      (lambda ((resolver : Resolver))
                        (map (match <> ([names did addresses]
                                        (resolver.add-host! did (map string->address addresses)
                                                            aliases: (if (string? names) [names] names))
                                        (Handle did actor:/ensemble/resolver)))
                             routes)))))
                 ((values next files)
                  (desired home release old.did operator
                           (delete-duplicates/hash (append (or old.aliases []) aliases) from-end?: #t)
                           registries)))
            (using (next : Revision)
              (let* ((before (managed-files old)) (after (managed-files next))
                     (root (release-directory home (release-id release))) (running (running? home))
                     (unchanged? (and (not (runtime-changed? old next))
                                      (equal? before after)
                                      (equal? (or old.aliases []) next.aliases)
                                      (equal? (provisioned-registries home old) next.registries))))
                (verify-files! home before before (paths before after))
                (if (file-exists? root)
                  (verify-server-release! root release)
                  (begin
                    (create-directory* (path-directory root) #o700)
                    (publish-server-release! release sources root)))
                (cond
                 (unchanged?
                  (unless running (start! home passphrase started)))
                 (else
                  (for (item (or release.content []) : ReleaseFile)
                    (let (blob (blob-path home item.digest))
                      (unless (equal? (file-hash blob) item.digest)
                        (copy-release-file! (subpath root "content" item.digest) blob item.digest))))
                  (for (entry files)
                    (with ([name bytes] entry)
                      (save-blob! home (blob-path home (checksum bytes)) bytes)))
                  (activate! home old next passphrase running #t started)))
                old.did))))))))
