;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; REPL over authenticated Host transport, with client-only expansion
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          (only-in :gerbil/expander syntax->datum)
          :std/error
          :std/actor
          :std/interface
          :std/io
          :std/format
          :std/encoding/zlib
          :std/misc/ports
          :std/misc/process
          :std/sync/threads
          :std/time/time
          :std/net/address
          :std/ensemble/host/api
          :std/ensemble/server
          :std/ensemble/server/util
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          ./loader
          ./logger
          (only-in ./repl/proto !Open)
          ./repl
          :std/ensemble/client/repl)
  (export repl-test)

  (def passphrase #u8(11 22 33 44))

  (defclass delayed-repl
    ((repl : Repl))
    final: #t)

  (implement Repl delayed-repl
    (open
     (lambda (self check-version: check-version?)
       ;; Longer than actor-control's default reply deadline: the observer
       ;; must acknowledge shutdown while its sample worker is still starting.
       (thread-sleep! 6)
       (self.repl.open check-version: check-version?))))

  (def (with-repl proc (external? #f))
    (call-with-temporary-directory "repl-service-"
      (lambda (root)
        (let (home (path-expand "server" root))
          (using (config (create-server! "repl.example" passphrase directory: home) : ServerConfig)
            (set! config.host-config
              (normalize-host-config
               (HostConfig address-book-path: "addr/db" memory-budget: (expt 2 28))
               max-connections: 8 max-streams: 16))
            (set! config.listen [(InetAddress localhost4 0)])
            (write-server-config! home config)
            (using ((store (make-memory-keystore #u8(1 2 3)) : Keystore)
                    (context (open-capability-context ":memory:" store) : ucan/CapabilityContext))
              (unwind-protect
                (let ((a (store.generate-key!)) (b config.identity)
                      (expire (+ (current-time-seconds) 7200)))
                  (ucan/CapabilityContext-add-root! context a)
                  (call-with-server-capabilities home passphrase
                    (lambda ((remote : ucan/CapabilityContext))
                      (for-each
                       (lambda (protocol)
                         (ucan/CapabilityContext-add-input-anchor! remote
                           (ucan/CapabilityContext-grant! context ucan/DELEGATE a b protocol expire)))
                       ["/network" "/ensemble/actor" proto:/actor/control
                        proto:/sys/repl proto:/sys/loader proto:/sys/logger])
                      (for-each
                       (lambda (protocol)
                         (ucan/CapabilityContext-add-input-anchor! context
                           (ucan/CapabilityContext-grant! remote ucan/DELEGATE b a protocol expire)))
                       ["/network" "/ensemble/actor"])))
                  (call-with-repl-server home external?
                    (lambda (server listening)
                      (using (client
                              (new-host a context resolver-config: #f
                                config: (normalize-host-config
                                         (HostConfig memory-budget: (expt 2 28))
                                         max-connections: 8 max-streams: 16))
                              : Host)
                        (unwind-protect
                          (using (resolver (client.resolver) : Resolver)
                            (resolver.add-host! b listening)
                            (call-with-host client
                              (lambda ()
                                (thread-join!/error
                                 (spawn/name 'remote-repl-test
                                   (lambda ()
                                     (register-actor!)
                                     (using ((repl (new-repl-client (Handle b actor:/sys/repl)
                                                                  timeout: 30) : Repl)
                                             (session (repl.open) : ReplSession))
                                       (unwind-protect
                                         (proc session server root
                                               (new-loader-client (Handle b actor:/sys/loader))
                                               (new-logger (Handle b actor:/sys/logger)) repl)
                                         (session.close)))))))))
                          (client.close))))))
                (ucan/CapabilityContext-close context)
                (store.close))))))))

  ;; The external server receives no path to the client's compiled fixture
  ;; modules. Its stdout carries one readiness datum; stdin EOF requests shutdown.
  (def (call-with-repl-server home external? proc)
    (if external?
      (run-process
       [(path-expand "~~bin/gerbil") "-e"
        (string-append
         "(import :std/ensemble/server :std/ensemble/host/interface :std/ensemble/svc/sys/loader :std/ensemble/svc/sys/repl :std/format) "
         (object->string
          `(using (server
                   (new-server ,home ',passphrase logger-on-error: void
                     system: [(cons actor:/sys/loader new-loader-params)
                              (cons actor:/sys/repl new-repl-params)])
                   : Server)
             (unwind-protect
               (using ((host (server.host) : Host)
                       (network (host.network-control) : NetworkControl))
                 (displayln (format "%s" (network.listening)))
                 (force-output)
                 (read-line))
               (server.close)))))]
       coprocess:
       (lambda (process)
         (unwind-protect
           (let (ready (read-line process))
             (when (eof-object? ready) (error "external REPL server failed to start"))
             (proc #f (read-object-from-string ready)))
           (close-output-port process))))
      (using (server
              (new-server home passphrase logger-on-error: void
                system: [(cons actor:/sys/loader new-loader-params)
                         (cons actor:/sys/repl new-repl-params)])
              : Server)
        (unwind-protect
          (using ((host (server.host) : Host)
                  (network (host.network-control) : NetworkControl))
            (proc server (network.listening)))
          (server.close)))))

  (def (call-with-library-path lib proc)
    (let (paths (load-path))
      (unwind-protect
        (begin (add-load-path! lib) (proc))
        (set-load-path! paths))))

  (def repl-test
    (test-suite "REPL service"
      (test-case "import uploads absent runtime dependencies and reload replaces them"
        (with-repl
         (lambda ((session : ReplSession) server root (loader : Loader) logger repl)
           (let* ((lib (path-expand "client-lib" root))
                  (directory (path-expand "repl-sync-fixture" lib))
                  (dep (path-expand "dep.ss" directory))
                  (main (path-expand "main.ss" directory)))
             (create-directory* directory)
             (call-with-output-file dep
               (cut display "prelude: :gerbil/core\npackage: repl-sync-fixture\n(export dep-value)\n(def (dep-value) 41)\n" <>))
             (call-with-output-file main
               (cut display "prelude: :gerbil/core\npackage: repl-sync-fixture\n(import \"dep\")\n(export remote-value)\n(def (remote-value) (+ (dep-value) 1))\n" <>))
             (invoke (path-expand "~~bin/gxc") ["-d" lib dep])
             (invoke (path-expand "~~bin/gxc") ["-d" lib main])
             (call-with-library-path lib
              (lambda ()
               (using (frontend (new-repl-frontend session loader: loader
                                                  output: (open-output-string)) : ReplFrontend)
                 (check (find (lambda ((entry :- LoadedModule)) (string-prefix? "repl-sync-fixture/" entry.name))
                              (loader.list-loaded-modules)) => #f)
                 ;; only-in exercises module-import/module-export dependency edges.
                 (using (result (repl-eval-source frontend '(import (only-in :repl-sync-fixture/main remote-value)))
                                : EvalResult)
                   (check result.error => #f))
                 (check (repl-result-values (repl-eval-source frontend '(remote-value) mode: 'object)) => [42])
                 (let (uploads (length (loader.list-uploads)))
                   (repl-command frontend '(import :repl-sync-fixture/main))
                   (check (length (loader.list-uploads)) => uploads))
                 (call-with-output-file dep
                   (cut display "prelude: :gerbil/core\npackage: repl-sync-fixture\n(export dep-value)\n(def (dep-value) 42)\n" <>))
                 (invoke (path-expand "~~bin/gxc") ["-d" lib dep])
                 (repl-command frontend '(reload :repl-sync-fixture/main))
                 (check (repl-result-values (repl-eval-source frontend '(remote-value) mode: 'object)) => [43]))))))
         #t))

      (test-case "remote heap summaries and shutdown during a slow sample"
        (with-repl
         (lambda ((session : ReplSession) server root loader logger repl)
           (using (frontend (new-repl-frontend session loader: loader
                                              repl: (Repl (delayed-repl repl: repl))
                                              output: (open-output-string)) : ReplFrontend)
             (check (assq 'gc-live (repl-command frontend 'im)) ? pair?)
             (repl-command frontend 'ih)
             (check (string-contains (get-output-string frontend.output) "timestamp:") ? integer?)
             (repl-command frontend '(watch-heap 60))
             (repl-command frontend 'stop-heap)
             (check frontend.watcher => #f)
             (check (repl-result-values (session.eval '(+ 1 1) mode: 'object)) => [2])))
         #t))

      (test-case "version check defaults on and permits an explicit expert override"
        (with-repl
         (lambda (session (server : Server) root loader logger repl)
           (using ((host (server.host) : Host)
                   (control (host.network-control) : NetworkControl))
             (let (peer (Handle (control.host) actor:/sys/repl))
               (check (->> peer (!Open version: "test-version-mismatch") proto:/sys/repl) ? !Error?)
               (check (->> peer (!Open version: "test-version-mismatch" check-version?: #f)
                            proto:/sys/repl) ? !OK?))))))

      (test-case "mutex diagnostics identify its owner by serial and name"
        (with-repl
         (lambda ((session : ReplSession) server root loader logger repl)
           (let* ((mutex (make-mutex 'repl-test-lock))
                  (owner (current-thread))
                  (_ (mutex-lock! mutex))
                  (waiter (spawn/name 'repl-test-waiter
                            (lambda () (mutex-lock! mutex) (mutex-unlock! mutex)))))
             (unwind-protect
               (begin
                 (thread-sleep! .05)
                 (let (text (session.inspect 'state (object->serial-number waiter)))
                   (check (string-contains text "repl-test-lock") ? integer?)
                   (check (string-contains text (string-append "owner #" (number->string (object->serial-number owner))))
                          ? integer?)
                   (check (string-contains text "remote-repl-test") ? integer?)))
               (mutex-unlock! mutex)
               (thread-join!/error waiter))))))

      (test-case "log levels, files, compressed archives, search pages and interruptible follow"
        (with-repl
         (lambda ((session : ReplSession) server root loader (logger : Logger) (repl : Repl))
           (let* ((output (open-output-string))
                  (directory (path-expand "server/svc/sys/logger/v0/log" root))
                  (name "gerbil.log~test.gz")
                  (path (path-expand name directory))
                  (text "first\nsecond marker\nthird marker\n"))
             (call-with-output-file path (cut write-u8vector (compress-gz (string->utf8 text)) <>))
             (using (frontend (new-repl-frontend session loader: loader logger: logger repl: repl output: output)
                              : ReplFrontend)
               (let (level (repl-command frontend 'log-level))
                 (unwind-protect
                   (begin
                     (repl-command frontend '(set-log-level DEBUG))
                     (check (repl-command frontend 'log-level) => 3)
                     (repl-command frontend '(set-log-level "warn"))
                     (check (logger.level) => 1)
                     (check-exception (repl-command frontend '(set-log-level TYPO)) ContractViolation?)
                     (check (logger.level) => 1))
                   (repl-command frontend ['set-log-level level])))
               (let (sources (repl-command frontend 'log-sources))
                 (check sources ? pair?)
                 (repl-command frontend ['set-log-source-level (car sources) 'INFO]))
               (check-exception
                (repl-command frontend '(set-log-source-level "/missing/repl-test-source" INFO))
                ActorError?)
               (check (repl-command frontend 'list-logs) ? pair?)
               (repl-command frontend ['cat-log name])
               (check (get-output-string output) => text)
               (repl-command frontend ['tail-log name 2])
               (check (get-output-string output) => "second marker\nthird marker\n")
               (using (page (repl-command frontend '(search-logs "marker")) : LogSearchPage)
                 (check (length page.matches) => 2))
               (repl-command frontend 'close-search)
               (let ((marker "greenhouse 🌿") (deadline (+ (##current-time-point) 5)))
                 (call-with-output-file [path: (path-expand "gerbil.log" directory) append: #t]
                   (lambda (p) (display marker p) (newline p)))
                 (repl-command frontend '(tail-log -f "gerbil.log" 20))
                 (unwind-protect!
                   (let wait ((text ""))
                     (let (text (string-append text (get-output-string output)))
                       (unless (string-contains text marker)
                         (when (>= (##current-time-point) deadline)
                           (error "file follow failed to reach the REPL" text))
                         (thread-sleep! .02)
                         (wait text))))
                   (repl-command frontend 'stop-logs)))
               (check (repl-command frontend '(stream-logs "repl-test-stream" INFO)) ? void?)
               (repl-command frontend '(set-log-sink-level "repl-test-stream" VERBOSE))
               (using (sink
                       (find (lambda ((entry : LoggerSinkStatus))
                               (equal? entry.name "repl-test-stream"))
                             (repl-command frontend 'log-sinks))
                       : LoggerSinkStatus)
                 (check sink.level => 4))
               ;; Stop while idle: closing must release a blocked read.
               (repl-command frontend 'stop-logs)
               (check (repl-result-values (session.eval '(+ 1 2) mode: 'object)) => [3])
               (repl-command frontend '(stream-logs "repl-test-stream"))
               (repl-command frontend 'q))))))

      (test-case "readable configuration and bounds"
        (using (config (read-object-from-string (format "%s" (ReplConfig))) : ReplConfig)
          (check config.ttl => 3600)
          (check config.max-sessions => 16))
        (check-exception (ReplConfig max-sessions: 0) ContractViolation?))

      (test-case "raw evaluation, values, and pre-unwind debugger"
        (with-repl
         (lambda ((session : ReplSession) server root loader logger repl)
           (check (repl-result-values (session.eval '(values 1 2) mode: 'object)) => [1 2])
           (check (repl-result-values (session.eval '(values) mode: 'object)) => [])
           (check (repl-result-values (session.eval '(void))) => [#f])
           (check (repl-result-values
                   (session.eval '(let ((cycle (cons 1 #f))) (set-cdr! cycle cycle) cycle)))
                  => ["#0=(1 . #0#)"])
           (let* ((values
                   (repl-result-values
                    (session.eval
                     '(let ((pair (cons 'cycle #f)) (vec (vector #f #f)))
                        (set-cdr! pair vec)
                        (vector-set! vec 0 pair)
                        (vector-set! vec 1 vec)
                        (values pair vec pair))
                     mode: 'object)))
                  (pair (car values))
                  (vec (cadr values)))
             (check (car pair) => 'cycle)
             (check (eq? (cdr pair) vec) => #t)
             (check (eq? (vector-ref vec 0) pair) => #t)
             (check (eq? (vector-ref vec 1) vec) => #t)
             (check (eq? (caddr values) pair) => #t))
           (using (failure (session.eval '(lambda () 42) mode: 'object) : EvalResult)
             (check failure.error ? string?)
             (check failure.debug => #f))
           (using (failure (session.eval '(let ((x 42)) (error "repl-boom" x))) : EvalResult)
             (check failure.debug => #t)
             (check (string-contains (session.debug 'exception) "repl-boom") ? integer?)
             (check (session.debug 'b) ? string?)
             (check (session.debug 'frame 0) ? string?)
             (check (session.debug 'e) ? string?)
             (check-exception (session.debug 'frame 999999) ActorError?)
             (check-exception (session.eval '1) ActorError?)
             (session.debug 'abort))
           (check (repl-result-values (session.eval '(+ 20 22) mode: 'object)) => [42]))))

      (test-case "interactive stdin and distinct stdout/stderr"
        (with-repl
         (lambda ((session : ReplSession) server root loader logger repl)
           (let (evaluation
                 (spawn/name 'interactive-eval
                   (lambda ()
                     (register-actor!)
                     (session.eval '(begin (display "out") (force-output)
                                           (display "err" (current-error-port))
                                           (force-output (current-error-port))
                                           (read-line))
                                   mode: 'object))))
             (using ((out (session.stdout) : Reader)
                     (err (session.stderr) : Reader)
                     (input (BufferedWriter (session.stdin)) : BufferedWriter))
               (let ((a (make-u8vector 3)) (b (make-u8vector 3)))
                 (check (out.read a 0 3 3) => 3)
                 (check (err.read b 0 3 3) => 3)
                 (check (utf8->string a) => "out")
                 (check (utf8->string b) => "err"))
               (input.write (string->utf8 "hello λ\n"))
               (input.flush)
               (check (repl-result-values (thread-join!/error evaluation)) => ["hello λ"])
               (input.close)
               (check (repl-result-values (session.eval '(eof-object? (read-char)) mode: 'object)) => [#t]))))))

      (test-case "plain console streams preserve binary data and stdin EOF"
        (with-repl
         (lambda ((session : ReplSession) server root loader logger repl)
           (let* ((size 131077)
                  (bytes (make-u8vector size 173))
                  (received (make-u8vector size))
                  (evaluation
                   (spawn/name 'binary-console-eval
                     (lambda ()
                       (register-actor!)
                       (session.eval
                        `(let ((bytes (make-u8vector ,size)))
                           (let ((count (read-subu8vector bytes 0 ,size (current-input-port) ,size)))
                             (unless (eof-object? (read-u8)) (error "expected stdin EOF"))
                             (write-u8vector bytes (current-output-port))
                             (force-output)
                             (display "error" (current-error-port))
                             (force-output (current-error-port))
                             count))
                        mode: 'object debug: #f)))))
             (using ((input (BufferedWriter (session.stdin)) : BufferedWriter)
                     (output (session.stdout) : Reader)
                     (error (session.stderr) : Reader))
               (let* ((message (make-u8vector 5))
                      (transfer
                       (spawn-thread
                        (lambda ()
                          (input.write bytes)
                          (input.flush)
                          (input.close)
                          (output.read received 0 size size)
                          (error.read message 0 5 5)))))
                 (let (result
                       (unwind-protect
                         (let (result (repl-result-values (thread-join!/error evaluation 30)))
                           (thread-join!/error transfer 30)
                           result)
                         (session.close)
                         (ignore-errors (thread-join!/error transfer))))
                   (check result => [size])
                   (check received => bytes)
                   (check (utf8->string message) => "error"))))))))

      (test-case "local expansion, script arguments, commands, and object serials"
        (with-repl
         (lambda ((session : ReplSession) server root loader logger repl)
           (using (frontend (new-repl-frontend session loader: loader) : ReplFrontend)
             (check (repl-result-values (repl-eval-source frontend '(+ 2 3) mode: 'object)) => [5])
             (repl-command frontend '(pretty #t))
             (repl-command frontend '(print-width 18))
             (check (repl-command frontend 'pretty) => #t)
             (check (repl-result-values (repl-eval-source frontend '(quote (alpha beta gamma delta))))
                    => ["(alpha beta gamma\n  delta)"])
             (repl-command frontend '(print-serials #t))
             (repl-eval-source frontend '(def remote-config (vector 'remote 'object)))
             (let* ((serial (car (repl-result-values
                                 (repl-eval-source frontend '(object->serial-number remote-config) mode: 'object))))
                    (source (repl-read-source (open-input-string (format "(eq? remote-config #%d)" serial)))))
               (check (repl-result-values (repl-eval-source frontend source mode: 'object)) => [#t]))
             (repl-command frontend '(pretty #f))
             (check (syntax->datum (repl-read-source (open-input-string "[1 2 3]")))
                    => '(@list 1 2 3))
             (let (source (repl-read-source (open-input-string "'(#(a b) (c . d))")))
               (check (repl-result-values (repl-eval-source frontend source mode: 'object))
                      => ['(#(a b) (c . d))]))
             (let (port (open-input-string "; comment\n(+ 1 2)\n#123"))
               (check (syntax->datum (repl-read-source port)) => '(+ 1 2))
               (check (syntax->datum (repl-read-source port)) => '(serial-number->object 123))
               (check (eof-object? (repl-read-source port)) => #t))
             (repl-eval-source frontend '(def repl-test-value 41))
             (check (repl-result-values (repl-eval-source frontend '(1+ repl-test-value) mode: 'object)) => [42])
             (repl-eval-source frontend '(defrule (repl-test-macro x) (+ x 10)))
             (check (repl-result-values (repl-eval-source frontend '(repl-test-macro 5) mode: 'object)) => [15])
             (repl-command frontend '(import :std/ensemble/svc/sys/repl/interface))
             (let (path (path-expand "script.ss" root))
               (call-with-output-file path
                 (lambda (p) (display "(current-repl-arguments)\n" p)))
               (using (result (repl-run-script frontend path ["abc"]) : EvalResult)
                 (check result.error => #f)
                 (check result.printed => ["(\"abc\")"])))
             (let (groups (repl-command frontend 'ig))
               (check groups ? pair?)
               (using (group (car groups) : ReplThreadInfo)
                 (check (repl-command frontend ['it group.serial]) ? list?)
                 (check (repl-command frontend ['st group.serial]) ? string?)))
             (check (repl-command frontend 'lm) ? list?)
             (check-exception (repl-command frontend 'l) ContextError?)
             (check-exception (repl-command frontend 'i) ActorError?)
             (check (repl-command frontend 'help) ? string?)
             (let (path (path-expand "script-error.ss" root))
               (call-with-output-file path
                 (lambda (p)
                   (display "(let ((script-variable 42)) (error \"script-error\" script-variable))\n" p)))
               (using (result (repl-run-script frontend path debug: #t) : EvalResult)
                 (check result.debug => #t)
                 (check (string-contains (repl-command frontend 'b) "script-error.ss") ? integer?)
                 (check (repl-command frontend '(b 0)) ? string?)
                 (check (repl-command frontend 0) ? string?)
                 (check (repl-command frontend 'y) ? string?)
                 (check (repl-command frontend 'i) ? string?)
                 (check (repl-command frontend 'ed) ? string?)
                 (check (repl-command frontend 't) ? void?)
                 (check frontend.debug => #f)))
             (using (result (repl-eval-source frontend '(error "disconnect-debugger")) : EvalResult)
               (check result.debug => #t)
               (repl-command frontend 'q)
               (check-exception (session.eval '1) Closed?)
               (using (server server : Server)
                 (check (server.service actor:/sys/repl) ? Peer?))))))))))
 (else (export)))
