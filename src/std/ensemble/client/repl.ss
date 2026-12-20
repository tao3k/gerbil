;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Optional client-only expansion, scripts, and comma commands
(import :gerbil/expander
        :std/actor
        :std/error
        :std/io
        (only-in :std/io/bio/buffer buffer-detach!)
        :std/format
        (only-in :std/text/parser/base location->source-location)
        (only-in :std/text/parser/ebnf/stream port-location)
        :std/log/level
        :std/sync/threads
        :std/debug/memleak
        :std/ensemble/host/interface
        :std/ensemble/svc/sys/loader/interface
        :std/ensemble/svc/sys/inspect/interface
        :std/ensemble/svc/sys/logger/interface
        :std/ensemble/svc/sys/repl/interface
        :std/ensemble/svc/sys/repl/code
        ./repl/modules
        ./repl/logs
        ./repl/memory)
(export ReplFrontend
        new-repl-frontend
        repl-eval-source
        repl-run-script
        repl-read-source
        repl-close-frontend!
        repl-command
        repl-command-help)

(defclass ReplFrontend
  ((session        :  ReplSession)
   (context        :  :t)
   (loader         :? Loader := #f)
   (inspect        :? Inspect := #f)
   (host           :? Host := #f)
   (logs           :? ReplLogs := #f)
   (repl           :? Repl := #f)
   (watcher        :? :thread := #f)
   (output         :  :port)
   (check-version? :  :boolean := #t)
   (mode           :~ (one-of print object) := 'print)
   (pretty         :  :boolean := #f)
   (width          :~ repl-positive? :- :fixnum := 80)
   (serials        :  :boolean := #f)
   (class-names    :  :boolean := #t)
   (frame          :  :fixnum := 0)
   (debug          :  :boolean := #f))
  final: #t)

(def (new-repl-frontend (session : ReplSession)
                        loader: (loader :? Loader := #f)
                        inspect: (inspect :? Inspect := #f)
                        logger: (logger :? Logger := #f)
                        repl: (repl :? Repl := #f)
                        check-version: (check-version? : :boolean := #t)
                        pretty: (pretty : :boolean := #f)
                        width: (width :~ repl-positive? :- :fixnum := 80)
                        serials: (serials : :boolean := #f)
                        class-names: (class-names : :boolean := #t)
                        host: (host :? Host := #f)
                        output: (output : :port := (current-output-port)))
  => ReplFrontend
  (gerbil-load-expander!)
  (let (context (make-top-context))
    (parameterize ((current-expander-context context))
      (eval-syntax '(import :gerbil/core :gerbil/runtime/gambit)))
    (ReplFrontend session: session context: context loader: loader inspect: inspect host: host
                  repl: repl output: output check-version?: check-version?
                  pretty: pretty width: width serials: serials class-names: class-names
                  logs: (and logger (ReplLogs logger: logger host: (or host (current-host))
                                             output: output)))))

;; Runtime imports use the core loader. Expansion-time imports remain entirely
;; local; no __eval-import form (which needs the expander) crosses the wire.
(def (lower-repl-form (self : ReplFrontend)
                      (core : :t))
  => :t
  (case (stx-e (stx-car core))
    ((%#import)
     (let (contexts (runtime-import-contexts (stx-cdr core)))
       (when self.loader
         (repl-sync-imports! self.loader (or self.host (current-host)) contexts
                             check-version: self.check-version?))
       `(begin ,@(map (lambda (ctx) `(load-module ,(runtime-module-name ctx))) contexts))))
    ((%#begin)
     `(begin ,@(map (cut lower-repl-form self <>) (stx-cdr core))))
    (else ((current-expander-compile) core))))

(def (repl-eval-source (self : ReplFrontend)
                       (source : :t)
                       mode: (mode :~ (one-of print object) := (ReplFrontend-mode self))
                       debug: (debug : :boolean := #t)
                       arguments: (arguments :~ (list-of? string?) :- :list := []))
  => EvalResult
  (when self.debug
    (raise-context-error repl-eval-source "abort the current exception before evaluating another form"))
  (parameterize ((current-expander-context self.context))
    (let (core (core-expand source))
      (using (result (self.session.eval (lower-repl-form self core) mode: mode debug: debug arguments: arguments
                                        pretty: self.pretty width: self.width
                                        serials: self.serials class-names: self.class-names)
                     : EvalResult)
        (set! self.debug result.debug)
        (set! self.frame 0)
        result))))

(def (repl-close-frontend! (self : ReplFrontend))
  => :void
  (unwind-protect!
    (unwind-protect!
      (repl-stop-heap! self)
      (when self.logs
        (unwind-protect!
          (repl-stop-logs! self.logs)
          (repl-close-search! self.logs))))
    (self.session.close)))

(def (repl-stop-heap! (self : ReplFrontend))
  => :void
  (let (worker self.watcher)
    (set! self.watcher #f)
    (when worker
      (unwind-protect!
        (unless (thread-dead? worker)
          (shutdown-actor (LocalActor worker)))
        (thread-join!/error worker)))))

(def (repl-import-debug! (self : ReplFrontend))
  => :void
  (using (result (repl-eval-source self '(import :std/debug/memleak) debug: #f) : EvalResult)
    (when result.error (raise-io-error repl-command result.error))))

(def repl-reader-options
  (ReaderOpt bracket: '@list brace: '@method
             quote: 'quote quasiquote: 'quasiquote
             unquote: 'unquote unquote-splicing: 'unquote-splicing
             syntax: 'syntax quasisyntax: 'quasisyntax
             unsyntax: 'unsyntax unsyntax-splicing: 'unsyntax-splicing
             serial-number: 'serial-number->object))

;; Read client-side code, leaving serial lookup to the remote evaluation. BIO
;; detach restores lookahead to the port before the next source location is read.
(def (repl-read-source (port : :port := (current-input-port)))
  => :t
  (let skip ()
    (let (next (peek-char port))
      (cond
       ((and (char? next) (char-whitespace? next)) (read-char port) (skip))
       ((eq? next #\;) (read-line port) (skip)))))
  (let* ((location (location->source-location (port-location port)))
         (datum (using (reader (open-string-port-buffered-reader port) : BufferedReader)
                  (unwind-protect!
                    (read-object reader (reader-environment opt: repl-reader-options))
                    (buffer-detach! reader)))))
    (if (eof-object? datum) datum (repl-source datum location))))

;; Annotate nested forms as well: the compiler takes call-site locations from
;; those forms, not just their enclosing top-level expression.
(def (repl-source (datum    : :t)
                  (location : :t))
  => :t
  (def (wrap value)
    (make-AST
     (cond
      ((pair? value) (cons (wrap (car value)) (wrap-tail (cdr value))))
      ((vector? value) (vector-map wrap value))
      ((box? value) (box (wrap (unbox value))))
      (else value))
     location))
  (def (wrap-tail value)
    (cond
     ((pair? value) (cons (wrap (car value)) (wrap-tail (cdr value))))
     ((null? value) [])
     (else (wrap value))))
  (wrap datum))

;; A script is a sequence of top-level Gerbil forms. Includes resolve beside the
;; local file; the remote service's working directory is unaffected. Results are
;; delivered incrementally to the caller, never accumulated for the whole file.
(def (repl-run-script (self : ReplFrontend)
                      (path : :string)
                      (arguments :~ (list-of? string?) :- :list := [])
                      debug: (debug : :boolean := #f)
                      result: (on-result : :procedure := void))
  => (:- EvalResult)
  (let (path (path-expand path))
    (parameterize ((current-directory (path-directory path)))
      (call-with-input-file path
        (lambda (port)
          (let loop ((last (EvalResult mode: 'print)))
            (let (source (repl-read-source port))
              (if (eof-object? source) last
                  (using (result (repl-eval-source self source debug: debug arguments: arguments)
                                 : EvalResult)
                    (on-result result)
                    (if result.error result (loop result)))))))))))

(def repl-command-help
  (string-append
   ",? ,help                               command summary\n"
   ",q ,quit                               close session and disconnect; server stays running\n"
   ",t ,d ,abort                           unwind exception to session top level\n"
   ",b ,be ,bed                            backtrace, with locals/dynamic bindings\n"
   ",e ,ed ,y ,i                           selected frame environment/frame/procedure\n"
   ",N ,+ ,- ,++ ,--                       select/move frame (double moves by 10)\n"
   ",(st TARGET)                           thread/group state; serial or group name\n"
   ",it ,inspect-threads                   threads; optional group selector\n"
   ",ig ,inspect-thread-groups             group tree; optional root selector\n"
   ",(ib SERIAL)                           inspect-thread-backtrace\n"
   ",ii ,inspect-info                      server information\n"
   ",ip ,inspect-platform                  server target triple\n"
   ",inspect-system                        Gerbil and Gambit versions\n"
   ",inspect-configure-command             full Gambit configure command\n"
   ",ia ,inspect-actors                    registered actors\n"
   ",is ,inspect-services                  services/status; optional service name\n"
   ",iv ,inspect-supervision               supervision; optional path\n"
   ",ic ,inspect-connections               connections\n"
   ",io ,inspect-streams                   active streams\n"
   ",(import MODULE ...)                   local expansion bindings and remote runtime import\n"
   ",(load UPLOAD)                         load an existing Loader upload\n"
   ",(reload MODULE ...)                   upload/reload runtime dependencies, then modules\n"
   ",log-level                             current system log level\n"
   ",(set-log-level LEVEL)                 set system log level\n"
   ",log-sources                           registered log source names\n"
   ",(set-log-source-level NAME LEVEL)     set a source's log level\n"
   ",log-sinks                             sink levels and status\n"
   ",(set-log-sink-level NAME LEVEL)       set a sink's log level (including live streams)\n"
   ",(list-logs [SINK])                    available log files\n"
   ",(cat-log FILE [SINK])                 print a log file, decompressing archives\n"
   ",(tail-log [-f] FILE [N [SINK]])       last N lines, optionally follow\n"
   ",(stream-logs NAME [LEVEL [SOURCES]])  follow live records\n"
   ",stop-logs                             interrupt live output; keep the REPL session\n"
   ",(search-logs REGEX [SINK])            first page of log matches\n"
   ",search-next ,close-search             advance/close the current search\n"
   ",im ,inspect-memory                    GC allocation and live-memory counters\n"
   ",ih ,inspect-heap                      collect GC, summarize reachable objects and frames\n"
   ",(watch-heap [SECONDS])                follow heap deltas in a separate evaluation session\n"
   ",stop-heap                             stop observing; disconnect also stops it\n"
   ",lu ,list-uploads                      Loader uploads\n"
   ",lm ,list-modules                      loaded runtime modules\n"
   ",(r FILE ARG ...) ,run                 execute a local script remotely\n"
   ",(result-mode print|object)            select printed or serialized results\n"
   ",(pretty BOOL)                         enable pretty results (default #f)\n"
   ",(print-width N)                       pretty result width (default 80)\n"
   ",(print-serials BOOL)                  annotate objects with remote serials\n"
   ",(print-class-names BOOL)              use class names instead of type IDs\n"
   ",(input TEXT) ,eof                     send stdin / close stdin\n"
   ",exception                             current exception\n"
   ",h ,qt ,c ,s ,l ,v                     reserved Gambit commands; not implemented\n"))

(def (repl-select-frame (self : ReplFrontend)
                        (index : :fixnum))
  => :t
  (begin0 (self.session.debug 'frame index)
    (set! self.frame index)))

;; Commands are datums after the comma, not Scheme expressions to eval remotely.
;; Bare numbers select frames; only explicit thread inspection consumes serials.
(def (repl-command (self : ReplFrontend)
                   (command : :t))
  => :t
  (match (if (pair? command) command [command])
    ([(or '? 'help)] repl-command-help)
    (['result-mode] self.mode)
    (['result-mode (and mode (or 'print 'object))] (set! self.mode mode) (void))
    (['pretty] self.pretty)
    (['pretty (? boolean? enabled)] (set! self.pretty enabled) (void))
    (['print-width] self.width)
    (['print-width (? repl-positive? width)] (set! self.width width) (void))
    (['print-serials] self.serials)
    (['print-serials (? boolean? enabled)] (set! self.serials enabled) (void))
    (['print-class-names] self.class-names)
    (['print-class-names (? boolean? enabled)] (set! self.class-names enabled) (void))
    ([(or 'q 'quit 'disconnect 'dc)] (repl-close-frontend! self))
    ([(or 't 'd 'abort)]
     (if self.debug
       (begin0 (self.session.debug 'abort)
         (set! self.debug #f) (set! self.frame 0))
       (void)))
    ([(? fixnum? index)] (repl-select-frame self index))
    ([(or '+ '- '++ '--)]
     (repl-select-frame self
       (fx+ self.frame (case (if (pair? command) (car command) command)
                        ((+) 1) ((-) -1) ((++) 10) (else -10)))))
    ([(or 'b 'be 'bed 'e 'ed 'y 'i 'exception)]
     (self.session.debug (if (pair? command) (car command) command)))
    ([(or 'b 'be 'bed 'e 'ed) (? fixnum? index)]
     (self.session.debug (car command) index))
    ([(or 'st 'thread-state) . args]
     (self.session.inspect 'state (command-target args)))
    ([(or 'it 'inspect-threads) . args]
     (self.session.inspect 'threads (command-target args)))
    ([(or 'ig 'inspect-thread-groups) . args]
     (self.session.inspect 'groups (command-target args)))
    ([(or 'ib 'inspect-thread-backtrace) serial]
     (self.session.inspect 'backtrace serial))
    (['import . modules]
     (repl-eval-source self `(import ,@modules)))
    (['load name]
     (require-loader self)
     (self.loader.load-module name check-version: self.check-version?))
    (['reload . modules]
     (require-loader self)
     (when self.debug
       (raise-context-error repl-command "abort the current exception before reloading"))
     (parameterize ((current-expander-context self.context))
       (repl-sync-imports! self.loader (or self.host (current-host))
                           (map import-module modules)
                           reload: #t check-version: self.check-version?)))
    (['log-level]
     (require-logger self)
     (self.logs.logger.level))
    (['set-log-level level]
     (require-logger self)
     (self.logs.logger.set-level! (command-log-level level)))
    (['log-sources]
     (require-logger self)
     (self.logs.logger.sources))
    (['set-log-source-level name level]
     (require-logger self)
     (self.logs.logger.set-source-level! name (command-log-level level)))
    (['log-sinks]
     (require-logger self)
     (using (status (self.logs.logger.status) : LoggerStatus)
       status.sinks))
    (['set-log-sink-level name level]
     (require-logger self)
     (self.logs.logger.set-sink-level! name (command-log-level level)))
    (['list-logs . args]
     (require-logger self)
     (self.logs.logger.list-logs (or (command-target args) sink:/system/log/rotate)))
    (['cat-log name . args]
     (require-logger self)
     (repl-cat-log self.logs name (or (command-target args) sink:/system/log/rotate)))
    (['tail-log '-f name . args]
     (require-logger self)
     (match args
       ([] (repl-follow-log! self.logs name 20 sink:/system/log/rotate))
       ([count] (repl-follow-log! self.logs name count sink:/system/log/rotate))
       ([count sink] (repl-follow-log! self.logs name count sink))
       (else (raise-bad-argument repl-command "tail-log -f FILE [N [SINK]]" command))))
    (['tail-log name . args]
     (require-logger self)
     (match args
       ([] (repl-tail-log self.logs name 20 sink:/system/log/rotate))
       ([count] (repl-tail-log self.logs name count sink:/system/log/rotate))
       ([count sink] (repl-tail-log self.logs name count sink))
       (else (raise-bad-argument repl-command "tail-log FILE [N [SINK]]" command))))
    (['stream-logs name . args]
     (require-logger self)
     (match args
       ([] (repl-stream-logs! self.logs name INFO []))
       ([level] (repl-stream-logs! self.logs name (command-log-level level) []))
       ([level sources] (repl-stream-logs! self.logs name (command-log-level level) sources))
       (else (raise-bad-argument repl-command "stream-logs NAME [LEVEL [SOURCES]]" command))))
    (['stop-logs] (require-logger self) (repl-stop-logs! self.logs))
    (['search-logs pattern . args]
     (require-logger self)
     (repl-search-logs! self.logs pattern (or (command-target args) sink:/system/log/rotate)))
    (['search-next] (require-logger self) (repl-search-next! self.logs))
    (['close-search] (require-logger self) (repl-close-search! self.logs))
    ([(or 'im 'inspect-memory)]
     (repl-import-debug! self)
     (repl-memory-usage self.session))
    ([(or 'ih 'inspect-heap)]
     (repl-import-debug! self)
     (dump-heap-summary! (repl-heap-summary self.session) self.output))
    (['watch-heap . args]
     (unless self.repl
       (raise-context-error repl-command "supply repl: to open an independent heap observer session"))
     (let (period (or (command-target args) 60))
       (unless (and (real? period) (finite? period) (positive? period))
         (raise-bad-argument repl-command "positive finite period in seconds" period))
       (repl-stop-heap! self)
       (repl-import-debug! self)
       (set! self.watcher (spawn/name 'repl-heap-observer repl-watch-heap-thread
                                     self.repl period self.output self.check-version?))
       (void)))
    (['stop-heap] (repl-stop-heap! self))
    ([(or 'lu 'list-uploads)] (require-loader self) (self.loader.list-uploads))
    ([(or 'lm 'list-modules)] (require-loader self) (self.loader.list-loaded-modules))
    ([(or 'r 'run) path . arguments]
     (repl-run-script self path arguments debug: #t))
    (['input text]
     (using (input (BufferedWriter (self.session.stdin)) : BufferedWriter)
       (input.write (string->utf8 text))
       (input.flush)))
    (['eof]
     (using (input (self.session.stdin) : Writer) (input.close)))
    ([(or 'ii 'inspect-info)] (require-inspect self) (self.inspect.info))
    ([(or 'ip 'inspect-platform)] (require-inspect self) (self.inspect.platform))
    (['inspect-system] (require-inspect self) (self.inspect.system))
    (['inspect-configure-command] (require-inspect self) (self.inspect.configure-command))
    ([(or 'ia 'inspect-actors)] (require-inspect self) (self.inspect.actors))
    ([(or 'is 'inspect-services) . args]
     (require-inspect self)
     (let (name (command-target args))
       (if name (self.inspect.status name) (self.inspect.services))))
    (['inspect-status name]
     (require-inspect self)
     (self.inspect.status name))
    ([(or 'iv 'inspect-supervision) . args]
     (require-inspect self)
     (self.inspect.supervision (or (command-target args) [])))
    ([(or 'ic 'inspect-connections)] (require-inspect self) (self.inspect.connections))
    ([(or 'io 'inspect-streams)] (require-inspect self) (self.inspect.streams))
    ([(or 'h 'qt 'c 's 'l 'v) . _]
     (raise-context-error repl-command "reserved Gambit command is not implemented" command))
    ([(? symbol? name)]
     (let (offset (frame-offset name))
       (if offset (repl-select-frame self (fx+ self.frame offset))
           (raise-bad-argument repl-command "known comma command; use ,help" command))))
    (else (raise-bad-argument repl-command "known comma command; use ,help" command))))

(def (frame-offset (name : :symbol))
  => (Maybe :fixnum)
  (let* ((text (symbol->string name)) (size (string-length text)))
    (and (fx> size 1)
         (let ((sign (string-ref text (fx1- size)))
               (number (string->number (substring text 0 (fx1- size)))))
           (and (fixnum? number) (fx>= number 0)
                (case sign ((#\+) number) ((#\-) (fx- number)) (else #f)))))))

;; Comma command arguments are data, so named levels need explicit conversion.
(def (command-log-level (level : :t))
  => :fixnum
  (cond
   ((fixnum? level) level)
   ((symbol? level) (command-log-level (symbol->string level)))
   ((string? level)
    (let (parsed (string->log-level (string-upcase level) (fx1+ VERBOSE)))
      (if (fx<= parsed VERBOSE)
        parsed
        (raise-bad-argument repl-command "known log level name" level))))
   (else
    (raise-bad-argument repl-command "log level name or fixnum" level))))

(def (command-target (args : :list))
  => :t
  (match args
    ([] #f)
    ([target] target)
    (else (raise-bad-argument repl-command "at most one target" args))))

(def (require-loader (self : ReplFrontend))
  => :void
  (unless self.loader
    (raise-context-error repl-command "no Loader client supplied")))

(def (require-inspect (self : ReplFrontend))
  => :void
  (unless self.inspect
    (raise-context-error repl-command "no Inspect client supplied")))

(def (require-logger (self : ReplFrontend))
  => :void
  (unless self.logs
    (raise-context-error repl-command "no Logger client supplied")))
