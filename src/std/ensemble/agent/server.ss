;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The foreground agent owns a profile's capability context and approval UI.
(import :std/error
        :std/io
        :std/os/fcntl
        :std/net/address
        :std/time/time
        :std/time/timeout
        :std/number/misc
        (only-in :std/list/list append-map)
        :std/crypto/pkey
        :std/ensemble/keystore
        (only-in :std/ensemble/ucan/cap capability-includes? verify-token)
        :std/ensemble/ucan/context
        :std/ensemble/client/util
        :std/ensemble/ucan/did
        :std/ensemble/ucan/interface
        :std/ensemble/ucan/ext
        :std/ensemble/ucan/util
        (only-in :std/ensemble/keystore/crypto wipe-keystore-bytes!)
        ../agent
        ./proto
        ./stores)
(export run-agent)

(defstruct unlock-entry
  ((did   : :string)
   (path  : :string)
   (bytes :? :u8vector))
  final: #t transparent: #f)

(def (forget! cache name)
  (cond ((hash-get cache name)
         => (lambda ((entry : unlock-entry))
              (hash-remove! cache name)
              (when entry.bytes (wipe-keystore-bytes! entry.bytes))))))

;; approve returns the selected protocols and absolute expiry as two values.
;; Only the local approval callback can widen a requested scope to an ancestor.
(def (authorize (ctx : CapabilityContext) operator approve peer did protocols expiry target required description)
  (unless (and (or (not target) (and (string? target) (canonical-did? target)))
               (or (not required) (uint64? required))
               (or (not description) (string? description))
               (string? did) (canonical-did? did)
               (list? protocols) (pair? protocols) (<= (length protocols) 64)
               (andmap (lambda (p) (and (string? p) (string-prefix? "/" p)
                                        (<= (string-length p) 512))) protocols)
               (uint64? expiry) (time-seconds-before? expiry))
    (raise-bad-argument authorize "invalid grant request"))
  (let-values (((selected until)
                (if (or target required description)
                  (approve did protocols expiry target required description)
                  (approve did protocols expiry))))
    (if (null? selected)
      (write-agent-message peer ["denied"])
      (begin
        (unless (and (uint64? until) (<= until expiry) (time-seconds-before? until)
                     (andmap (lambda ((scope : :string))
                               (ormap (cut capability-includes? scope <>) protocols))
                             selected)
                     (<= (length selected) (length protocols)))
          (raise-bad-argument authorize "invalid approved scopes or expiry"))
        (let* ((grants (append-map
                        (lambda (p)
                          (ctx.provide-delegate! operator did p until subject: (or target "*") min-expire: (or required 0)))
                        selected))
               (tokens (if (pair? (cdr selected)) (order-auth-tokens grants) grants)))
          (for-each (lambda (token) (ctx.save-token! token)) tokens)
          (write-agent-message peer (cons "ok" (map token->base64 tokens))))))))

;; Input anchors establish trust. Output delegations must be usable by this profile.
(def (import-grants! (ctx : CapabilityContext) operator kind encoded confirm)
  (let (tokens (map base64->token encoded))
    (unless (and (pair? tokens)
                 (andmap (lambda ((t : Token))
                           (and (or (equal? kind "require")
                                    (and (fx= t.type DELEGATE)
                                         (or (equal? t.audience operator) (equal? t.audience "*"))))
                                (!VerificationOK? (verify-token t ctx))))
                         tokens))
      (raise-bad-argument import-grants! "invalid capability anchors" kind))
    (cond
     ((equal? kind "provide")
      (for-each (lambda (token) (ctx.add-output-anchor! token)) tokens)
      #t)
     ((confirm tokens)
      (for-each (lambda (token) (ctx.add-input-anchor! token)) tokens)
      #t)
     (else #f))))

(def (verified? home bytes)
  (call-with-client-keystore home bytes (lambda (_) #t)))

(def (send-unlock peer bytes)
  (write-agent-message peer ["ok"])
  (write-agent-frame peer bytes))

(def (console-slot name)
  (string-append "console/" name))

;; Persist the random passphrase before publishing the console home. A crash
;; cannot leave a usable generated console whose only passphrase was in RAM.
(def (create-console home name (keys : Keystore))
  (when (file-exists? home #f)
    (raise-context-error create-console "console home already exists" name))
  (using (key (generate-ed25519-key) : PrivKey)
    (unwind-protect!
      (let (secret (or (keys.create-passphrase! (console-slot name))
                        (raise-context-error create-console "console credential name is already in use" name)))
        (unwind-protect!
          (ClientConfig-identity (create-client! name secret directory: home key: key))
          (wipe-keystore-bytes! secret)))
      (foreign-release! key.key))))

;; Verify both stored and session credentials against the current console
;; before release. Consent to release is scoped to this agent session.
(def (unlock profile operator resolve prompt (keys : Keystore) cache peer name)
  (using ((home (resolve profile name) : :string)
          (config (read-client-config home) : ClientConfig)
          (path (path-normalize (client-keystore-path home)) : :string)
          (entry (hash-get cache name) :? unlock-entry))
    (def slot (console-slot name))
    (def (valid? bytes)
      (and bytes (with-catch (lambda (_) #f) (cut verified? home bytes))))
    (unless (and (equal? config.name name)
                 (not (equal? config.identity operator))
                 (not (equal? path (path-normalize (client-keystore-path profile)))))
      (raise-bad-argument unlock "expected a separate named console" name))
    (let* ((named (keys.get-passphrase slot))
           (stored (or named (keys.get-passphrase (console-slot config.identity)))))
      (unwind-protect!
        (let* ((cached (and entry (equal? entry.did config.identity) (equal? entry.path path)
                            (or entry.bytes stored)))
               (saved? (and (valid? stored) #t)))
          (if (and cached (if (eq? cached stored) saved? (valid? cached)))
            (send-unlock peer cached)
            (begin
              (forget! cache name)
              (let-values (((answer mode) (prompt name config.identity saved?)))
                (if answer
                  (let (bytes (if (and saved? (eq? answer #t)) stored (: answer :u8vector)))
                    (unwind-protect!
                      (begin
                        (unless (eq? bytes stored) (verified? home bytes))
                        (unless (memq mode '(profile session once))
                          (raise-bad-argument unlock "invalid retention choice"))
                        (when (or (and (eq? mode 'profile) (not (eq? bytes named)))
                                  (and (eq? bytes stored) (not named)))
                          (keys.put-passphrase! slot bytes))
                        (unless (eq? mode 'once)
                          (hash-put! cache name
                            (unlock-entry config.identity path
                              (and (eq? mode 'session) (not (eq? bytes stored)) (u8vector-copy bytes)))))
                        (send-unlock peer bytes))
                      (unless (eq? bytes stored) (wipe-keystore-bytes! bytes))))
                  (write-agent-message peer ["denied"]))))))
        (when stored (wipe-keystore-bytes! stored))))))

(def (server-passphrase stores peer name target create? confirm)
  (let (slot (string-append "server/" name))
    (using (keys (profile-passphrase-store stores slot create?) : Keystore)
      (cond
       ((and create? (keys.create-passphrase! slot))
        => (lambda (bytes)
             (unwind-protect! (send-unlock peer bytes) (wipe-keystore-bytes! bytes))))
       ((confirm slot target #f)
        (let (bytes (keys.get-passphrase slot))
          (unless bytes
            (raise-context-error server-passphrase "server credential is absent" slot))
          (unwind-protect! (send-unlock peer bytes) (wipe-keystore-bytes! bytes))))
       (else (write-agent-message peer ["denied"]))))))

;; A single accept loop serializes terminal decisions. Deadlines apply to
;; socket IO, never to time spent deciding in the operator's terminal.
(def (serve profile (config : ClientConfig) stores ctx approve prompt confirm-create confirm-server confirm-create-store confirm-trust store-password resolve cache (peer : StreamSocket))
  (try
   (peer.set-input-timeout! (timeout->deadline 10))
   (let (request (read-agent-message peer))
     (peer.set-output-timeout! (IOTimeout 10))
     (match request
       (["identity"] (write-agent-message peer ["ok" config.name config.identity]))
       (["authorize" did protocols expiry]
        (authorize ctx config.identity approve peer did protocols expiry #f #f #f))
       (["authorize" did protocols expiry target required description]
        (authorize ctx config.identity approve peer did protocols expiry target required description))
       (["import-grants" (and kind (or "require" "provide")) (? list? encoded)]
        (write-agent-message peer
          (if (import-grants! ctx config.identity kind encoded confirm-trust) ["ok"] ["denied"])))
       (["list-keystores"] (write-agent-message peer (cons "ok" (list-profile-stores stores))))
       (["new-keystore" (? credential-prefix? prefix)]
        (if (confirm-create-store prefix)
          (begin (new-profile-store! stores prefix) (write-agent-message peer ["ok"]))
          (write-agent-message peer ["denied"])))
       (["server-passphrase" (? server-credential-name? name) (? string? target) (? boolean? create?)]
        (server-passphrase stores peer name target create? confirm-server))
       ([(and (or "attach-keystore" "export-passphrases") op) (? credential-prefix? prefix) (? string? path)]
        (let (bytes (store-password op prefix path))
          (if bytes
            (unwind-protect!
              (begin
                ((if (equal? op "attach-keystore") attach-profile-store! export-profile-passphrases!)
                 stores prefix path bytes)
                (write-agent-message peer ["ok"]))
              (wipe-keystore-bytes! bytes))
            (write-agent-message peer ["denied"]))))
       (["create-console" (? string? name)]
        (unless (client-name? name) (raise-bad-argument create-console "invalid console name"))
        (if (confirm-create name)
          (write-agent-message peer ["ok" (create-console (resolve profile name) name (profile-passphrase-store stores (console-slot name)))])
          (write-agent-message peer ["denied"])))
       (["unlock" (? string? name)]
        (unless (client-name? name) (raise-bad-argument unlock "invalid console name"))
        (unlock profile config.identity resolve prompt (profile-passphrase-store stores (console-slot name)) cache peer name))
       (["forget" (? string? name)]
        (forget! cache name)
        (write-agent-message peer ["ok"]))
       (else (raise-bad-argument run-agent "invalid request"))))
   (catch (e)
     ;; Wire diagnostics must never serialize an exception's secret irritants.
     (ignore-errors (write-agent-message peer ["error"])))
   (finally (peer.close))))

(def (run-agent (profile : :string)
                (path    : :string)
                (keys    : Keystore)
                (approve : :procedure)
                (prompt  : :procedure)
                (confirm-create : :procedure)
                confirm-trust: (confirm-trust : :procedure := (lambda (_) #f))
                confirm-server: (confirm-server : :procedure := (lambda _ #f))
                confirm-create-store: (confirm-create-store : :procedure := (lambda _ #f))
                store-password: (store-password : :procedure := (lambda _ #f))
                console-directory: (resolve : :procedure := profile-console-directory))
  => :void
  (def config (read-client-config profile))
  (def cache (make-hash-table))
  (create-directory* (path-directory (path-expand path)) #o700)
  (check-agent-directory! path)
  (unless (file-exists? (client-capability-db-path profile))
    (raise-context-error run-agent "missing profile capability database"))
  (using (lock (open-file-writer/lock (string-append path ".lock") 0
                 flags: (fxior O_CREAT O_NOFOLLOW) mode: #o600)
               : Closer)
    (unwind-protect!
      (begin
        (when (file-exists? path #f)
          (unless (eq? (file-info-type (file-info path #f)) 'socket)
            (raise-io-error run-agent "expected an agent socket" path))
          (delete-file path))
        (using (listener (unix-listen (UnixAddress path)) : ServerSocket)
          (unwind-protect!
            (using (ctx (open-capability-context (client-capability-db-path profile) keys)
                        : CapabilityContext)
              (unwind-protect!
                (call-with-profile-stores profile keys
                  (lambda (stores)
                    (while #t
                      (serve profile config stores ctx approve prompt confirm-create confirm-server
                             confirm-create-store confirm-trust store-password resolve cache (listener.accept)))))
                (ctx.close)))
            (listener.close)
            (delete-file path))))
      (for-each (cut forget! cache <>) (hash-keys cache))
      (lock.close))))
