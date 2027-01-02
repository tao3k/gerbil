;;; -*- Gerbil -*-
;;; © vyzo
;;; tool to run tests without the need of glue code
(import :gerbil/expander
        :gerbil/interpreter
        :std/error
        :std/make/cas
        :std/test/base
        (only-in ./workspace find-workspace))
(export main)

(def (gxtest-cas-enabled? (cgroup :? :string := #f))
  => :boolean
  (:- (and (not cgroup) (not (eq? (cas-mode) 'off))) :boolean))

(def (gxtest-maybe-emit-receipt!)
  => :void
  (let (r (getenv "GERBIL_CAS_RECEIPT" #f))
    (when (and r (not (member (string-downcase r) '("0" "false" "no" "off"))))
      (with-catch void
        (lambda ()
          (parameterize ((current-output-port (current-error-port)))
            (displayln (cas-gxtest-format-receipt)))))))
  (void))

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

(def (gxtest-ensure-mir-runtime-env!)
  => :void
  (unless (getenv "GAMBIT_LIBMIR" #f)
    (with-catch void
      (lambda ()
        (using (tc (cas-current-toolchain) :- CasToolchain)
          (when tc.libmir-path
            (setenv "GAMBIT_LIBMIR" tc.libmir-path))))))
  (void))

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
  (gerbil-load-expander!)
  (let (ctx (import-module ':gerbil/tools/gxtest/isolate #f #t))
    (: (resolve-module-export-value ctx 'run-isolated-tests) :procedure)))

(def (make-suite-filter (filter :? :string))
  => :procedure
  (if filter
    (begin
      (gerbil-load-expander!)
      (let* ((ctx (import-module ':std/text/rx #f #t))
             (compile-rx (: (resolve-module-export-value ctx 'compile-rx) :procedure))
             (rx-match?  (: (resolve-module-export-value ctx 'rx-match?) :procedure))
             (rx (compile-rx filter)))
        (lambda (sym) (rx-match? rx (if (symbol? sym) (symbol->string sym) sym)))))
    (lambda (_) #t)))

(def (main . args)
  (let-values (((global? verbosity filter isolate? cgroup parallel features paths)
                (parse-args args)))
    (unless global?
      (setup-local-pkg-env!))
    (gxtest-ensure-mir-runtime-env!)
    (exit
     (if (or isolate? parallel cgroup)
       ((load-isolate-runner)
        (collect-files paths) filter features verbosity global?
        (or parallel 1) cgroup)
       (run-tests paths filter features verbosity global?)))))

(def (run-tests args filter features verbosity (global? #f))
  (def expander-loaded? #f)
  (def (ensure-expander-loaded!)
    (unless expander-loaded?
      (gerbil-load-expander!)
      (current-expander-compile interpreter-compile)
      (when (pair? features)
        (let (root (core-context-root))
          (for-each (lambda (feature) (core-bind-feature! feature #f 0 root)) features)))
      (set! expander-loaded? #t)))

  (def (display-test-result result)
    (if (test-result-ok? result)
     (begin
       (displayln 'OK)
       (force-output))
     (notice-error `(HARNESS ,args) result)))

  (let* ((files   (collect-files args))
         (allow   (make-suite-filter filter))
         (cas-on? (gxtest-cas-enabled? #f)))
    (if (not cas-on?)
      (begin
        (ensure-expander-loaded!)
        (let* ((harness (prepare-harness files allow verbosity #f #f features ensure-expander-loaded!))
               (result  (test-run! harness)))
          (display-test-result result)
          (if (test-result-ok? result) 0 42)))
      (let (store (open-cas-store))
        (let (rc
              (cas-with-lease store
                (lambda (lease)
                  (let ((cas-ctx  (make-gxtest-cas-context store))
                        (orig-out (current-output-port))
                        (all-ok?  #t))
                    (for-each
                      (lambda (file)
                        (let* ((pre-key (with-catch (lambda (_) #f)
                                          (lambda ()
                                            (cas-gxtest-pass-key cas-ctx file filter features verbosity global?))))
                               (hit-bv  (and pre-key (cas-gxtest-lookup-pass cas-ctx pre-key lease))))
                          (if hit-bv
                            (begin
                              (when (fx> (u8vector-length hit-bv) 0)
                                (write-u8vector hit-bv orig-out)
                                (force-output orig-out)))
                            (let* ((cap-port (open-output-u8vector))
                                   (res      #f))
                              (unwind-protect
                                (parameterize ((current-output-port cap-port))
                                  (let ((harness (prepare-harness [file] allow verbosity cas-ctx lease features ensure-expander-loaded!)))
                                    (set! res (test-run! harness))
                                    (display-test-result res)))
                                (let (bv (get-output-u8vector cap-port))
                                  (when (fx> (u8vector-length bv) 0)
                                    (write-u8vector bv orig-out)
                                    (force-output orig-out))
                                  (if (and res (test-result-ok? res))
                                    (when pre-key
                                      (let (post-key
                                            (with-catch (lambda (_) #f)
                                              (lambda ()
                                                (cas-gxtest-pass-key (cas-gxtest-fresh-memo-context cas-ctx)
                                                                     file filter features verbosity global?))))
                                        (cas-gxtest-publish-pass! cas-ctx pre-key post-key file bv lease)))
                                    (set! all-ok? #f))
                                  ;; Uncached test execution may mutate shared fixtures, compiled modules,
                                  ;; or external libraries; refresh memo tables before the next file.
                                  (set! cas-ctx (cas-gxtest-fresh-memo-context cas-ctx))))))))
                      files)
                    (if all-ok? 0 42)))))
          (gxtest-maybe-emit-receipt!)
          rc)))))

(def +recursive-dir-suffix+ "/...")

(def (strip-recursive-dir-suffix (arg : :string)) => (Maybe :string)
  (and (string-suffix? +recursive-dir-suffix+ arg)
       (let (prefix-len (fx- (string-length arg) (string-length +recursive-dir-suffix+)))
         (if (fx= prefix-len 0)
           "/"
           (substring arg 0 prefix-len)))))

(def (collect-files (args : List)) => List
  (reverse!
   (foldl
    (lambda (arg result)
      (cond
       ((strip-recursive-dir-suffix arg)
        => (lambda (dir) (collect-files-r dir result)))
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

(def (prepare-harness (files           : List)
                      (allow?          : :procedure)
                      (verbosity       : :fixnum)
                      (cas-ctx         :? GxtestCasContext := #f)
                      (lease           :? CasLease := #f)
                      (features        : List := '())
                      (ensure-expander :? :procedure := #f))
  => TestHarness
  (let* ((modules
          (reverse!
           (foldl (lambda (file r)
                    (cons (prepare-module (: file :string) allow? cas-ctx lease features ensure-expander) r))
                  [] files)))
         (desc
          (object->string files))
         (config
          (TestConfig verbosity: verbosity capture-output?: #f)))
    (TestHarness desc config modules)))

(def (prepare-module/uncached (file            : :string)
                              (accept?         : :procedure)
                              (cas-ctx         :? GxtestCasContext)
                              (lease           :? CasLease)
                              (exp-key         :? :string)
                              (features        : List := '())
                              (ensure-expander :? :procedure := #f))
  => TestModule
  (try
   (when ensure-expander
     (ensure-expander))
   (let* ((ctx     (import-module file #f #f))
          (code    (and (module-context? ctx) (module-context-code ctx)))
          (_       (eval-module ctx))
          (exports (module-context-export ctx)))
     (let loop ((rest exports) (init-sym #f) (finish-sym #f) (all-suites []) (suites []))
       (match rest
         ([export . rest]
          (if (runtime-export? export)
            (let ((name (module-export-name export))
                  (bsym (export-binding-id export)))
              (cond
               ((eq? name 'test-setup!)
                (loop rest bsym finish-sym all-suites suites))
               ((eq? name 'test-cleanup!)
                (loop rest init-sym bsym all-suites suites))
               (else
                (let (name-str (symbol->string name))
                  (if (string-suffix? "-test" name-str)
                    (let (all-next (cons (cons name-str bsym) all-suites))
                      (if (accept? name-str)
                        (loop rest init-sym finish-sym all-next
                              (cons (: (##eval bsym) TestSuite) suites))
                        (loop rest init-sym finish-sym all-next suites)))
                    (loop rest init-sym finish-sym all-suites suites))))))
            (loop rest init-sym finish-sym all-suites suites)))
         (else
          ;; Populate Layer 2 Expansion CAS with Pre/Post Torn-Commit Gate before releasing AST.
          (when (and cas-ctx exp-key code (module-context? ctx))
            (with-catch void
              (lambda ()
                (let* ((scm      (parameterize ((current-expander-context ctx)
                                                (current-expander-phi 0))
                                   (interpreter-compile code)))
                       (rew      (cas-gxtest-rewrite-expanded-form scm))
                       (post-key (and rew
                                      (cas-gxtest-expand-key (cas-gxtest-fresh-memo-context cas-ctx)
                                                             file features))))
                  (when (and rew post-key)
                    (cas-gxtest-publish-expand! cas-ctx exp-key post-key file rew
                                                init-sym finish-sym
                                                (reverse all-suites) lease))))))
          (when (module-context? ctx)
            (set! (module-context-code ctx) #f))
          (TestModule file
                      (reverse! suites)
                      []
                      (if init-sym (: (##eval init-sym) :procedure) void)
                      (if finish-sym (: (##eval finish-sym) :procedure) void))))))
   (catch (e)
      ;; import failed
      (TestModule file
                  []
                  []
                  (lambda () (raise e))
                  void))))

(def (prepare-module (file            : :string)
                     (accept?         : :procedure)
                     (cas-ctx         :? GxtestCasContext := #f)
                     (lease           :? CasLease := #f)
                     (features        : List := '())
                     (ensure-expander :? :procedure := #f))
  => TestModule
  (let* ((exp-key (and cas-ctx
                       (with-catch (lambda (_) #f)
                         (lambda () (cas-gxtest-expand-key cas-ctx file features)))))
         (hit     (and cas-ctx exp-key
                       (cas-gxtest-lookup-expand cas-ctx exp-key lease))))
    (if hit
      (try
       (let ((body        (vector-ref hit 0))
             (init-sym    (vector-ref hit 1))
             (finish-sym  (vector-ref hit 2))
             (suite-alist (vector-ref hit 3)))
         ;; Run live runtime `.o1` imports + definitions from cached core Scheme body
         ;; WITHOUT loading the Gerbil expander (Zero-Expander Semantic Early Cutoff!).
         (##eval body)
         (let ((init   (if init-sym (: (##eval init-sym) :procedure) void))
               (finish (if finish-sym (: (##eval finish-sym) :procedure) void))
               (suites
                (let lp ((rest suite-alist) (acc []))
                  (if (null? rest)
                    (reverse! acc)
                    (let* ((p        (car rest))
                           (name-str (car p))
                           (bsym     (cdr p)))
                      (if (accept? name-str)
                        (lp (cdr rest) (cons (: (##eval bsym) TestSuite) acc))
                        (lp (cdr rest) acc)))))))
           (TestModule file suites [] init finish)))
       (catch (_)
         ;; Fail-open: evict bad expansion entry and run uncached expansion (loads expander lazily).
         (when (and cas-ctx exp-key)
           (with-catch void (lambda () (cas-evict-manifest! (GxtestCasContext-store cas-ctx) exp-key))))
         (prepare-module/uncached file accept? #f #f #f features ensure-expander)))
      (prepare-module/uncached file accept? cas-ctx lease exp-key features ensure-expander))))

(def (runtime-export? exported)
  (fx= (module-export-phi exported) 0))

(def (export-binding-id exported)
  (binding-id (core-resolve-module-export exported)))

(def (eval-export exported)
  (eval (export-binding-id exported)))
