;;; -*- Gerbil -*-
;;; © vyzo
;;; tool to run tests without the need of glue code
(import :gerbil/expander
        :std/error
        :std/test/base
        (only-in ./workspace find-workspace))
(export main)

(def (features->list (features : :string)) => List
  (map string->symbol (string-split features #\,)))

(def (gxtest-usage (port (current-output-port)))
  (display "gxtest: run Gerbil tests\n\n" port)
  (display "Usage: gxtest [option ...] <args> ...\n\n" port)
  (display "Options:\n" port)
  (display " -g --global-env             use the user global env even in local package context\n" port)
  (display " -v --verbosity <verbosity>  set the test verbosity mode [default: 3]\n" port)
  (display " -r --run <run>              only run test suites whose name matches a given regex\n" port)
  (display " --isolate                   run each test module in a fresh subprocess\n" port)
  (display " --cgroup <cgroup>           run isolated modules in a delegated Linux cgroup v2 directory\n" port)
  (display " --parallel <parallel>       run up to N test module subprocesses concurrently (implies --isolate)\n" port)
  (display " -D <features>               define one or more conditional expansion feature (comma separated) for enabling tests that require external services [default: ()]\n" port)
  (display " -h --help                   display help\n\n" port)
  (display "Arguments:\n" port)
  (display " args  test files or directories to execute tests in; appending /... to a directory will recursively execute the tests in it. If no arguments are passed, all tests in the current directory are executed.\n" port))

(def (parse-verbosity (value : :string))
  => :fixnum
  (let (level (string->number value))
    (if (and (fixnum? level) (fx>= level 0))
      level
      (error "expected a non-negative integer" value))))

(def (parse-parallelism (value : :string))
  => :fixnum
  (let (cores (string->number value))
    (if (and (fixnum? cores) (fxpositive? cores))
      cores
      (error "expected a positive integer" value))))

(def (cli-fail! msg . irritants)
  (let (port (current-error-port))
    (display "gxtest: Error: " port)
    (display msg port)
    (newline port)
    (when (pair? irritants)
      (display "Irritants:" port)
      (for-each (lambda (x) (display " " port) (display x port)) irritants)
      (newline port))
    (newline port)
    (gxtest-usage port)
    (force-output port)
    (exit 2)))

(def (split-long-option (arg : :string))
  (let (eq (string-index arg #\=))
    (if eq
      (values (substring arg 0 eq) (substring arg (fx1+ eq) (string-length arg)))
      (values arg #f))))

(def (parse-args (args : List))
  (let ((global? #f)
        (verbosity 3)
        (filter #f)
        (isolate? #f)
        (cgroup #f)
        (parallel #f)
        (features [])
        (pos []))
    (def (need-value opt val rest)
      (cond
       (val (values val rest))
       ((pair? rest) (values (car rest) (cdr rest)))
       (else (cli-fail! "Missing argument for option" opt))))
    (let loop ((rest args))
      (match rest
        ([]
         (values global? verbosity filter isolate? cgroup parallel features
                 (if (null? pos) ["."] (reverse! pos))))
        (["--" . more]
         (values global? verbosity filter isolate? cgroup parallel features
                 (let (all (append (reverse! pos) more))
                   (if (null? all) ["."] all))))
        ([arg . more]
         (cond
          ((or (equal? arg "-h") (equal? arg "--help"))
           (gxtest-usage (current-output-port))
           (exit 0))
          ((or (equal? arg "-g") (equal? arg "--global-env"))
           (set! global? #t)
           (loop more))
          ((equal? arg "--isolate")
           (set! isolate? #t)
           (loop more))
          ((or (equal? arg "-v") (equal? arg "--verbosity") (string-prefix? "--verbosity=" arg))
           (let-values (((opt eq-val) (split-long-option arg)))
             (let-values (((val next) (need-value opt eq-val more)))
               (set! verbosity
                 (with-catch (lambda (_) (cli-fail! "Bad value" opt val "expected a non-negative integer"))
                   (lambda () (parse-verbosity val))))
               (loop next))))
          ((or (equal? arg "-r") (equal? arg "--run") (string-prefix? "--run=" arg))
           (let-values (((opt eq-val) (split-long-option arg)))
             (let-values (((val next) (need-value opt eq-val more)))
               (set! filter val)
               (loop next))))
          ((or (equal? arg "--cgroup") (string-prefix? "--cgroup=" arg))
           (let-values (((opt eq-val) (split-long-option arg)))
             (let-values (((val next) (need-value opt eq-val more)))
               (set! cgroup val)
               (loop next))))
          ((or (equal? arg "--parallel") (string-prefix? "--parallel=" arg))
           (let-values (((opt eq-val) (split-long-option arg)))
             (let-values (((val next) (need-value opt eq-val more)))
               (set! parallel
                 (with-catch (lambda (_) (cli-fail! "Bad value" opt val "expected a positive integer"))
                   (lambda () (parse-parallelism val))))
               (loop next))))
          ((equal? arg "-D")
           (let-values (((val next) (need-value arg #f more)))
             (set! features (features->list val))
             (loop next)))
          ((and (fx> (string-length arg) 1) (char=? (string-ref arg 0) #\-))
           (cli-fail! "Unknown option" arg))
          (else
           (set! pos (cons arg pos))
           (loop more))))))))

(def (setup-local-pkg-env!)
  (unless (getenv "GERBIL_PATH" #f)
    (let* ((here (path-normalize (current-directory)))
           (gerbil.pkg (path-expand "gerbil.pkg" here))
           (gerbil-path (path-expand ".gerbil" (or (find-workspace here) here))))
      (when (file-exists? gerbil.pkg)
        (setenv "GERBIL_PATH" gerbil-path)
        (add-load-path! (path-expand "lib" gerbil-path))))))

(def (resolve-module-export-value ctx (name : :symbol))
  (let (exported (find (lambda (e)
                         (and (fx= (module-export-phi e) 0)
                              (eq? (module-export-name e) name)))
                       (module-context-export ctx)))
    (unless exported
      (error "missing expected export" (expander-context-id ctx) name))
    (eval (binding-id (core-resolve-module-export exported)))))

(def (load-isolate-runner)
  => :procedure
  (let (ctx (import-module ':gerbil/tools/gxtest/isolate #f #t))
    (: (resolve-module-export-value ctx 'run-isolated-tests) :procedure)))

(def (make-suite-filter (filter :? :string))
  => :procedure
  (if filter
    (let* ((ctx (import-module ':std/text/rx #f #t))
           (compile-rx (: (resolve-module-export-value ctx 'compile-rx) :procedure))
           (rx-match?  (: (resolve-module-export-value ctx 'rx-match?) :procedure))
           (rx (compile-rx filter)))
      (lambda (sym) (rx-match? rx (if (symbol? sym) (symbol->string sym) sym))))
    (lambda (_) #t)))

(def (main . args)
  (let-values (((global? verbosity filter isolate? cgroup parallel features paths)
                (parse-args args)))
    (unless global?
      (setup-local-pkg-env!))
    (exit
     (if (or isolate? parallel cgroup)
       ((load-isolate-runner)
        (collect-files paths) filter features verbosity global?
        (or parallel 1) cgroup)
       (run-tests paths filter features verbosity)))))

(def (run-tests args filter features verbosity)
  (def (display-test-result result)
    (if (test-result-ok? result)
     (begin
       (displayln 'OK)
       (force-output))
     (notice-error `(HARNESS ,args) result)))

  (when (pair? features)
    (let (root (core-context-root))
      (for-each (lambda (feature) (core-bind-feature! feature #f 0 root)) features)))

  (let* ((files   (collect-files args))
         (allow   (make-suite-filter filter))
         (harness (prepare-harness files allow verbosity))
         (result  (test-run! harness)))
    (display-test-result result)
    (if (test-result-ok? result) 0 42)))

(def (collect-files (args : List)) => List
  (reverse!
   (foldl
    (lambda (arg result)
      (cond
       ((string-suffix? "/..." arg)
        (collect-files-r (substring arg 0 (- (string-length arg) 4)) result))
       ((eq? (file-type arg) 'directory)
        (foldl
         (lambda (file result)
           (if (string-suffix? "-test.ss" file)
             (cons (string-append arg "/" file) result)
             result))
         result (get-directory-files arg)))
       (else
        (cons arg result))))
    [] args)))

(def (collect-files-r (dir : :string) (result : List)) => List
  (foldl
   (lambda (arg result)
     (cond
      ((member arg '("." ".."))
       result)
      ((eq? (file-type (string-append dir "/" arg)) 'directory)
       (collect-files-r (string-append dir "/" arg) result))
      ((string-suffix? "-test.ss" arg)
       (cons (string-append dir "/" arg) result))
      (else result)))
   result (get-directory-files dir)))

(def (get-directory-files (dir : :string)) => List
  (list-sort string<? (directory-files dir)))

(def (prepare-harness (files : List) (allow? : :procedure) (verbosity : :fixnum))
  => TestHarness
  (let* ((modules
          (foldl (lambda (file r) (cons (prepare-module file allow?) r))
                 [] files))
         (desc
          (object->string files))
         (config
          (TestConfig verbosity: verbosity capture-output?: #f)))
    (TestHarness desc config modules)))

(def (prepare-module (file : :string) (accept? : :procedure))
  => TestModule
  (try
   (let* ((ctx     (import-module file #f #t))
          (exports (module-context-export ctx)))
     (let loop ((rest exports) (init #f) (finish #f) (suites []))
       (match rest
         ([export . rest]
          (if (runtime-export? export)
            (let (name (module-export-name export))
              (cond
               ((eq? name 'test-setup!)
                (loop rest
                      (: (eval-export export) :procedure)
                      finish
                      suites))
               ((eq? name 'test-cleanup!)
                (loop rest
                      init
                      (: (eval-export export) :procedure)
                      suites))
               (else
                (let (name-str (symbol->string name))
                  (if (and (string-suffix? "-test" name-str)
                           (accept? name-str))
                    (loop rest init finish
                          (cons (: (eval-export export) TestSuite) suites))
                    (loop rest init finish suites))))))
            (loop rest init finish suites)))
         (else
          (TestModule file
                      (reverse! suites)
                      []
                      (or init void)
                      (or finish void))))))
   (catch (e)
      ;; import failed
      (TestModule file
                  []
                  []
                  (lambda () (raise e))
                  void))))

(def (runtime-export? exported)
  (fx= (module-export-phi exported) 0))

(def (eval-export exported)
  (let (bind (core-resolve-module-export exported))
    (eval (binding-id bind))))
