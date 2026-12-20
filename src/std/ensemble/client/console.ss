;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Operations available to interactive Ensemble consoles and scripts.
(import (only-in :gerbil/expander syntax->datum)
        :std/actor
        :std/error
        (only-in :std/format FormatOpt current-format-opt pretty-object)
        :std/interface
        :std/io
        :std/sync/channel
        :std/sync/threads
        (only-in :std/ensemble/agent with-grant-duration)
        (only-in :std/ensemble/auth current-ensemble-auth-context)
        :std/ensemble/client/interface
        (only-in :std/ensemble/host/interface Host Host-resolver Resolver Resolver-lookup-hosts
                 Resolver-lookup-addresses)
        :std/ensemble/client/repl
        :std/ensemble/client/repl/logs
        :std/ensemble/client/shell
        :std/ensemble/server/definition
        :std/ensemble/svc/sys/exec/client
        :std/ensemble/svc/sys/exec/interface
        :std/ensemble/svc/sys/loader/client
        :std/ensemble/svc/sys/loader/interface
        :std/ensemble/svc/sys/logger/client
        :std/ensemble/svc/sys/logger/interface
        :std/ensemble/svc/sys/repl/client
        (only-in :std/ensemble/svc/sys/repl/code repl-result-values)
        :std/ensemble/svc/sys/repl/interface
        :std/ensemble/svc/sys/resolver/client
        (only-in :std/ensemble/svc/sys/resolver/interface actor:/sys/resolver)
        :std/ensemble/svc/sys/inspect/client
        :std/ensemble/svc/sys/inspect/interface
        :std/ensemble/ucan/did)
(export lookup inspect repl shell shell-script shell-pipe list-logs get-log tail-log for-each-log-match
        with-grant-duration current-ensemble-client
        console-peer attach-piped-execution print-console-result
        current-console-terminal? console-read-eval-loop)

(def console-format-options (FormatOpt class-names: #t vertical-slots: #t))

(def (print-console-result (value : :t))
  => :void
  (with-buffered-writer (writer (current-output-port))
    (pretty-object writer value (or (current-format-opt) console-format-options)))
  (newline))

(defrule (server-target? value)
  (or (string? value) (ServerDefinition? value)))

(def (target-name (target :~ server-target?))
  => :string
  (if (string? target) target
    (using (target :- ServerDefinition) target.settings.name)))

(def (console-peer (client : Client) (target : :string))
  => :string
  (if (string-prefix? did-key-prefix target)
    (normalize-did target)
    (using ((host (client.host) : Host)
            (resolver (host.resolver) : Resolver))
      (match (resolver.lookup-hosts target limit: 2)
        ([did] (: did :string))
        ([] (raise-context-error inspect "unknown server alias" target))
        (else (raise-context-error inspect "ambiguous server alias" target))))))

;; Return each matching DID with its announced addresses. Saving a static
;; contact is an explicit operator action through addr set.
(def (lookup (target :~ server-target?)
             (query  :~ (maybe server-target?) := #f))
  => :list
  (using ((client (current-ensemble-client) : Client)
          (name (target-name target) : :string)
          (alias (and query (target-name query)) :? :string))
    (parameterize ((current-ensemble-auth-context (if alias ['lookup name alias] ['lookup name])))
      (using (resolver
              (if alias
                (new-resolver-client (Handle (console-peer client name) actor:/sys/resolver))
                (using (host (client.host) : Host) (host.resolver)))
              : Resolver)
        (map (lambda (did) [did (resolver.lookup-addresses did)])
             (resolver.lookup-hosts (or alias name)))))))

(def (inspect (server :~ server-target?)
              (query :~ (one-of info services actors connections streams platform system configure-command status supervision) := 'info)
              . path)
  (case query
    ((status) (unless (and (pair? path) (null? (cdr path)) (string? (car path)))
                (raise-bad-argument inspect "status takes one service name" path)))
    ((supervision) (unless (andmap string? path)
                     (raise-bad-argument inspect "supervision path of service names" path)))
    (else (unless (null? path) (raise-bad-argument inspect "query takes no arguments" query))))
  (using ((client (current-ensemble-client) : Client)
          (target (target-name server) : :string))
    (parameterize ((current-ensemble-auth-context ['inspect target query]))
      (using (remote (new-inspect-client (Handle (console-peer client target) actor:/sys/inspect))
                     : Inspect)
        (case query
          ((status)            (remote.status (car path)))
          ((supervision)       (remote.supervision path))
          ((info)              (remote.info))
          ((services)          (remote.services))
          ((actors)            (remote.actors))
          ((connections)       (remote.connections))
          ((streams)           (remote.streams))
          ((platform)          (remote.platform))
          ((system)            (remote.system))
          ((configure-command) (remote.configure-command)))))))

(def (call-with-shell-exec server context proc)
  (using ((client (current-ensemble-client) : Client)
          (target (target-name server) : :string))
    (parameterize ((current-ensemble-auth-context ['shell target context ...]))
      (proc (new-exec-client (Handle (console-peer client target) actor:/sys/exec))))))

(def (shell (server :~ server-target?)
            (program : :string := "/bin/sh")
            arguments: (arguments :~ (list-of? string?) :- :list := []))
  (call-with-shell-exec server [program arguments ...]
    (lambda (exec) (attach-shell (start-shell exec program arguments: arguments)))))

;; Drain both outputs while writing stdin. The remote process can finish
;; while our input worker is still waiting on a local pipe.
(def (copy-process-io (job    : Execution)
                      (io     : ExecutionIO)
                      (source : Reader))
  => ExecutionExit
  (def done (make-channel))
  (def workers (make-thread-group 'shell-io))
  (def (pump! name proc)
    (spawn-thread
     (lambda ()
       (unwind-protect! (proc) (channel-put done (current-thread))))
     name workers))
  (unwind-protect
    (let ((out (pump! 'shell-stdout
                 (cut copy-output-thread (io.stdout) (current-output-port))))
          (err (pump! 'shell-stderr
                 (cut copy-output-thread (io.stderr) (current-error-port)))))
      (pump! 'shell-stdin
        (lambda ()
          (using (stdin (io.stdin) : Writer)
            (io-copy! source stdin)
            (stdin.close))))
      (let drain ((outputs [out err]))
        (if (null? outputs)
          (job.wait)
          (let (worker (channel-get done))
            (thread-join!/error worker)
            (drain (filter (lambda (output) (not (eq? output worker))) outputs))))))
    (unwind-protect!
      (io.close)
      (thread-group-kill! workers))))

(def (attach-piped-execution (job : Execution) (resume :? ExecutionPosition := #f))
  => ExecutionExit
  (: (with-buffered-reader (source (current-input-port))
       (copy-process-io job (job.attach resume: resume) source))
     ExecutionExit))

(def (run-piped-program (exec : Exec) program arguments source)
  => ExecutionExit
  (using (job (exec.execute (ExecParams program: program arguments: arguments)) : Execution)
    (let (io (try (job.attach)
                  (catch (e) (ignore-errors (job.stop)) (raise e))))
      (copy-process-io job io source))))

;; Open the local file before requesting the execution.
(def (shell-script (server  :~ server-target?)
                   (path    :  :string)
                   (program :  :string := "/bin/sh")
                   arguments: (arguments :~ (list-of? string?) :- :list := []))
  => ExecutionExit
  (: (call-with-file-reader path
       (lambda (source)
         (call-with-shell-exec server [program path arguments ...]
           (cut run-piped-program <> program ["-s" "--" arguments ...] source))))
     ExecutionExit))

(def (shell-pipe (server  :~ server-target?)
                 (program :  :string := "/bin/sh")
                 arguments: (arguments :~ (list-of? string?) :- :list := []))
  => ExecutionExit
  (: (with-buffered-reader (source (current-input-port))
       (call-with-shell-exec server [program arguments ...]
         (cut run-piped-program <> program arguments source)))
     ExecutionExit))

(def (call-with-server-logs server operation proc)
  (using (client (current-ensemble-client) : Client)
    (let (target (target-name server))
      (parameterize ((current-ensemble-auth-context [operation target]))
        (let (logger (new-logger (Handle (console-peer client target) actor:/sys/logger)))
          (proc (ReplLogs logger: logger host: (client.host) output: (current-output-port))))))))

(def (list-logs (server :~ server-target?) (sink : :string := sink:/system/log/rotate))
  => :list
  (call-with-server-logs server 'list-logs
    (lambda ((logs : ReplLogs)) (logs.logger.list-logs sink))))

(def (get-log (server :~ server-target?) (file : :string) (sink : :string := sink:/system/log/rotate))
  => :void
  (call-with-server-logs server 'get-log (cut repl-cat-log <> file sink)))

(def (tail-log (server :~ server-target?) (file : :string) (lines : :fixnum := 20)
               (sink : :string := sink:/system/log/rotate) follow: (follow? : :boolean := #f))
  => :void
  (call-with-server-logs server 'tail-log
    (lambda ((logs : ReplLogs))
      (if follow?
        (repl-follow-log logs file lines sink)
        (repl-tail-log logs file lines sink)))))

(def (for-each-log-match (proc : :procedure) (server :~ server-target?) (pattern : :string)
                         (sink : :string := sink:/system/log/rotate))
  => :void
  (call-with-server-logs server 'search-logs
    (lambda ((logs : ReplLogs))
      (unwind-protect
        (let loop ((page (repl-search-logs! logs pattern sink)))
          (using (page : LogSearchPage)
            (for-each proc page.matches)
            (when page.cursor (loop (repl-search-next! logs)))))
        (repl-close-search! logs)))))

(def current-console-terminal? (make-parameter #t))

;; Both prompts read complete forms. A pipeline stops on the first error and
;; can read the result of one form before sending the next.
(def (console-read-eval-loop (prompt : :string) (step : :procedure))
  (let/cc quit
    (while #t
      (if (current-console-terminal?)
        (begin
          (display prompt)
          (force-output)
          (try (step quit)
               (catch (e) (display-exception e (current-error-port)))))
        (step quit))
      (force-output))))

(def (repl-print-result result)
  (cond
   ((EvalResult? result)
    (using (result : EvalResult)
      (cond
       (result.error
        (if (current-console-terminal?)
          (begin (display result.error (current-error-port)) (newline (current-error-port)))
          (raise-io-error repl result.error)))
       ((eq? result.mode 'object)
        (for-each print-console-result (repl-result-values result)))
       (else (for-each (lambda (value) (when value (displayln value))) result.printed)))))
   ((string? result) (displayln result))
   ((not (void? result)) (print-console-result result))))

(def (repl-prompt target frontend)
  (console-read-eval-loop (string-append target "> ")
    (lambda (quit)
      (let (source (repl-read-source))
        (when (eof-object? source) (quit (void)))
        (match (syntax->datum source)
          (['unquote command]
           (when (memq command '(q quit dc disconnect)) (quit (void)))
           (repl-print-result (repl-command frontend command)))
          (else
           (repl-print-result (repl-eval-source frontend source debug: (current-console-terminal?)))))))))

;; Publish each chunk to a downstream pipe even when the remote peer keeps
;; stdout open while waiting for the next request.
(defstruct live-port-writer ((port : :port)))

(implement Closer live-port-writer
  (close (lambda (self) (force-output self.port))))

(implement Writer live-port-writer
  (write
   (lambda (self bytes start end)
     (write-subu8vector bytes start end self.port)
     (force-output self.port)
     (fx- end start))))

(def (copy-output-thread reader port)
  (if (binary-port? port)
    (io-copy! reader (live-port-writer port))
    (with-buffered-writer (writer port)
      (io-copy! reader writer))))

(def (repl (server :~ server-target?)
           check-version: (check-version? : :boolean := #t))
  (using ((client (current-ensemble-client) : Client)
          (target (target-name server) : :string))
    (parameterize ((current-ensemble-auth-context ['repl target]))
      (let (did (console-peer client target))
        (using ((remote (new-repl-client (Handle did actor:/sys/repl)) : Repl)
                (session (remote.open check-version: check-version?) : ReplSession))
          (unwind-protect!
            (let (frontend (new-repl-frontend session repl: remote host: (client.host)
                              check-version: check-version?
                              loader: (new-loader-client (Handle did actor:/sys/loader))
                              inspect: (new-inspect-client (Handle did actor:/sys/inspect))
                              logger: (new-logger (Handle did actor:/sys/logger))))
              (let ((out (spawn-thread (cut copy-output-thread (session.stdout) (current-output-port))))
                    (err (spawn-thread (cut copy-output-thread (session.stderr) (current-error-port)))))
                (unwind-protect!
                  (repl-prompt target frontend)
                  (repl-close-frontend! frontend)
                  (thread-join! out)
                  (thread-join! err))))
            (session.close)))))))
