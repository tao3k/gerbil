;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :gerbil/expander
        :std/error
        :std/iter
        :std/ensemble/agent
        :std/ensemble/client
        (only-in :std/ensemble/client/console inspect lookup repl shell shell-script shell-pipe list-logs get-log tail-log
                 for-each-log-match print-console-result current-console-terminal? console-read-eval-loop)
        (only-in :std/ensemble/client/shell ShellResult)
        (only-in :std/ensemble/svc/sys/exec/interface ExecutionExit)
        (only-in :std/ensemble/svc/sys/logger/interface LogMatch sink:/system/log/rotate)
        (only-in ./addr display-contact)
        ./common)
(export run-console call-with-console-client client-inspect client-lookup client-repl client-shell
        client-logs-list client-logs-get client-logs-tail client-logs-search)

(def (eval-console-form form)
  (call-with-values (cut eval-syntax form)
    (lambda results
      (for-each (lambda (value) (unless (void? value) (print-console-result value))) results))))

(def (console-prompt)
  (console-read-eval-loop "ensemble> "
    (lambda (quit)
      (let (form (read-syntax))
        (when (or (eof-object? form) (equal? (syntax->datum form) '(unquote q)))
          (quit (void)))
        (eval-console-form form)))))

(def (create-profile-console! (profile : ClientConfig) socket name)
  (begin0 (agent-create-console! socket name)
    (parameterize ((current-output-port (current-error-port)))
      (displayln "Created console " name " in profile " profile.name "."))))

(def (open-profile-console profile directory socket name)
  (let (home (profile-console-directory directory name))
    (when (and (equal? name "default") (not (file-exists? home #f)))
      (try (create-profile-console! profile socket name)
           (catch (IOError? e)
             ;; Another first-time caller may have provisioned the same console.
             (unless (file-exists? (client-config-path home)) (raise e)))))
    (call-with-agent-unlock socket name
      (lambda (secret) (new-client home secret profile: profile)))))

(def (call-with-console-client opt proc)
  (if (hash-get opt 'no-tty)
    (try (run-with-console-client opt proc)
         (catch (e)
           (display-exception e (current-error-port))
           (force-output (current-error-port))
           (exit 1)))
    (run-with-console-client opt proc)))

(def (run-with-console-client opt proc)
  (when (and (hash-get opt 'ephemeral) (hash-get opt 'console))
    (raise-bad-argument run-console "--ephemeral and --console are mutually exclusive"))
  (when (and (hash-get opt 'new)
             (ormap (cut hash-get opt <>) '(console ephemeral script cached-only)))
    (raise-bad-argument run-console "--new NAME by itself"))
  (let-values (((profile directory) (existing-profile opt)))
    (using (profile : ClientConfig)
      (let (socket (or (hash-get opt 'agent-socket) (agent-socket-path profile.name directory)))
        (let-values (((name did) (agent-identity socket)))
          (unless (and (equal? name profile.name) (equal? did profile.identity))
            (raise-context-error run-console "agent belongs to a different operator profile" name did)))
        (cond
         ((hash-get opt 'new)
          => (lambda (name)
               (displayln (create-profile-console! profile socket name))))
         (else
          (using (client
                  (if (hash-get opt 'ephemeral)
                    (new-ephemeral-client directory)
                    (open-profile-console profile directory socket (or (hash-get opt 'console) "default")))
                  : Client)
            (unwind-protect!
              (let (failure #f)
                (begin0
                  (with-client client
                    (lambda ()
                      (try (proc profile client)
                           (catch (e) (set! failure e))))
                    agent: (and (not (hash-get opt 'cached-only)) (new-profile-auth-agent socket)))
                  (when failure (raise failure))))
              (client.close)))))))))

(def (run-console opt)
  (call-with-console-client opt
    (lambda ((profile : ClientConfig) (client : Client))
      (gerbil-load-expander!)
      (parameterize ((current-expander-context (make-top-context))
                     (current-console-terminal? (not (hash-get opt 'no-tty))))
        (eval-syntax '(import :gerbil/base :std/ensemble/client/console))
        (eval-syntax `(def operator-did ,profile.identity))
        (eval-syntax `(def session-did ,(client.identity)))
        (cond
         ((hash-get opt 'script) => (lambda (path)
                                     (for-each (if (current-console-terminal?) eval-syntax eval-console-form)
                                               (read-syntax-from-file path))))
         (else
          (when (current-console-terminal?)
            (displayln "Operator " profile.name " " profile.identity)
            (displayln "Session " (client.identity)))
          (console-prompt)))))))

(defrule (with-command-client opt body ...)
  (call-with-console-client opt (lambda (_profile _client) body ...)))

(def (client-inspect opt)
  (with-command-client opt
    (print-console-result
     (apply inspect (hash-ref opt 'server) (string->symbol (or (hash-get opt 'query) "info"))
            (hash-ref opt 'path [])))))

(def (client-lookup opt)
  (with-command-client opt
    (let ((alias (hash-ref opt 'alias)) (registry (hash-get opt 'registry)))
      (for-each (match <> ([did addresses] (display-contact did addresses)))
                (if registry (lookup registry alias) (lookup alias))))))

(def (client-repl opt)
  (with-command-client opt
    (parameterize ((current-console-terminal? (not (hash-get opt 'no-tty))))
      (repl (hash-ref opt 'server) check-version: (not (hash-get opt 'ignore-version))))))

(def (shell-exit-code (status : ExecutionExit))
  (or status.code (+ 128 status.signal)))

(def (client-shell opt)
  (let* ((server (hash-ref opt 'server))
         (program (or (hash-get opt 'program) "/bin/sh"))
         (scripts (hash-ref opt 'scripts []))
         (arguments (hash-ref opt 'arguments []))
         (code
          (with-command-client opt
            (let/cc finished
              (for (path scripts)
                (let (code (shell-exit-code (shell-script server path program arguments: arguments)))
                  (unless (zero? code) (finished code))))
              (cond
               ((and (pair? scripts) (not (hash-get opt 'interactive))) 0)
               ((hash-get opt 'no-tty)
                (shell-exit-code (shell-pipe server program arguments: arguments)))
               (else
                (using (result (shell server program arguments: arguments) : ShellResult)
                  (if result.exit (shell-exit-code result.exit) 0))))))))
    (unless (zero? code) (exit code))))

(def (log-sink opt)
  (or (hash-get opt 'sink) sink:/system/log/rotate))

(def (client-logs-list opt)
  (with-command-client opt
    (for-each print-console-result (list-logs (hash-ref opt 'server) (log-sink opt)))))

(def (client-logs-get opt)
  (with-command-client opt
    (get-log (hash-ref opt 'server) (hash-ref opt 'file) (log-sink opt))))

(def (client-logs-tail opt)
  (with-command-client opt
    (tail-log (hash-ref opt 'server) (hash-ref opt 'file) (hash-ref opt 'lines)
              (log-sink opt) follow: (and (hash-get opt 'follow) #t))))

(def (client-logs-search opt)
  (with-command-client opt
    (for-each-log-match
     (lambda ((entry : LogMatch))
       (displayln entry.name ":" entry.line ":" entry.text))
     (hash-ref opt 'server) (hash-ref opt 'pattern) (log-sink opt))))
