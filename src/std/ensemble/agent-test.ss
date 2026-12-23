;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/error
        :std/io
        :std/io/tempfile
        :std/net/address
        :std/os/signal
        :std/source
        :std/time/time
        :std/ensemble/keystore
        :std/ensemble/client/util
        :std/ensemble/ucan/ext
        :std/ensemble/ucan/util
        :std/ensemble/ucan/interface
        :std/ensemble/ucan/cap
        ./auth
        ./agent
        ./agent/proto
        ./agent/server)
(export agent-test main)

;; Run the real listener in a separate process with a deterministic approval UI.
;; The unlock UI consents only on its first invocation.
(def (main home socket phase)
  (def unlocked? #f)
  (call-with-client-keystore home #u8(1)
    (lambda (keys)
      (run-agent home socket keys
        (lambda (did protocols expiry (target #f) (required #f) (description #f))
          (when (and target (not (equal? target (ClientConfig-identity (read-client-config home)))))
            (raise-bad-argument main "unexpected target"))
          (when (and target (not (equal? description "(inspect site)")))
            (raise-bad-argument main "missing caller context"))
          (values (cond
                   (target ["/sys"])
                   ((member "/reject-unrelated" protocols) ["/sys"])
                   (else (filter (cut equal? <> "/sys/inspect") protocols)))
                  (1- expiry)))
        (lambda (name did saved?)
          (cond
           (saved? (values #t 'session))
           ((equal? phase "reopen") (values #f 'once))
           ((equal? name "durable") (values (u8vector 3) 'profile))
           (else
            (let (already? unlocked?)
              (set! unlocked? #t)
              (values (and (not already?) (u8vector 2)) 'session)))))
        (cut equal? <> "generated")
        confirm-trust: (lambda (tokens)
                        (andmap (lambda ((t : Token)) (equal? t.protocol "/sys/inspect")) tokens))
        confirm-create-store: (cut equal? <> "server/dev")
        confirm-server: (lambda (slot target create?) (string-prefix? "server/prod/" slot))
        store-password: (lambda (op prefix path) (and (equal? prefix "server/prod") (u8vector 55)))))))

(def (call-with-test-agent home socket phase proc)
  (let (child (open-process
               [path: (path-expand "~~bin/gxi")
                arguments: ["-e" (object->string
                                   `(set-load-path! (append (load-path)
                                                      (list ,(path-expand "../.." (this-source-directory))))))
                            ":std/ensemble/agent-test" home socket phase]
                stderr-redirection: #f]))
    (unwind-protect!
      ;; Cold-loading individual .o1 bundles under macOS dyld/AMFI can exceed 15s.
      (let loop ((deadline (+ (current-time-seconds) (cond-expand (darwin 45) (else 15)))))
        (cond
         ((file-exists? socket) (proc))
         ((time-seconds-before? deadline) (thread-sleep! .05) (loop deadline))
         (else (raise-timeout agent-test "agent failed to start"))))
      (ignore-errors (kill (process-pid child) SIGTERM))
      (process-status child)
      (close-port child))))

(def agent-test
  (test-suite "Local operator agent"
    (test-case "client controls request duration dynamically"
      (check (current-grant-duration) => 3600)
      (with-grant-duration "15m"
        (check (current-grant-duration) => 900)
        (with-grant-duration "250ms"
          (check (current-grant-duration) => 1/4))
        (check (current-grant-duration) => 900))
      (check-exception (with-grant-duration 0 (void)) ContractViolation?)
      (check (current-grant-duration) => 3600))
    (test-case "signed subset, refusal, version check and scoped console unlock"
      (call-with-temporary-directory "agent-"
        (lambda (root)
          (let* ((home (profile-directory "work" root))
                 (console (profile-console-directory home "inventory"))
                 (socket (path-expand "agent.sock" home))
                 (operator (ClientConfig-identity (create-client! "work" #u8(1) directory: home)))
                 (audience (ClientConfig-identity (create-client! "inventory" #u8(2) directory: console)))
                 (expiry (+ (current-time-seconds) 3600)))
            (create-client! "durable" #u8(3) directory: (profile-console-directory home "durable"))
            (call-with-test-agent home socket "first"
              (lambda ()
                (let-values (((name did) (agent-identity socket)))
                  (check name => "work")
                  (check did => operator))
                (using (peer (unix-connect (UnixAddress socket)) : StreamSocket)
                  (unwind-protect
                    (begin
                      (write-agent-frame peer (string->utf8 "[2,\"identity\"]"))
                      (check (read-agent-message peer) => ["error"]))
                    (peer.close)))
                (let (grants (agent-authorize socket audience ["/sys/inspect" "/sys/exec"] expiry))
                  (check (length grants) => 1)
                  (using (token (car grants) : Token)
                    (check token.type => DELEGATE)
                    (check token.issuer => operator)
                    (check token.audience => audience)
                    (check token.protocol => "/sys/inspect")
                    (check token.expire => (1- expiry))
                    (call-with-client-capabilities home #u8(1)
                      (lambda ((ctx : CapabilityContext))
                        (check (verify-token-signature token ctx) => !VerificationOK)
                        (check (member (token->base64 token) (map token->base64 (ctx.list-tokens true))) ? pair?)))))
                (parameterize ((current-ensemble-auth-context '(inspect site)))
                  (using ((agent (new-profile-auth-agent socket) : AuthAgent)
                          (grant (car (agent.authorize audience
                                        (AuthorizationRequired "inspect" operator "/sys/inspect" (- expiry 60))))
                                 : Token))
                    (check grant.issuer => operator)
                    (check grant.audience => audience)
                    (check grant.subject => operator)
                    (check grant.protocol => "/sys")))
                (check (current-ensemble-auth-context) => #f)
                ;; A foreign operator delegates Inspect to this profile. A console
                ;; can present the resulting chain to peers that trust that operator.
                (call-with-client-capabilities console #u8(2)
                  (lambda ((issuer : CapabilityContext))
                    (let* ((scope "/sys/inspect")
                           (parent (issuer.grant! DELEGATE audience operator scope (- expiry 60)))
                           (encoded (token->base64 parent)))
                      (check-exception
                       (agent-import-grants! socket
                         [encoded (token->base64 (issuer.grant! DELEGATE audience audience scope expiry))])
                       IOError?)
                      (check (length (agent-authorize socket audience [scope] expiry)) => 1)
                      (let (foreign (issuer.grant! DELEGATE audience audience scope expiry subject: operator))
                        (agent-import-grants! socket [(token->base64 foreign)] 'require)
                        (call-with-client-capabilities home #u8(1)
                          (lambda ((ctx : CapabilityContext))
                            (check (map token->base64 (ctx.input-anchors true)) => [(token->base64 foreign)])
                            (check (ctx.output-anchors true) => []))))
                      (agent-import-grants! socket [encoded])
                      (agent-import-grants! socket [encoded])
                      (check (length (agent-authorize socket audience [scope] expiry
                                       required: (- expiry 30)))
                             => 1)
                      (let (grants (agent-authorize socket audience [scope] expiry))
                        (check (map Token-expire grants) => [(1- expiry) (- expiry 60)])
                        (using (child (cadr grants) : Token)
                          (check (token->base64 child.chain) => encoded)
                          (check (issuer.verify child) => !VerificationOK))))))
                (check-exception (agent-authorize socket audience ["/reject-unrelated"] expiry)
                                 IOError?)
                ;; The test operator approves one second less than requested.
                (for-each
                 (lambda (duration)
                   (let* ((start (current-time-seconds))
                          (tokens (if duration
                                    (with-grant-duration duration
                                      (agent-authorize socket audience ["/sys/inspect"]))
                                    (agent-authorize socket audience ["/sys/inspect"])))
                          (seconds (or duration 3600)))
                     (check (<= (+ start seconds -1) (Token-expire (car tokens))
                                (+ (current-time-seconds) seconds)) => #t)))
                 '(#f 900))
                (check-exception (agent-authorize socket audience ["/sys/exec"] expiry) ContextError?)
                (let (borrowed #f)
                  (call-with-agent-unlock socket "inventory"
                    (lambda (bytes)
                      (set! borrowed bytes)
                      (check bytes => #u8(2))))
                  (check borrowed => #u8(0)))
                (check (call-with-agent-unlock socket "inventory" u8vector-copy) => #u8(2))
                (agent-forget! socket "inventory")
                (check-exception (call-with-agent-unlock socket "inventory" void) ContextError?)
                (check (call-with-agent-unlock socket "durable" u8vector-copy) => #u8(3))
                (check-exception (agent-create-console! socket "denied") ContextError?)
                (let (did (agent-create-console! socket "generated"))
                  (check (ClientConfig-identity
                          (read-client-config (profile-console-directory home "generated"))) => did))))
            (let* ((archive (path-expand "export" root)) (second (path-expand "admin2" root))
                   (other-sock (path-expand "second.sock" second)))
              (create-client! "admin2" #u8(1) directory: second)
              (let (secret
                    (call-with-test-agent home (path-expand "export.sock" home) "export"
                      (lambda ()
                        (let* ((socket (path-expand "export.sock" home))
                               (bytes (call-with-agent-server-passphrase socket "prod/web" "deploy" #t u8vector-copy)))
                          (check (u8vector-length bytes) => 32)
                          (check (map car (agent-list-keystores socket)) => ["server"])
                          (agent-new-keystore! socket "server/dev")
                          (check (list-sort string<? (map car (agent-list-keystores socket)))
                                 => ["server" "server/dev"])
                          (call-with-agent-server-passphrase socket "lab/web" "deploy" #t void)
                          ;; A duplicate create cannot bypass the release policy.
                          (check-exception (call-with-agent-server-passphrase socket "lab/web" "deploy" #t void)
                                           AgentDenied?)
                          (agent-export-passphrases! socket "server/prod" archive)
                          bytes))))
                (using (out (open-persistent-keystore archive #u8(55)) : Keystore)
                  (unwind-protect!
                    (begin
                      (check (out.list-passphrases) => ["server/prod/web"])
                      (check (out.list-keys) => []))
                    (out.close)))
                (call-with-test-agent second other-sock "attach"
                  (lambda ()
                    (agent-attach-keystore! other-sock "server/prod" archive)
                    (check (call-with-agent-server-passphrase other-sock "prod/web" "restart" #f u8vector-copy)
                           => secret)
                    (call-with-agent-server-passphrase other-sock "prod/db" "deploy" #t void)))
                (call-with-test-agent second (path-expand "reopen.sock" second) "reopen"
                  (lambda ()
                    (check (call-with-agent-server-passphrase (path-expand "reopen.sock" second)
                             "prod/web" "restart" #f u8vector-copy)
                           => secret)))
                (using (out (open-persistent-keystore archive #u8(55)) : Keystore)
                  (unwind-protect!
                    (check (out.list-passphrases) => ["server/prod/db" "server/prod/web"])
                    (out.close)))))
            (let (socket (path-expand "second.sock" home))
              (call-with-test-agent home socket "reopen"
                (lambda ()
                  (check (call-with-agent-unlock socket "durable" u8vector-copy) => #u8(3))
                  (check-exception (call-with-agent-unlock socket "inventory" void) ContextError?)
                  (call-with-agent-unlock socket "generated"
                    (lambda (bytes)
                      (check (u8vector-length bytes) => 32)
                      (call-with-client-keystore (profile-console-directory home "generated")
                                                bytes (lambda (_) (void))))))))
            root))))))
