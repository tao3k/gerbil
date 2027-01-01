;;; -*- Gerbil -*-
;;; © vyzo
;;; tool to run tests without the need of glue code
(import :gerbil/expander
        :gerbil/interpreter
        :std/cli/getopt
        :std/error
        :std/iter
        :std/hash/misc
        (only-in :std/io/util with-buffered-reader)
        :std/make/cas
        :std/os/process
        :std/sync/wg
        :std/text/rx
        :std/test/base
        ./env)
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

(def (gxtest-child-env)
  => List
  (cons "GERBIL_GXTEST_CHILD=1"
        (map (lambda (e) (string-append (car e) "=" (cdr e)))
             (filter (lambda (e) (not (string=? (car e) "GERBIL_GXTEST_CHILD")))
                     (get-environment-variables)))))

(def (features->list features)
  (map string->symbol (string-split features #\,)))

(def (main . args)
  (call-with-getopt gxtest-main args
    program: "gxtest"
    help: "run Gerbil tests"
    global-env-flag
    (option 'verbosity "-v" "--verbosity"
            value: parse-verbosity
            default: 3
            help: "set the test verbosity mode")
    (option 'run "-r" "--run"
            help: "only run test suites whose name matches a given regex")
    (flag 'isolate "--isolate"
          help: "run each test module in a fresh subprocess")
    (option 'cgroup "--cgroup"
            help: "run isolated modules in a delegated Linux cgroup v2 directory")
    (option 'parallel "--parallel"
            value: parse-parallelism
            help: "run up to N test module subprocesses concurrently (implies --isolate)")
    ;; TODO this should be a multi-option for multiple feature when getopt supports it
    (option 'features "-D"
            value: features->list
            default: []
            help: "define one or more conditional expansion feature (comma separated) for enabling tests that require external services")
    (rest-arguments 'args
                    help: "test files or directories to execute tests in; appending /... to a directory will recursively execute the tests in it. If no arguments are passed, all tests in the current directory are executed.")))

(def (gxtest-ensure-mir-runtime-env!)
  => :void
  (unless (getenv "GAMBIT_LIBMIR" #f)
    (with-catch void
      (lambda ()
        (using (tc (cas-current-toolchain) :- CasToolchain)
          (when tc.libmir-path
            (setenv "GAMBIT_LIBMIR" tc.libmir-path))))))
  (void))

(def (gxtest-main opt)
  (setup-local-env! opt)
  (gxtest-ensure-mir-runtime-env!)
  (let-hash opt
    (let (args (if (null? .args) ["."] .args))
      (exit
       (if (or .?isolate .?parallel .?cgroup)
         (run-isolated-tests args .?run .features .verbosity .?global-env
                             (or .?parallel 1) .?cgroup)
         (run-tests args .?run .features .verbosity .?global-env))))))

(def (parse-verbosity (value : :string))
  => :fixnum
  (let (level (string->number value))
    (if (and (fixnum? level) (fx>= level 0))
      level
      (error "expected a non-negative integer"))))

(def (parse-parallelism (value : :string))
  => :fixnum
  (let (cores (string->number value))
    (if (and (fixnum? cores) (fxpositive? cores))
      cores
      (error "expected a positive integer"))))

(def (run-isolated-tests (args : List) (filter :? :string)
                        (features : List) (verbosity : :fixnum)
                        (global? : :boolean) (cores : :fixnum) (cgroup :? :string))
  => :fixnum
  (def files (collect-files args))
  (def program (path-expand "~~bin/gxtest"))
  (def options
    [program "-v" (number->string verbosity)
     (if global? ["-g"] []) ...
     (if filter ["-r" filter] []) ...
     (if (pair? features)
       ["-D" (string-join (map symbol->string features) ",")]
       [])
     ...])
  (def failures [])
  (def output-lock (make-mutex 'gxtest-output))
  (def (emit-bytes! (bv : :u8vector))
    (when (fx> (u8vector-length bv) 0)
      (with-lock output-lock
        (lambda ()
          (write-u8vector bv (current-output-port))
          (force-output)))))
  (def (relay-output (child : Process) (file : :string) (capture-port :? :port := #f))
    (def prefix (string-append "[" file "] "))
    (def prefix-bv (string->utf8 prefix))
    (def (emit! (bytes : :u8vector))
      (when capture-port
        (write-u8vector prefix-bv capture-port)
        (write-u8vector bytes capture-port)
        (write-u8 10 capture-port))
      (with-lock output-lock
        (lambda ()
          (display prefix)
          (write-u8vector bytes (current-output-port))
          (write-u8 10)
          (force-output))))
    (with-buffered-reader (reader (child.stdout))
      ;; get-output-u8vector drains the bytes accumulated since the last line.
      (let (line (open-output-u8vector))
        (let loop ()
          (let (byte (reader.read-u8))
            (cond
             ((eof-object? byte)
              (let (tail (get-output-u8vector line))
                (unless (fxzero? (u8vector-length tail)) (emit! tail))))
             ((eqv? byte 10)
              (emit! (get-output-u8vector line))
              (loop))
             (else
              (write-u8 byte line)
              (loop))))))))
  (def (failed! (file : :string) (detail : :string))
    (with-lock output-lock
      (lambda ()
        (set! failures (cons (cons file detail) failures))
        (displayln "ERROR MODULE " file " " detail)
        (force-output))))
  (def cas-on? (gxtest-cas-enabled? cgroup))
  (def child-env (and cas-on? (gxtest-child-env)))
  (def uncached-runs 0)
  (def (active-cas-ctx (cas-ctx :? GxtestCasContext))
    (and cas-ctx
         (if (fx> (with-lock output-lock (lambda () uncached-runs)) 0)
           (cas-gxtest-fresh-memo-context cas-ctx)
           cas-ctx)))
  (def (run-batch! (cas-ctx :? GxtestCasContext) (lease :? CasLease))
    (def wg (and (fx> cores 1) (pair? files) (make-wg (min cores (length files)))))
    (for (file files)
      (wg-add! wg
        (lambda ()
          (try
           (let* ((file-ctx (active-cas-ctx cas-ctx))
                  (pre-key  (and file-ctx
                                 (with-catch (lambda (_) #f)
                                   (lambda ()
                                     (cas-gxtest-pass-key file-ctx file filter features verbosity global? 'isolated)))))
                  (hit-bv   (and file-ctx pre-key
                                 (cas-gxtest-lookup-pass file-ctx pre-key lease))))
             (if hit-bv
               (emit-bytes! hit-bv)
               (let (cap-port (and file-ctx pre-key (open-output-u8vector)))
                 (using (child (if child-env
                                 (start-process! program [options ... "--" file]
                                   gxexec: #t cgroup: cgroup
                                   environment: child-env
                                   stdin-redirection: #f stderr-to-stdout: #t)
                                 (start-process! program [options ... "--" file]
                                   gxexec: #t cgroup: cgroup
                                   stdin-redirection: #f stderr-to-stdout: #t))
                               : Process)
                   (unwind-protect!
                     (begin
                       (relay-output child file cap-port)
                       (using (result (child.wait) : ProcessExit)
                         (cond
                          (result.signal (failed! file (string-append "signal " (number->string result.signal))))
                          ((not (eqv? result.code 0))
                           (failed! file (string-append "exit status " (number->string result.code))))
                          ((and file-ctx pre-key cap-port)
                           (let (post-key
                                 (with-catch (lambda (_) #f)
                                   (lambda ()
                                     (cas-gxtest-pass-key (cas-gxtest-fresh-memo-context file-ctx)
                                                          file filter features verbosity global? 'isolated))))
                             (cas-gxtest-publish-pass! file-ctx pre-key post-key file
                                                       (get-output-u8vector cap-port) lease))))))
                     (begin
                       ;; Uncached child may mutate shared fixtures, compiled modules,
                       ;; external libraries, or extra inputs; refresh subsequent tasks.
                       (with-lock output-lock
                         (lambda () (set! uncached-runs (fx1+ uncached-runs))))
                       (child.close)))))))
           (catch (e)
             (failed! file (exception->string e)))))))
    (wg-wait! wg))
  (if cas-on?
    (let (store (open-cas-store))
      (cas-with-lease store
        (lambda (lease)
          (run-batch! (make-gxtest-cas-context store) lease)))
      (gxtest-maybe-emit-receipt!))
    (run-batch! #f #f))
  (if (null? failures)
    0
    (begin
      (displayln "FAILED MODULES (" (length failures) "):")
      (for-each
        (lambda (failure)
          (displayln "  " (car failure) ": " (cdr failure)))
        (reverse! failures))
      (force-output)
      42)))

(def (run-tests args filter features verbosity (global? #f))
  (def expander-loaded? #f)
  (def (ensure-expander-loaded!)
    (unless expander-loaded?
      (gerbil-load-expander!)
      (current-expander-compile interpreter-compile)
      (when features
        (let (root (core-context-root))
          (for (feature features)
            (core-bind-feature! feature #f 0 root))))
      (set! expander-loaded? #t)))

  (def (display-test-result result)
    (if (test-result-ok? result)
     (begin
       (displayln 'OK)
       (force-output))
     (notice-error `(HARNESS ,args) result)))

  (let* ((files   (collect-files args))
         (allow   (if filter
                    (let (rx (compile-rx filter))
                      (lambda (sym) (rx-match? rx (if (symbol? sym) (symbol->string sym) sym))))
                    (lambda (sym) #t)))
         (cas-on? (gxtest-cas-enabled? #f))
         (child?  (and (getenv "GERBIL_GXTEST_CHILD" #f) #t)))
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
                  (let (cas-ctx (make-gxtest-cas-context store))
                    (if child?
                      ;; Isolated child: parent already handles Layer 1 pass-receipt CAS;
                      ;; child leverages Layer 2 expansion CAS with ZERO expander load on hit!
                      (let* ((harness (prepare-harness files allow verbosity cas-ctx lease features ensure-expander-loaded!))
                             (result  (test-run! harness)))
                        (display-test-result result)
                        (if (test-result-ok? result) 0 42))
                      ;; Direct serial invocation: Layer 1 pass-receipt CAS (zero expander load on hit!)
                      ;; + Layer 2 expansion CAS (zero expander load on hit!) on miss.
                      (let ((orig-out (current-output-port))
                            (all-ok?  #t))
                        (for (file files)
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
                        (if all-ok? 0 42)))))))
          (gxtest-maybe-emit-receipt!)
          rc)))))

(def (collect-files args)
  (reverse!
   (for/fold (result []) (arg args)
     (cond
      ((string-suffix? "/..." arg)
       (collect-files-r (substring arg 0 (- (string-length arg) 4)) result))
      ((eq? (file-type arg) 'directory)
       (for/fold (result result) (file (get-directory-files arg))
         (if (string-suffix? "-test.ss" file)
           (cons (string-append arg "/" file) result)
           result)))
      (else
       (cons arg result))))))

(def (collect-files-r dir result)
  (for/fold (result result) (arg (get-directory-files dir))
    (cond
     ((member arg '("." ".."))
      result)
     ((eq? (file-type (string-append dir "/" arg)) 'directory)
      (collect-files-r (string-append dir "/" arg) result))
     ((string-suffix? "-test.ss" arg)
      (cons (string-append dir "/" arg) result))
     (else result))))

(def (get-directory-files dir)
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
          (for/fold (r []) (file files : :string)
            (cons (prepare-module file allow? cas-ctx lease features ensure-expander) r)))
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
