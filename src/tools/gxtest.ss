;;; -*- Gerbil -*-
;;; © vyzo
;;; tool to run tests without the need of glue code
(import :gerbil/expander
        (only-in :gerbil/compiler/base
                 available-build-cores
                 jobserver-active?
                 jobserver-with-root
                 jobserver-with-token)
        (only-in :gerbil/runtime/init gerbil-load-expander!)
        :std/actor/nursery
        (only-in :std/actor/interaction <- -->)
        :std/cli/getopt
        :std/crypto/digest
        :std/encoding/hex
        :std/error
        :std/iter
        :std/hash/misc
        :std/io
        :std/list/plist
        :std/make/broker
        :std/make/cas
        :std/make/daemon
        :std/make/vfs
        :std/os/pid
        :std/os/process
        :std/os/zygote
        :std/sync/atomic
        :std/sync/completion
        :std/sync/nursery
        :std/text/pregexp
        :std/test/base
        ./env)
(export main order-parallel-files test-file-heavy? test-file-requires-process?
        test-file-requires-fresh-process?
        compute-test-cache-key
        gxtest-try-daemon-port gxtest-relocatable-path
        gxtest-cas-hit? gxtest-cas-publish-pass!
        gxtest-mem-proc-cap gxtest-hybrid-budget gxtest-worker-gambopt
        load-cache-digest-db cache-digest-db-lookup-dur cache-digest-db-record-dur!
        gxtest-zygote-key gxtest-zygote-socket-paths
        gxtest-zygote-ffi-or-side-effect-module?
        gxtest-zygote-collect-prewarm-imports
        gxtest-zygote-record-watched!
        gxtest-zygote-eligible?)

(extern namespace: #f ##cvmr ##process-statistics ##get-max-heap)

(def +gxtest-worker-max-jobs+ 32)
(def +gxtest-dispatcher-proto+ "gxtest/dispatcher")

;; (`inv_SchemeFrontendWithinPCores`):
;; Scale Gambit SMP VPs monotonically UP to P-cores (`min(cores, broker-host-perf-cores)`),
;; preventing slow E-cores from stalling STW-GC barriers across P-cores while never
;; retiring live VPs mid-process.
(def (ensure-smp-test-runtime! (cores : :fixnum))
  (when (and (gerbil-runtime-smp?) (fx> cores 1))
    (let* ((pcores (broker-host-perf-cores))
           (target (max 1 (min cores pcores))))
      (when (fx> target (##current-vm-processor-count))
        (##cvmr target)))))

(def (features->list features)
  (map string->symbol (string-split features #\,)))

(def (main . args)
  (call-with-getopt gxtest-main args
    program: "gxtest"
    help: "run Gerbil tests"
    global-env-flag
    (flag 'quiet "-q" "--quiet"
          help: "run tests at quiet verbosity")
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
            help: "run up to N test worker subprocesses concurrently (defaults to available build cores for multi-file runs; combine with --isolate for a fresh process per module)")
    (option 'worker-token "--worker-token"
            help: "internal persistent worker token for parallel execution")
    (flag 'no-cache "--no-cache"
          help: "disable content-addressed incremental test caching and run all matching tests")
    (option 'cache-dir "--cache-dir"
            help: "directory for incremental test cache receipts (defaults to <gerbil-path>/cache/gxtest)")
    (option 'cas-dir "--cas-dir"
            help: "override local shared CAS directory for cross-project/remote pass-only test receipts")
    (option 'remote-cas "--remote-cas"
            help: "remote CAS directory or http(s):// URL mirror for verified pass-only test receipts")
    (flag 'push-cas "--push-cas"
          help: "enable write-through push of passing test receipts to --remote-cas")
    (option 'auth-token "--auth-token"
            help: "Bearer token for authenticated HTTP remote CAS")
    (flag 'no-daemon "--no-daemon"
          help: "bypass resident workspace daemon auto-attach")
    (flag 'no-zygote "--no-zygote"
          help: "bypass resident copy-on-write fork zygote")
    (option 'zygote-server "--zygote-server"
            help: "internal resident copy-on-write zygote unix socket path")
    (option 'zygote-lock "--zygote-lock"
            help: "internal resident copy-on-write zygote lock path")
    (option 'zygote-idle "--zygote-idle"
            help: "internal resident zygote idle timeout in seconds")
    ;; TODO this should be a multi-option for multiple feature when getopt supports it
    (option 'features "-D"
            value: features->list
            default: []
            help: "define one or more conditional expansion feature (comma separated) for enabling tests that require external services")
    (rest-arguments 'args
                    help: "test files or directories to execute tests in; appending /... to a directory will recursively execute or tests in it. If no arguments are passed, all tests in the current directory are executed.")))

;; (`inv_SingleSourceDaemonProbeLazyAndSafe`):
;; Delegate to canonical `workspace-daemon-try-port` in `:std/make/daemon`.
(def (gxtest-try-daemon-port (state-dir : :string))
  (workspace-daemon-try-port state-dir))

(def (gxtest-ensure-dir-prefix (dir : :string))
  (let ((n (vfs-canonicalize-path (path-expand dir))))
    (if (and (fx> (string-length n) 0)
             (eqv? (string-ref n (fx1- (string-length n))) #\/))
      n
      (string-append n "/"))))

;; Verify that requested CLI args lie strictly inside the workspace daemon's scope.
;; Returns `'all` for workspace-wide runs (`"."` / `"./..."`), a non-empty list of
;; test-ID symbols for in-workspace `*-test.ss` files, or `#f` if out-of-scope.
(def (gxtest-daemon-target-ids (cwd : :string) (args : :list))
  (cond
   ((or (null? args)
        (equal? args '("."))
        (equal? args '("./...")))
    'all)
   (else
    (let ((cwd-pfx (gxtest-ensure-dir-prefix cwd)))
      (let lp ((rest args) (ids '()))
        (if (null? rest)
          (and (pair? ids) (reverse ids))
          (let* ((a (car rest))
                 (p (and (string? a) (file-exists? a) (vfs-canonicalize-path (path-expand a cwd)))))
            (if (and p
                     (eq? (file-type p) 'regular)
                     (string-suffix? "-test.ss" p)
                     (string-prefix? cwd-pfx p))
              (lp (cdr rest)
                  (cons (string->symbol (path-strip-extension (path-strip-directory p))) ids))
              #f))))))))

(def (gxtest-try-daemon-test (args : :list) (verbosity : :fixnum))
  (let* ((cwd (path-normalize (current-directory)))
         (targets (gxtest-daemon-target-ids cwd args))
         (state-dir (and targets (vfs-canonicalize-path (path-expand ".gerbil/daemon" cwd))))
         (dport (and state-dir (gxtest-try-daemon-port state-dir))))
    (and dport
         (let* ((req (if (eq? targets 'all) '(test) (cons 'test targets)))
                (reply (with-catch (lambda (_) #f)
                         (lambda () (workspace-daemon-rpc-request dport req)))))
           (match reply
             (['ok rows]
              (if (and (pair? rows)
                       (or (eq? targets 'all)
                           (fx= (length rows) (length targets))))
                (let* ((failed (filter (lambda (r) (not (eq? (cadr r) 'pass))) rows))
                       (cached (length (filter caddr rows))))
                  (when (fx> verbosity VERBOSITY-QUIET)
                    (for-each (lambda (r) (displayln "[daemon] FAIL " (car r) " [" (cadr r) "]")) failed)
                    (displayln "[daemon] " (if (null? failed) "OK" "FAILED")
                               " (" (length rows) " tests: "
                               (fx- (length rows) (length failed)) " passed, "
                               (length failed) " failed, "
                               cached " cached)")
                    (force-output))
                  (if (null? failed) 0 42))
                #f))
             (_ #f))))))

;; (`inv_RelocatableCasKeyCrossMachineHit`):
;; Normalize `$GP/` (GERBIL_PATH), `$CWD/` (workspace root), and `$GH/` (GERBIL_HOME)
;; path prefixes so identical test suites at different checkout directories share CAS keys!
(def (gxtest-relocatable-path (path : :string) (roots : :vector))
  ;; roots = #(gp-pfx cwd-pfx gh-pfx)
  (let ((gp  (vector-ref roots 0))
        (cwd (vector-ref roots 1))
        (gh  (vector-ref roots 2)))
    (cond
     ((and gp (string-prefix? gp path))
      (string-append "$GP/" (substring path (string-length gp) (string-length path))))
     ((and cwd (string-prefix? cwd path))
      (string-append "$CWD/" (substring path (string-length cwd) (string-length path))))
     ((and gh (string-prefix? gh path))
      (string-append "$GH/" (substring path (string-length gh) (string-length path))))
     (else path))))

(def (gxtest-shared-cas-dir (cli-cas-dir :? :string))
  (or cli-cas-dir
      (let ((home (getenv "HOME" #f)))
        (if (and home (> (string-length home) 0))
          (path-expand ".gerbil/cache/cas" home)
          (path-expand "cache/cas" (gerbil-path))))))

;; (`inv_RemoteCasPassOnlyNoFailedReceipt`, `inv_RemoteCasReadOnlyRespectsPushFlag`):
;; Open unified `:std/make/cas` store for verified read-through (and explicit `--push-cas` write-through).
(def (gxtest-open-cas-store (incremental? : :boolean)
                            (cas-dir :? :string)
                            (remote-cas :? :string)
                            (push-cas? : :boolean)
                            (auth-token :? :string))
  (and incremental?
       (or cas-dir remote-cas push-cas?)
       (open-cas-store (gxtest-shared-cas-dir cas-dir)
                       remote: remote-cas
                       write-through?: (and remote-cas push-cas? #t)
                       auth-token: auth-token)))

(def (gxtest-cas-hit? cas (key :? :string))
  (and cas key
       (with-catch
        (lambda (_) #f)
        (lambda () (and (cas-lookup-manifest cas key) #t)))))

(def (gxtest-cas-publish-pass! cas (key :? :string) (file : :string))
  (when (and cas key)
    (with-catch
     void
     (lambda ()
       (let* ((payload (string->utf8 (string-append "gxtest-pass-v1 " (path-strip-directory file) "\n")))
              (dig (cas-put-bytes! cas payload)))
         (cas-publish-manifest! cas key (list (vector "verdict.pass" dig (u8vector-length payload) #f))))))))

(def (gxtest-main opt)
  (setup-local-env! opt)
  (let-hash opt
    (let* ((args (if (null? .args) ["."] .args))
           (verbosity (if .?quiet VERBOSITY-QUIET .verbosity))
           (incremental? (not .?no-cache))
           (cache-dir (or .?cache-dir (default-gxtest-cache-dir)))
           (default-cores (available-build-cores))
           (has-daemon-override?
            (or .?no-daemon .?no-cache .?isolate .?parallel .?cgroup
                .?run (pair? .features) .?cache-dir .?cas-dir
                .?remote-cas .?push-cas .?auth-token .?global-env .?worker-token))
           (cas (gxtest-open-cas-store incremental? .?cas-dir .?remote-cas (and .?push-cas #t) .?auth-token)))
      (exit
       (cond
        (.?zygote-server
         (run-zygote-server .zygote-server
                            (or .?zygote-lock (string-append .zygote-server ".lock"))
                            .features
                            (if .?zygote-idle (or (string->number .zygote-idle) 300.0) 300.0)))
        (.?worker-token
         (run-worker .worker-token .?run .features verbosity))
        ((and (not has-daemon-override?)
              (gxtest-try-daemon-test args verbosity))
         => identity)
        ((and (gxtest-zygote-eligible? .?no-zygote .?no-daemon .?cgroup .?isolate .?worker-token)
              (or .?parallel
                  (fx>= default-cores 3)
                  (fx<= (length (collect-files args)) 1))
              (run-zygote-tests args .?run .features verbosity .?global-env
                                (or .?parallel default-cores)
                                incremental? cache-dir cas))
         => identity)
        ((or .?isolate .?parallel .?cgroup)
         (run-isolated-tests args .?run .features verbosity .?global-env
                             (or .?parallel 1) .?cgroup (and .?isolate #t)
                             incremental? cache-dir cas
                             #f #f #f #f #f (and .?parallel #t)))
        ((fx> (length (collect-files args)) 1)
;; Capability-Aware Hybrid Execution (all core counts 1..N):
         ;; Pure unit tests run in-process inside isolated thread-groups sharing ONE warm expander
         ;; (~10x lower RSS, zero Gambit VM fork storm), while global-capability / heavy tests
         ;; (and any crashed pure test retry) run in bounded isolated OS subprocesses!
         (run-hybrid-tests args .?run .features verbosity .?global-env
                           default-cores incremental? cache-dir cas))
        (else
         (run-tests args .?run .features verbosity .?global-env
                    incremental? cache-dir cas)))))))

(def (parse-verbosity (value : :string))
  => :fixnum
  (let ((n (string->number value)))
    (if (and (fixnum? n) (fx>= n 0) (fx<= n 7))
      n
      (raise-bad-argument gxtest "integer 0..7 for --verbosity" value))))

(def (parse-parallelism (value : :string))
  => :fixnum
  (let (cores (string->number value))
    (if (and (fixnum? cores) (fxpositive? cores))
      cores
      (raise-bad-argument gxtest "positive integer for --parallel" value))))

(def +heavy-test-indicators+
  '(:gerbil/compiler :std/make :std/misc/process
    open-process start-process! run-process
    compile-module compile-exe))

;; (`inv_GlobalCapTestNeverRunsInProcess`, `inv_GlobalCapAndFfiNeverSharePersistentWorker`):
;; Two-tier static + transitive capability taxonomy:
;;   - Tier B (`fresh-proc`): process-irreversible native C-FFI / dylib static state,
;;     global pool teardown (`shutdown-*`), OS signals, actors, or servers that CANNOT
;;     be restored between sequential jobs and MUST ALWAYS run in a fresh OS process
;;     (both in hybrid mode and in `--parallel N`).
;;   - Tier A (`global-cap`, superset of Tier B): also includes sequential-restorable
;;     process-global state (`setenv`, `current-directory`, child processes, compiler/make)
;;     that cannot run concurrently across in-process thread-groups in hybrid mode, though
;;     `run-worker` cleanly snapshots and restores env/cwd/load-path between sequential jobs.
(def +gxtest-fresh-proc-prefixes+
  '(":std/os/signal" ":std/foreign" ":std/ffi" ":std/actor"
    ":std/net/httpd" ":std/net/http/server"))

(def +gxtest-fresh-proc-symbols+
  '(exit kill open-tcp-server
    begin-ffi begin-foreign c-lambda c-define c-declare load-module dlopen))

(def +gxtest-global-cap-prefixes+
  (append +gxtest-fresh-proc-prefixes+
          '(":std/os/process" ":std/os/fd" ":std/misc/process"
            ":gerbil/compiler" ":std/make")))

(def +gxtest-global-cap-symbols+
  (append +gxtest-fresh-proc-symbols+
          '(setenv current-directory open-process start-process! run-process
            invoke compile-module compile-exe)))

(def (string-contains-sub? (s : :string) (sub : :string))
  (let ((n (string-length s))
        (m (string-length sub)))
    (let lp ((i 0))
      (and (fx<= (fx+ i m) n)
           (or (let eq-lp ((j 0))
                 (or (fx= j m)
                     (and (eqv? (string-ref s (fx+ i j)) (string-ref sub j))
                          (eq-lp (fx1+ j)))))
               (lp (fx1+ i)))))))

(def (symbol-matches-cap-set? (sym : :symbol) (syms : :list) (prefixes : :list))
  (or (and (memq sym syms) #t)
      (let ((s (symbol->string sym)))
        (or (string-prefix? "shutdown-" s)
            (and (fx> (string-length s) 1)
                 (eqv? (string-ref s 0) #\:)
                 (or (string-suffix? "/ffi" s)
                     (string-contains-sub? s "/ffi/")
                     (string-contains-sub? s "/csrc/")))
            (ormap (lambda (pfx)
                     (and (string-prefix? pfx s)
                          (or (fx= (string-length s) (string-length pfx))
                              (eqv? (string-ref s (string-length pfx)) #\/))))
                   prefixes)))))

(def (symbol-is-fresh-proc-cap? (sym : :symbol))
  (symbol-matches-cap-set? sym +gxtest-fresh-proc-symbols+ +gxtest-fresh-proc-prefixes+))

(def (symbol-is-global-cap? (sym : :symbol))
  (symbol-matches-cap-set? sym +gxtest-global-cap-symbols+ +gxtest-global-cap-prefixes+))

(def (datum-matches-cap? x sym-pred)
  (cond
   ((symbol? x) (sym-pred x))
   ((pair? x)
    (or (datum-matches-cap? (car x) sym-pred)
        (datum-matches-cap? (cdr x) sym-pred)))
   ((vector? x)
    (let ((len (vector-length x)))
      (let lp ((i 0))
        (and (fx< i len)
             (or (datum-matches-cap? (vector-ref x i) sym-pred)
                 (lp (fx1+ i)))))))
   (else #f)))

(def (gxtest-user-module-import? spec)
  (cond
   ((string? spec) #t)
   ((symbol? spec)
    (let ((s (symbol->string spec)))
      (and (fx> (string-length s) 1)
           (or (eqv? (string-ref s 0) #\.)
               (and (eqv? (string-ref s 0) #\:)
                    (not (string-prefix? ":std/" s))
                    (not (string-prefix? ":gerbil/" s)))))))
   (else #f)))

(def (gxtest-default-search-dirs)
  (let* ((lp (load-path))
         (hlib (path-expand "lib" (gerbil-home)))
         (all (if (member hlib lp) lp (append lp [hlib]))))
    (filter (lambda (d) (and (string? d) (file-exists? d))) all)))

(def (file-direct-matches-cap? (file : :string) sym-pred)
  (call-with-input-file file
    (lambda (port)
      (let lp ()
        (let (form (read port))
          (cond
           ((eof-object? form) #f)
           ((datum-matches-cap? form sym-pred) #t)
           (else (lp))))))))

;; Shared fail-closed static + transitive capability walker.
(def (test-file-matches-cap? (file : :string) sym-pred (search-dirs #f))
  => :boolean
  (with-catch
   (lambda (_) #t)
   (lambda ()
     (or (file-direct-matches-cap? file sym-pred)
         (let ((dirs (or search-dirs (gxtest-default-search-dirs)))
               (visited (make-hash-table)))
           (def (walk-file! path is-root?)
             (let ((npath (path-normalize path)))
               (if (hash-key? visited npath)
                 #f
                 (begin
                   (hash-put! visited npath #t)
                   (if (and (not is-root?)
                            (string-suffix? ".ss" npath)
                            (file-direct-matches-cap? npath sym-pred))
                     #t
                     (let-values (((imports _includes) (cache-read-file-deps npath)))
                       (if (not imports)
                         #t
                         (let ((cur-dir (path-directory npath)))
                           (ormap
                            (lambda (imp)
                              (cond
                               ((and (symbol? imp) (sym-pred imp)) #t)
                               ((gxtest-user-module-import? imp)
                                (let ((dep-path
                                       (cond
                                        ((string? imp)
                                         (cache-resolve-relative cur-dir imp))
                                        ((and (symbol? imp) (eqv? (string-ref (symbol->string imp) 0) #\.))
                                         (cache-resolve-relative cur-dir (symbol->string imp)))
                                        ((symbol? imp)
                                         (alet (res (cache-resolve-library dirs imp))
                                           (car res)))
                                        (else #f))))
                                  (and dep-path (walk-file! dep-path #f))))
                               (else #f)))
                            imports)))))))))
           (walk-file! file #t))))))

;; Tier A: returns #t if `file` cannot run concurrently in-process in `run-hybrid-tests`.
(def (test-file-requires-process? (file : :string) (search-dirs #f))
  => :boolean
  (test-file-matches-cap? file symbol-is-global-cap? search-dirs))

;; Tier B: returns #t if `file` uses process-irreversible C-FFI / global teardown / signal /
;; actor / server capabilities and MUST ALWAYS execute in a fresh isolated OS process.
(def (test-file-requires-fresh-process? (file : :string) (search-dirs #f))
  => :boolean
  (test-file-matches-cap? file symbol-is-fresh-proc-cap? search-dirs))

(def (datum-has-heavy-indicator? x)
  (let ((visited (make-hash-table-eq)))
    (let walk ((v x))
      (cond
       ((symbol? v) (and (memq v +heavy-test-indicators+) #t))
       ((pair? v)
        (if (hash-get visited v)
          #f
          (begin
            (hash-put! visited v #t)
            (or (walk (car v))
                (walk (cdr v))))))
       ((vector? v)
        (if (hash-get visited v)
          #f
          (begin
            (hash-put! visited v #t)
            (let ((len (vector-length v)))
              (let lp ((i 0))
                (and (fx< i len)
                     (or (walk (vector-ref v i))
                         (lp (fx1+ i)))))))))
       (else #f)))))

;; Structurally classify tests that invoke the compiler, build system, or child
;; processes so small integration suites start early rather than forming a tail.
(def (test-file-heavy? (file : :string))
  => :boolean
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file file
       (lambda (port)
         (let lp ()
           (let (form (read port))
             (cond
              ((eof-object? form) #f)
              ((datum-has-heavy-indicator? form) #t)
              (else (lp))))))))))

(def (interleave-lists xs ys)
  (let lp ((a xs) (b ys) (acc []))
    (cond
     ((null? a) (append (reverse acc) b))
     ((null? b) (append (reverse acc) a))
     (else (lp (cdr a) (cdr b) (cons (car b) (cons (car a) acc)))))))

(def (order-parallel-files (files : :list) (dur-db #f))
  => :list
;; (`inv_HybridPcoreTotalVmBudgetAndLpt`):
  ;; Two-tier interleaved critical-path LPT scheduling: partition compilation/subprocess
  ;; integration tests from pure unit tests, sort each tier by recorded wall duration (ms)
  ;; descending (falling back to file size descending, alphabetical tie-break), and
  ;; interleave 1:1 so critical-path suites launch immediately at t=0.
  (def (sort-tier entries)
    (map (lambda (v) (vector-ref v 0))
         (list-sort (lambda (a b)
                      (let ((da (vector-ref a 1)) (db (vector-ref b 1))
                            (sa (vector-ref a 2)) (sb (vector-ref b 2)))
                        (cond
                         ((and da db)
                          (if (fx= da db)
                            (if (fx= sa sb)
                              (string<? (vector-ref a 0) (vector-ref b 0))
                              (fx> sa sb))
                            (fx> da db)))
                         (da #t)
                         (db #f)
                         ((fx= sa sb)
                          (string<? (vector-ref a 0) (vector-ref b 0)))
                         (else (fx> sa sb)))))
                    entries)))
  (def (classify-file file)
    (let ((dur (and dur-db (cache-digest-db-lookup-dur dur-db file)))
          (sz (with-catch (lambda (_) 0)
                (lambda () (file-info-size (file-info file))))))
      (vector file dur sz (test-file-heavy? file))))
  (let* ((n (length files))
         (cores (available-build-cores))
         (classified
          (if (and (fx> cores 1) (fx>= n 32))
            (begin
              (ensure-smp-test-runtime! cores)
              (parallel-map classify-file files workers: (min cores (broker-host-perf-cores) n)))
            (map classify-file files))))
    (let lp ((rest classified) (heavy []) (normal []))
      (match rest
        ([item . tail]
         (let ((entry (vector (vector-ref item 0) (vector-ref item 1) (vector-ref item 2))))
           (if (vector-ref item 3)
             (lp tail (cons entry heavy) normal)
             (lp tail heavy (cons entry normal)))))
        (else
         (interleave-lists (sort-tier heavy) (sort-tier normal)))))))

(def (u8vector-find-sub (hay : :u8vector) (needle : :u8vector))
  (let ((hlen (u8vector-length hay))
        (nlen (u8vector-length needle)))
    (if (fx> nlen hlen)
      #f
      (let ((limit (fx- hlen nlen)))
        (let outer ((i 0))
          (cond
           ((fx> i limit) #f)
           ((let inner ((j 0))
              (cond
               ((fx= j nlen) #t)
               ((fx= (u8vector-ref hay (fx+ i j)) (u8vector-ref needle j))
                (inner (fx1+ j)))
               (else #f)))
            i)
           (else (outer (fx1+ i)))))))))

(defstruct gxtest-worker (child reader token seq jobs)
  final: #t)

(def (close-gxtest-worker! (w : gxtest-worker) (graceful? : :boolean))
  (using ((child w.child : Process)
          (reader w.reader : BufferedReader))
    (when graceful?
      (with-catch void
        (lambda ()
          (let (in (child.stdin))
            (when in
              (using (writer in : Writer)
                (writer.close))))))
      (with-catch void (lambda () (child.wait))))
    (with-catch void (lambda () (reader.close)))
    (with-catch void (lambda () (child.close)))))

(def +gxtest-cache-version+ "gxtest-cache-v2")
(def +gxtest-digest-db-version+ 'gxtest-digest-db-v1)
(def +gxtest-digest-db-file+ "digest-db.v1")

(def (default-gxtest-cache-dir)
  (path-expand "cache/gxtest" (gerbil-path)))

;; OCaml Dune-style persistent stat-keyed digest, dependency & duration-history DB
;; (+): persists `(size, mtime, inode) -> (sha256 | deps)` and
;; per-test wall durations (ms) in `<cache-dir>/digest-db.v1` via atomic
;; `tmp.<pid>.<seq>` + `rename`. Enforces Dune's mtime race-window guard
;; (`mtime <= now - 1.0`): never trusts OR persists stat entries modified within
;; the current second, guaranteeing zero false hits on rapid same-second overwrites.
(defstruct cache-digest-db (now disk-sha disk-deps new-sha new-deps mx dirty? disk-dur new-dur)
  final: #t)

(def (cache-stat-key (npath : :string))
  (let (fi (file-info npath))
    (vector (file-info-size fi)
            (time->seconds (file-info-last-modification-time fi))
            (file-info-inode fi))))

(def (cache-stat-stable? (st : :vector) now)
  (<= (vector-ref st 1) (- now 1.0)))

(def (cache-stat-match? (st : :vector) (entry : :vector))
  (and (= (vector-ref st 0) (vector-ref entry 0))
       (= (vector-ref st 1) (vector-ref entry 1))
       (= (vector-ref st 2) (vector-ref entry 2))))

(def (load-cache-digest-db (cache-dir :? :string))
  (let ((now (time->seconds (current-time)))
        (disk-sha (make-hash-table))
        (disk-deps (make-hash-table))
        (disk-dur (make-hash-table)))
    (when cache-dir
      (let (db-path (path-expand +gxtest-digest-db-file+ cache-dir))
        (when (file-exists? db-path)
          (let (data (with-catch (lambda (_) #f)
                       (lambda () (call-with-input-file db-path read))))
            (when (and (pair? data)
                       (eq? (car data) +gxtest-digest-db-version+)
                       (pair? (cdr data))
                       (pair? (cddr data)))
              (for-each
                (lambda (rec)
                  (when (and (pair? rec) (string? (car rec)) (vector? (cdr rec))
                             (fx= (vector-length (cdr rec)) 4))
                    (hash-put! disk-sha (car rec) (cdr rec))))
                (cadr data))
              (for-each
                (lambda (rec)
                  (when (and (pair? rec) (string? (car rec)) (vector? (cdr rec))
                             (fx= (vector-length (cdr rec)) 4))
                    (hash-put! disk-deps (car rec) (cdr rec))))
                (caddr data))
              (when (and (pair? (cdddr data)) (list? (cadddr data)))
                (for-each
                  (lambda (rec)
                    (when (and (pair? rec) (string? (car rec))
                               (fixnum? (cdr rec)) (fx> (cdr rec) 0))
                      (hash-put! disk-dur (car rec) (cdr rec))))
                  (cadddr data))))))))
    (make-cache-digest-db now disk-sha disk-deps
                          (make-hash-table) (make-hash-table)
                          (make-mutex 'gxtest-digest-db) #f
                          disk-dur (make-hash-table))))

(def (cache-dur-key (path : :string))
  (if (file-exists? path)
    (with-catch (lambda (_) path) (lambda () (path-normalize path)))
    path))

(def (cache-digest-db-lookup-dur (db :? cache-digest-db) (path : :string))
  (and db
       (let ((key (cache-dur-key path)))
         (or (with-lock (cache-digest-db-mx db)
               (lambda () (hash-get (cache-digest-db-new-dur db) key)))
             (hash-get (cache-digest-db-disk-dur db) key)))))

(def (cache-digest-db-record-dur! (db :? cache-digest-db) (path : :string) (dur-ms : :fixnum))
  (when (and db (fx> dur-ms 0))
    (let ((key (cache-dur-key path)))
      (with-lock (cache-digest-db-mx db)
        (lambda ()
          (hash-put! (cache-digest-db-new-dur db) key dur-ms)
          (set! (cache-digest-db-dirty? db) #t))))))

(def (cache-digest-db-lookup-sha (db :? cache-digest-db) (npath : :string) (st : :vector))
  (and db
       (cache-stat-stable? st (cache-digest-db-now db))
       (let (hit (hash-get (cache-digest-db-disk-sha db) npath))
         (and hit (cache-stat-match? st hit) (vector-ref hit 3)))))

(def (cache-digest-db-record-sha! (db :? cache-digest-db) (npath : :string) (st : :vector) (sha : :string))
  (when (and db (cache-stat-stable? st (cache-digest-db-now db)))
    (let (entry (vector (vector-ref st 0) (vector-ref st 1) (vector-ref st 2) sha))
      (with-lock (cache-digest-db-mx db)
        (lambda ()
          (hash-put! (cache-digest-db-new-sha db) npath entry)
          (set! (cache-digest-db-dirty? db) #t))))))

(def (cache-digest-db-lookup-deps (db :? cache-digest-db) (npath : :string) (st : :vector))
  (and db
       (cache-stat-stable? st (cache-digest-db-now db))
       (let (hit (hash-get (cache-digest-db-disk-deps db) npath))
         (and hit (cache-stat-match? st hit) (cons 'hit (vector-ref hit 3))))))

(def (cache-digest-db-record-deps! (db :? cache-digest-db) (npath : :string) (st : :vector) val)
  (when (and db (cache-stat-stable? st (cache-digest-db-now db)))
    (let (entry (vector (vector-ref st 0) (vector-ref st 1) (vector-ref st 2) val))
      (with-lock (cache-digest-db-mx db)
        (lambda ()
          (hash-put! (cache-digest-db-new-deps db) npath entry)
          (set! (cache-digest-db-dirty? db) #t))))))

(def (save-cache-context-db! (ctx : :vector) (cache-dir :? :string))
  (let (db (vector-ref ctx 12))
    (when (and cache-dir db (cache-digest-db-dirty? db))
      (create-directory* cache-dir)
      (with-lock (cache-digest-db-mx db)
        (lambda ()
          (hash-for-each (lambda (k v) (hash-put! (cache-digest-db-disk-sha db) k v))
                         (cache-digest-db-new-sha db))
          (hash-for-each (lambda (k v) (hash-put! (cache-digest-db-disk-deps db) k v))
                         (cache-digest-db-new-deps db))
          (hash-for-each (lambda (k v) (hash-put! (cache-digest-db-disk-dur db) k v))
                         (cache-digest-db-new-dur db))
          (set! (cache-digest-db-dirty? db) #f)))
      (let* ((seq-box (vector-ref ctx 3))
             (seq (fx1+ (atomic-fxbox-fetch-add! seq-box 1 (memory-order relaxed))))
             (dst (path-expand +gxtest-digest-db-file+ cache-dir))
             (tmp (string-append dst ".tmp." (number->string (getpid)) "." (number->string seq)))
             (moved? #f))
        (unwind-protect
          (begin
            (call-with-output-file tmp
              (lambda (port)
                (write (list +gxtest-digest-db-version+
                             (hash->list (cache-digest-db-disk-sha db))
                             (hash->list (cache-digest-db-disk-deps db))
                             (hash->list (cache-digest-db-disk-dur db)))
                       port)
                (newline port)
                (force-output port)))
            (rename-file tmp dst #t)
            (set! moved? #t))
          (when (and (not moved?) (file-exists? tmp))
            (with-catch void (lambda () (delete-file tmp)))))))))

;; Single-flight Completion-backed memoization cell `(cons mutex hash-table)` for
;; SMP `parallel-map` cache-key evaluation (`inv_SingleFlightAtMostOnce`,
;; `inv_SingleFlightNoDeadlockOnError`): the first VP claims a key by installing a
;; `Completion` and computes unlocked while peer VPs await the same `Completion`,
;; eliminating thundering-herd duplicate SHA-256 / file reads across SMP cores.
(def (make-cache-memo name (eq-key? #f))
  (cons (make-mutex name)
        (if eq-key? (make-hash-table-eq) (make-hash-table))))

(def (cache-memo-ref-or-compute! cell key thunk)
  (let* ((mx (car cell))
         (tbl (cdr cell))
         (entry
          (with-lock mx
            (lambda ()
              (let (hit (hash-ref tbl key #!void))
                (if (not (eq? hit #!void))
                  hit
                  (let (c (make-completion 'gxtest-sf))
                    (hash-put! tbl key c)
                    (cons 'winner c))))))))
    (cond
     ((and (pair? entry) (eq? (car entry) 'winner))
      (let (c (cdr entry))
        (with-catch
         (lambda (e)
           (with-lock mx
             (lambda ()
               (when (eq? (hash-ref tbl key #!void) c)
                 (hash-remove! tbl key))))
           (completion-try-error! c e)
           (raise e))
         (lambda ()
           (let (val (thunk))
             (with-lock mx
               (lambda ()
                 (hash-put! tbl key (cons 'done val))))
             (completion-post! c val)
             val)))))
     ((Completion? entry)
      (completion-wait! entry))
     (else
      (cdr entry)))))

(def (make-cache-context (cache-dir :? :string := #f))
  ;; Memoization tables shared across all test files in one gxtest invocation:
  ;;   0: file-sha256 cache (norm-path -> hex-string)
  ;;   1: dir-pkg cache     (dir -> package-prefix or #f)
  ;;   2: file-deps cache   (norm-path -> (cons imports includes) or #f)
  ;;   3: receipt write seq (box fixnum)
  ;;   4: search-dirs list  (load-path + GERBIL_HOME/lib)
  ;;   5: runtime-digest    (hex string of ~~bin/gerbil + version)
  ;;   6: mod-artifacts     (norm-ssi -> list-of (cons path digest-entry))
  ;;   7: dir-files cache   (dir -> sorted list of directory entries)
  ;;   8: lib-resolve cache (lib-sym -> (cons norm-path norm-dir) or #f)
  ;;   9: norm-path cache   (path -> normalized-path)
  ;;  10: rel-resolve cache ((cons cur-dir rel-str) -> norm-path or #f)
  ;;  11: ssi-merkle cache  (norm-ssi -> Merkle DAG closure hex digest or #f)
  ;;  12: digest-db         (persistent Dune stat-keyed digest & dep DB)
  (let* ((dirs (let* ((lp (load-path))
                      (hlib (path-expand "lib" (gerbil-home)))
                      (all (if (member hlib lp) lp (append lp [hlib]))))
                 (filter (lambda (d) (and (string? d) (file-exists? d))) all)))
         (db (and cache-dir (load-cache-digest-db cache-dir)))
         (file-cache (make-cache-memo 'gxtest-sha256))
         (norm-cache (make-cache-memo 'gxtest-norm))
         (gerbil-bin (path-expand "~~bin/gerbil"))
         (rt-digest
          (let (d (Digest::sha256))
            (digest-update! d (string->utf8 (gerbil-version-string)))
            (digest-update! d #u8(0))
            (when (and (file-exists? gerbil-bin) (eq? (file-type gerbil-bin) 'regular))
              (digest-update! d (string->utf8 (cache-sha256-file file-cache gerbil-bin db norm-cache))))
            (hex-encode (digest-final! d)))))
    (let ((rel-roots (vector (gxtest-ensure-dir-prefix (gerbil-path))
                             (gxtest-ensure-dir-prefix (current-directory))
                             (gxtest-ensure-dir-prefix (gerbil-home)))))
      (vector file-cache
              (make-cache-memo 'gxtest-pkg)
              (make-cache-memo 'gxtest-deps)
              (make-atomic-fxbox 0)
              dirs
              rt-digest
              (make-cache-memo 'gxtest-art)
              (make-cache-memo 'gxtest-dir)
              (make-cache-memo 'gxtest-lib-res #t)
              norm-cache
              (make-cache-memo 'gxtest-rel-res)
              (make-cache-memo 'gxtest-merkle)
              db
              rel-roots))))

(def (cache-normalize-path norm-cell (path : :string))
  (cache-memo-ref-or-compute! norm-cell path
    (lambda () (path-normalize path))))

(def (cache-sha256-file file-cell (path : :string) (db :? cache-digest-db := #f) (norm-cell #f))
  (let (npath (if norm-cell (cache-normalize-path norm-cell path) (path-normalize path)))
    (cache-memo-ref-or-compute! file-cell npath
      (lambda ()
        (if db
          (let (st (cache-stat-key npath))
            (or (cache-digest-db-lookup-sha db npath st)
                (let (sha (using (reader (open-file-reader npath) : Reader)
                            (unwind-protect
                              (hex-encode (digest-from-reader! (Digest::sha256) reader))
                              (reader.close))))
                  (cache-digest-db-record-sha! db npath st sha)
                  sha)))
          (using (reader (open-file-reader npath) : Reader)
            (unwind-protect
              (hex-encode (digest-from-reader! (Digest::sha256) reader))
              (reader.close))))))))

(def (cache-file-stat-sig (path : :string))
  (let (fi (file-info path))
    (string-append (number->string (file-info-size fi)) ":"
                   (number->string (time->seconds (file-info-last-modification-time fi))))))

(def (cache-dir-package pkg-cell (dir : :string))
  (let (ndir (path-normalize dir))
    (cache-memo-ref-or-compute! pkg-cell ndir
      (lambda ()
        (let loop ((cur ndir) (rel []))
          (let (pkg-file (path-expand "gerbil.pkg" cur))
            (if (file-exists? pkg-file)
              (let* ((plist (with-catch (lambda (_) #f)
                              (lambda () (call-with-input-file pkg-file read))))
                     (pkg (and (pair? plist) (pgetq package: plist))))
                (if pkg
                  (let ((base (if (symbol? pkg) (symbol->string pkg) pkg)))
                    (if (null? rel)
                      base
                      (string-append base "/" (string-join rel "/"))))
                  #f))
              (let (parent (path-normalize (path-expand ".." cur)))
                (if (or (string=? parent cur) (string=? cur "/"))
                  #f
                  (let (leaf (path-strip-directory (path-strip-trailing-directory-separator cur)))
                    (loop parent (cons leaf rel))))))))))))

(def (cache-resolve-library (dirs : :list) (lib-sym : :symbol))
  (let* ((s (symbol->string lib-sym))
         (rel (if (and (fx> (string-length s) 0) (eqv? (string-ref s 0) #\:))
                (substring s 1 (string-length s))
                s)))
    (let lp ((rest dirs))
      (match rest
        ([dir . tail]
         (let ((ssi (path-expand (string-append rel ".ssi") dir))
               (ss (path-expand (string-append rel ".ss") dir)))
           (cond
            ((file-exists? ssi) (cons ssi dir))
            ((file-exists? ss) (cons ss dir))
            (else (lp tail)))))
        (else #f)))))

(def (cache-resolve-relative (cur-dir : :string) (rel-str : :string))
  (let ((base (path-expand rel-str cur-dir)))
    (cond
     ((and (file-exists? base) (eq? (file-type base) 'regular)) base)
     ((file-exists? (string-append base ".ss")) (string-append base ".ss"))
     ((file-exists? (string-append base ".ssi")) (string-append base ".ssi"))
     (else #f))))

(def (cache-extract-import-specs spec acc)
  (cond
   ((symbol? spec)
    (let (s (symbol->string spec))
      (if (and (fx> (string-length s) 0)
               (or (eqv? (string-ref s 0) #\:)
                   (eqv? (string-ref s 0) #\.)))
        (cons spec acc)
        acc)))
   ((string? spec)
    (cons spec acc))
   ((pair? spec)
    (case (car spec)
      ((only-in except-in rename-in prefix-in for-syntax for-template)
       (if (pair? (cdr spec))
         (cache-extract-import-specs (cadr spec) acc)
         acc))
      ((phi:)
       (if (and (pair? (cdr spec)) (pair? (cddr spec)))
         (foldl (lambda (s a) (cache-extract-import-specs s a)) acc (cddr spec))
         acc))
      ((spec:)
       (if (and (pair? (cdr spec)) (pair? (cadr spec)))
         (cache-extract-import-specs (caadr spec) acc)
         acc))
      ((in: runtime:)
       (if (pair? (cdr spec))
         (cache-extract-import-specs (cadr spec) acc)
         acc))
      ((group-in)
       (if (and (pair? (cdr spec)) (symbol? (cadr spec)))
         (let ((pfx (symbol->string (cadr spec))))
           (foldl
            (lambda (sub a)
              (if (symbol? sub)
                (cons (string->symbol (string-append pfx "/" (symbol->string sub))) a)
                a))
            acc (cddr spec)))
         acc))
      (else acc)))
   (else acc)))

;; Parse header prelude:, (import ...), (%#import ...), and (include ...) from a
;; Scheme source or compiled .ssi file without evaluating user code.
;; Returns (values imports includes) or (values #f #f) if syntax is non-standard.
(def (cache-read-file-deps (path : :string))
  (with-catch
   (lambda (_) (values #f #f))
   (lambda ()
     (call-with-input-file path
       (lambda (port)
         (let ((imports [])
               (includes []))
           (def (walk form)
             (when (pair? form)
               (case (car form)
                 ((import %#import)
                  (for-each
                    (lambda (sp)
                      (set! imports (cache-extract-import-specs sp imports)))
                    (cdr form)))
                 ((include %#include)
                  (when (and (pair? (cdr form)) (string? (cadr form)))
                    (set! includes (cons (cadr form) includes))))
                 ((begin %#begin begin-syntax %#begin-syntax)
                  (for-each walk (cdr form)))
                 ((module %#module)
                  (when (pair? (cdr form))
                    (for-each walk (cddr form))))
                 ((cond-expand %#cond-expand)
                  (for-each
                    (lambda (clause)
                      (when (pair? clause)
                        (for-each walk (cdr clause))))
                    (cdr form))))))
           (let loop ()
             (let (form (read port))
               (cond
                ((eof-object? form)
                 (values (reverse imports) (reverse includes)))
                ((eq? form prelude:)
                 (let (pre (read port))
                   (unless (eof-object? pre)
                     (set! imports (cache-extract-import-specs pre imports)))
                   (loop)))
                ((or (eq? form package:) (eq? form namespace:))
                 (read port)
                 (loop))
                (else
                 (walk form)
                 (loop)))))))))))

(def (cache-collect-regular-files (root : :string) acc)
  (cond
   ((not (file-exists? root)) acc)
   ((eq? (file-type root) 'regular) (cons (path-normalize root) acc))
   ((eq? (file-type root) 'directory)
    (foldl
     (lambda (name a)
       (if (member name '("." ".."))
         a
         (cache-collect-regular-files (path-expand name root) a)))
     acc
     (get-directory-files root)))
   (else acc)))

;; Collect sibling test support fixtures (e.g. <stem>-test/, <stem>-test-support*,
;; <stem>-support*, test-data/, testdata/, fixtures/) so fixture edits invalidate cache.
(def (cache-collect-support-fixtures (test-file : :string))
  (let* ((ntest (path-normalize test-file))
         (dir (path-directory ntest))
         (fname (path-strip-directory ntest))
         (base (path-strip-extension fname))
         (stem (if (string-suffix? "-test" base)
                 (substring base 0 (fx- (string-length base) 5))
                 base))
         (support-pfx1 (string-append base "-support"))
         (support-pfx2 (string-append stem "-support")))
    (let (files
          (foldl
           (lambda (entry acc)
             (if (or (member entry '("." ".."))
                     (string=? entry fname))
               acc
               (let (full (path-expand entry dir))
                 (cond
                  ((and (string=? entry base) (eq? (file-type full) 'directory))
                   (cache-collect-regular-files full acc))
                  ((or (string-prefix? support-pfx1 entry)
                       (string-prefix? support-pfx2 entry)
                       (member entry '("test-data" "testdata" "fixtures")))
                   (cache-collect-regular-files full acc))
                  (else acc)))))
           []
           (get-directory-files dir)))
      (list-sort string<? files))))

(def (cache-get-directory-files dir-cell (dir : :string))
  (cache-memo-ref-or-compute! dir-cell dir
    (lambda () (get-directory-files dir))))

;; Collect implementation artifacts for a compiled library module (.ssi, .ssxi.ss,
;; .scm, ~0.scm, ~1.scm..., static/<mangled>.scm, and compiled object stat sigs)
;; so body-only Early Cutoff edits ALWAYS invalidate affected tests.
(def (cache-module-artifacts file-cache art-cell dir-cell (ssi-path : :string) (root-dir : :string)
                             (db :? cache-digest-db := #f) (norm-cell #f) (rel-roots #f))
  (let ((nssi (if norm-cell (cache-normalize-path norm-cell ssi-path) (path-normalize ssi-path)))
        (rtag (lambda (p) (if rel-roots (gxtest-relocatable-path p rel-roots) p))))
    (cache-memo-ref-or-compute! art-cell nssi
      (lambda ()
        (let* ((nroot (path-expand "" (if norm-cell (cache-normalize-path norm-cell root-dir) (path-normalize root-dir))))
               (base (path-strip-extension nssi))
               (dir (path-directory nssi))
               (stem (path-strip-directory base))
               (phase-pfx (string-append stem "~"))
               (entries (list (cons (rtag nssi) (cache-sha256-file file-cache nssi db norm-cell)))))
          (let (ssxi (string-append base ".ssxi.ss"))
            (when (file-exists? ssxi)
              (set! entries (cons (cons (rtag ssxi) (cache-sha256-file file-cache ssxi db norm-cell)) entries))))
          (when (file-exists? dir)
            (for-each
              (lambda (name)
                (cond
                 ((or (string=? name (string-append stem ".scm"))
                      (and (string-prefix? phase-pfx name) (string-suffix? ".scm" name)))
                  (let (full (path-expand name dir))
                    (set! entries (cons (cons (rtag full) (cache-sha256-file file-cache full db norm-cell)) entries))))
                 ((or (string-prefix? (string-append stem ".o") name)
                      (and (string-prefix? phase-pfx name)
                           (let (ix (string-index name #\.))
                             (and ix (string-prefix? ".o" (substring name ix (string-length name)))))))
                  (let (full (path-expand name dir))
                    (when (and (not (string-suffix? ".dSYM" full))
                               (eq? (file-type full) 'regular))
                      (set! entries (cons (cons (rtag full) (cache-sha256-file file-cache full db norm-cell)) entries)))))))
              (cache-get-directory-files dir-cell dir)))
          (when (string-prefix? nroot base)
            (let* ((rel (substring base (string-length nroot) (string-length base)))
                   (mangled (string-join (string-split rel #\/) "__"))
                   (static-dir (path-expand "static" nroot))
                   (static-scm (path-expand (string-append mangled ".scm") static-dir))
                   (static-o (path-expand (string-append mangled ".o") static-dir)))
              (when (file-exists? static-scm)
                (set! entries (cons (cons (rtag static-scm) (cache-sha256-file file-cache static-scm db norm-cell)) entries)))
              (when (file-exists? static-o)
                (set! entries (cons (cons (rtag static-o) (cache-sha256-file file-cache static-o db norm-cell)) entries)))))
          entries)))))

(def (cache-read-file-deps/memo deps-cell (nf : :string) (db :? cache-digest-db := #f))
  (let (hit (cache-memo-ref-or-compute! deps-cell nf
              (lambda ()
                (if db
                  (let* ((st (cache-stat-key nf))
                         (db-hit (cache-digest-db-lookup-deps db nf st)))
                    (if db-hit
                      (cdr db-hit)
                      (let-values (((imports includes) (cache-read-file-deps nf)))
                        (let (val (and imports (cons imports includes)))
                          (cache-digest-db-record-deps! db nf st val)
                          val))))
                  (let-values (((imports includes) (cache-read-file-deps nf)))
                    (and imports (cons imports includes)))))))
    (if hit (values (car hit) (cdr hit)) (values #f #f))))

(def (cache-resolve-library/memo res-cell norm-cell (dirs : :list) (lib-sym : :symbol))
  (cache-memo-ref-or-compute! res-cell lib-sym
    (lambda ()
      (let (raw (cache-resolve-library dirs lib-sym))
        (and raw (cons (cache-normalize-path norm-cell (car raw))
                       (cache-normalize-path norm-cell (cdr raw))))))))

(def (cache-resolve-relative/memo rel-cell norm-cell (cur-dir : :string) (rel-str : :string))
  (let (key (string-append cur-dir "\x0;" rel-str))
    (cache-memo-ref-or-compute! rel-cell key
      (lambda ()
        (let (raw (cache-resolve-relative cur-dir rel-str))
          (and raw (cache-normalize-path norm-cell raw)))))))

;; Compute deterministic SHA-256 over sorted, deduplicated `(tag . val)` records.
(def (cache-hash-records (records : :list) (header : :list := []))
  (let* ((d (Digest::sha256))
         (sorted (list-sort (lambda (a b) (string<? (car a) (car b))) records))
         (feed! (lambda (s)
                  (digest-update! d (string->utf8 s))
                  (digest-update! d #u8(0)))))
    (for-each feed! header)
    (let lp ((rest sorted) (prev-k #f))
      (match rest
        ([kv . tail]
         (let ((k (car kv)))
           (unless (and prev-k (string=? prev-k k))
             (feed! k)
             (feed! (cdr kv)))
           (lp tail k)))
        (else (hex-encode (digest-final! d)))))))

;; Single-flight Merkle DAG transitive closure digest for compiled `.ssi` library
;; modules: each compiled module's transitive closure (own `.ssi`,
;; `.ssxi.ss`, `.scm`, `~N.scm`, `static/<mod>.scm`, `.o` stat sigs, includes,
;; and recursive import Merkle digests) is computed ONCE across all SMP VPs,
;; reducing multi-test hashing complexity from O(T * M log M) to O(T + M).
(def (cache-ssi-merkle-digest (ctx : :vector) (nssi : :string) (root-dir : :string) (active-stack : :list))
  (if (member nssi active-stack)
    "cycle"
    (let* ((file-cache (vector-ref ctx 0))
           (pkg-tbl (vector-ref ctx 1))
           (deps-tbl (vector-ref ctx 2))
           (dirs (vector-ref ctx 4))
           (art-tbl (vector-ref ctx 6))
           (dir-tbl (vector-ref ctx 7))
           (res-tbl (vector-ref ctx 8))
           (norm-tbl (vector-ref ctx 9))
           (rel-tbl (vector-ref ctx 10))
           (merkle-tbl (vector-ref ctx 11))
           (db (vector-ref ctx 12))
           (rel-roots (vector-ref ctx 13))
           (rtag (lambda (p) (gxtest-relocatable-path p rel-roots)))
           (next-stack (cons nssi active-stack)))
      (cache-memo-ref-or-compute! merkle-tbl nssi
        (lambda ()
          (let-values (((imports includes) (cache-read-file-deps/memo deps-tbl nssi db)))
            (if (not imports)
              #f
              (let ((records (cache-module-artifacts file-cache art-tbl dir-tbl nssi root-dir db norm-tbl rel-roots))
                    (invalid? #f)
                    (cur-dir (path-directory nssi)))
                (def (add-rec! tag val)
                  (set! records (cons (cons tag val) records)))
                (for-each
                  (lambda (inc)
                    (unless invalid?
                      (let (inc-path (path-expand inc cur-dir))
                        (if (and (file-exists? inc-path) (eq? (file-type inc-path) 'regular))
                          (let (ninc (cache-normalize-path norm-tbl inc-path))
                            (add-rec! (string-append "inc:" (rtag ninc)) (cache-sha256-file file-cache ninc db norm-tbl)))
                          (set! invalid? #t)))))
                  includes)
                (for-each
                  (lambda (sp)
                    (unless invalid?
                      (cond
                       ((and (symbol? sp)
                             (fx> (string-length (symbol->string sp)) 0)
                             (eqv? (string-ref (symbol->string sp) 0) #\:))
                        (let (hit (cache-resolve-library/memo res-tbl norm-tbl dirs sp))
                          (if hit
                            (let ((dep-path (car hit)) (dep-root (cdr hit)))
                              (if (string-suffix? ".ssi" dep-path)
                                (let (md (cache-ssi-merkle-digest ctx dep-path dep-root next-stack))
                                  (if md
                                    (add-rec! (string-append "merkle:" (rtag dep-path)) md)
                                    (set! invalid? #t)))
                                (add-rec! (string-append "src:" (rtag dep-path))
                                          (cache-sha256-file file-cache dep-path db norm-tbl))))
                            (add-rec! (string-append "unresolved:" (symbol->string sp)) "missing"))))
                       (else
                        (let* ((rstr (if (symbol? sp) (symbol->string sp) sp))
                               (src (cache-resolve-relative/memo rel-tbl norm-tbl cur-dir rstr)))
                          (if src
                            (begin
                              (add-rec! (string-append "rel:" (rtag src)) (cache-sha256-file file-cache src db norm-tbl))
                              (alet (pkg (cache-dir-package pkg-tbl (path-directory src)))
                                (let* ((stem (path-strip-extension (path-strip-directory src)))
                                       (lib-sym (string->symbol (string-append ":" pkg "/" stem)))
                                       (hit (cache-resolve-library/memo res-tbl norm-tbl dirs lib-sym)))
                                  (when (and hit (string-suffix? ".ssi" (car hit)))
                                    (let (md (cache-ssi-merkle-digest ctx (car hit) (cdr hit) next-stack))
                                      (if md
                                        (add-rec! (string-append "merkle:" (rtag (car hit))) md)
                                        (set! invalid? #t)))))))
                            (add-rec! (string-append "unresolved-rel:" rstr) "missing")))))))
                  imports)
                (if invalid?
                  #f
                  (cache-hash-records records [(rtag nssi)]))))))))))

(def (gxtest-relocatable-loadpath (lp :? :string) (rel-roots : :vector))
  (if (or (not lp) (fxzero? (string-length lp)))
    ""
    (string-join
     (map (lambda (entry)
            (if (and (fx> (string-length entry) 0) (file-exists? entry))
              (gxtest-relocatable-path (path-normalize entry) rel-roots)
              entry))
          (string-split lp #\:))
     ":")))

(def (compute-test-cache-key (file : :string) (filter :? :string)
                             (features : :list) (global? : :boolean)
                             (isolate? : :boolean) (ctx :? :vector := #f))
  (let* ((ctx (or ctx (make-cache-context)))
         (file-cache (vector-ref ctx 0))
         (pkg-tbl (vector-ref ctx 1))
         (deps-tbl (vector-ref ctx 2))
         (dirs (vector-ref ctx 4))
         (rt-digest (vector-ref ctx 5))
         (res-tbl (vector-ref ctx 8))
         (norm-tbl (vector-ref ctx 9))
         (rel-tbl (vector-ref ctx 10))
         (db (vector-ref ctx 12))
         (rel-roots (vector-ref ctx 13))
         (rtag (lambda (p) (gxtest-relocatable-path p rel-roots)))
         (nfile (and (file-exists? file) (cache-normalize-path norm-tbl file))))
    (if (not nfile)
      #f
      (let ((visited (make-hash-table))
            (records [])
            (invalid? #f))
        (def (add-record! tag val)
          (set! records (cons (cons tag val) records)))
        (def (walk-file! fpath root-dir)
          (unless invalid?
            (unless (hash-get visited fpath)
              (let (nf (cache-normalize-path norm-tbl fpath))
                (unless (hash-get visited nf)
                  (hash-put! visited fpath #t)
                  (hash-put! visited nf #t)
                  (if (and root-dir (string-suffix? ".ssi" nf))
                    ;; O(1) Merkle DAG closure lookup (single-flight computed once across all VPs)
                    (let (md (cache-ssi-merkle-digest ctx nf root-dir []))
                      (if md
                        (add-record! (string-append "merkle:" (rtag nf)) md)
                        (set! invalid? #t)))
                    (begin
                      (add-record! (rtag nf) (cache-sha256-file file-cache nf db norm-tbl))
                      (let-values (((imports includes) (cache-read-file-deps/memo deps-tbl nf db)))
                        (if (not imports)
                          (set! invalid? #t)
                          (let (cur-dir (path-directory nf))
                            (for-each
                              (lambda (inc)
                                (let (inc-path (path-expand inc cur-dir))
                                  (if (and (file-exists? inc-path) (eq? (file-type inc-path) 'regular))
                                    (walk-file! inc-path #f)
                                    (set! invalid? #t))))
                              includes)
                            (for-each
                              (lambda (sp)
                                (cond
                                 ((and (symbol? sp)
                                       (fx> (string-length (symbol->string sp)) 0)
                                       (eqv? (string-ref (symbol->string sp) 0) #\:))
                                  (let (hit (cache-resolve-library/memo res-tbl norm-tbl dirs sp))
                                    (if hit
                                      (walk-file! (car hit) (cdr hit))
                                      (add-record! (string-append "unresolved:" (symbol->string sp)) "missing"))))
                                 (else
                                  (let* ((rstr (if (symbol? sp) (symbol->string sp) sp))
                                         (src (cache-resolve-relative/memo rel-tbl norm-tbl cur-dir rstr)))
                                    (when src
                                      (walk-file! src #f)
                                      ;; Also link compiled library artifacts if this relative
                                      ;; source belongs to a gerbil.pkg package (e.g. ./make -> :std/make).
                                      (alet (pkg (cache-dir-package pkg-tbl (path-directory src)))
                                        (let* ((stem (path-strip-extension (path-strip-directory src)))
                                               (lib-sym (string->symbol (string-append ":" pkg "/" stem)))
                                               (hit (cache-resolve-library/memo res-tbl norm-tbl dirs lib-sym)))
                                          (when hit
                                            (walk-file! (car hit) (cdr hit))))))
                                    (unless src
                                      (add-record! (string-append "unresolved-rel:" rstr) "missing"))))))
                              imports)))))))))))
        (walk-file! nfile #f)
        (if invalid?
          #f
          (begin
            (for-each
              (lambda (fix)
                (add-record! (string-append "fixture:" (rtag fix))
                             (cache-sha256-file file-cache fix db norm-tbl)))
              (cache-collect-support-fixtures nfile))
            (let ((sorted-feats (list-sort string<? (map symbol->string features))))
              (cache-hash-records
               records
               [+gxtest-cache-version+
                (rtag nfile)
                rt-digest
                (or filter "")
                (string-join sorted-feats ",")
                (if global? "g1" "g0")
                (if isolate? "i1" "i0")
                (or (getenv "GAMBOPT" #f) "")
                (gxtest-relocatable-loadpath (getenv "GERBIL_LOADPATH" #f) rel-roots)]))))))))

(def (cache-receipt-path (cache-dir : :string) (key : :string))
  (path-expand (string-append key ".pass") cache-dir))

(def (cache-receipt-hit? (cache-dir : :string) (key :? :string))
  (and key (file-exists? (cache-receipt-path cache-dir key))))

(def (cache-receipt-write! (cache-dir : :string) (key :? :string) (file : :string) (ctx : :vector))
  (when key
    (create-directory* cache-dir)
    (let* ((seq-box (vector-ref ctx 3))
           (seq (fx1+ (atomic-fxbox-fetch-add! seq-box 1 (memory-order relaxed))))
           (dst (cache-receipt-path cache-dir key))
           (tmp (string-append dst ".tmp." (number->string (getpid)) "." (number->string seq)))
           (moved? #f))
      (unwind-protect
        (begin
          (call-with-output-file tmp
            (lambda (port)
              (display "ok " port)
              (display file port)
              (newline port)
              (force-output port)))
          (rename-file tmp dst #t)
          (set! moved? #t))
        (when (and (not moved?) (file-exists? tmp))
          (with-catch void (lambda () (delete-file tmp))))))))

;; (`inv_GxtestWorkerGamboptAndVpBudget`, `inv_WorkerHeapCapBoundedAndPreservesUserConfig`):
;; Delegate to canonical `broker-worker-gambopt` in `:std/make/broker`, clamping
;; parallel worker subprocesses to `p1`, tighter `l60`, and native `h<cap-KB>` hard
;; heap ceiling while preserving paths and explicit user overrides.
(def (gxtest-worker-gambopt (existing :? :string)
                            (live-ratio :? :fixnum := #f)
                            (max-heap-kb :? :fixnum := #f))
  => :string
  (broker-worker-gambopt existing live-ratio max-heap-kb))

;; (`inv_HybridCoreBudgetAndPCoreCap`):
;; Derive OS-subprocess concurrency ceiling natively from host RAM (~1 GB per
;; concurrent gxtest worker VM budget) to prevent swap thrashing on smaller hosts.
(def (gxtest-mem-proc-cap)
  => :fixnum
  (let* ((mem (broker-host-total-mem-mb))
         (mb (if (and (fixnum? mem) (fx> mem 1024)) mem 1024)))
    (fxmax 1 (fxquotient mb 1024))))

;; (`inv_HybridCoreBudgetAndPCoreCap`, `inv_HybridPcoreTotalVmBudgetAndLpt`):
;; Partition total P-core-bounded Gambit VM budget cleanly between in-process pure tests
;; and out-of-process global-cap tests (`eff-c = min(cores, pcores)`, `pure-w <= pcores`,
;; `proc-w <= mem-cap`, `pure-w + proc-w <= min(cores, pcores)` for `cores >= 2`,
;; eliminating E-core spills on heterogeneous P+E Apple Silicon, strict non-overlap at 1c).
(def (gxtest-hybrid-budget (cores : :fixnum) (pcores : :fixnum) (mem-cap : :fixnum)
                           (n-pure : :fixnum) (n-proc : :fixnum))
  (let* ((c (max 1 cores))
         (pc (max 1 pcores))
         (mc (max 1 mem-cap))
         (eff-c (max 1 (min c pc)))
         (pure-w
          (cond
           ((fx<= n-pure 0) 0)
           ((fx<= n-proc 0) (max 1 (min eff-c n-pure)))
           ((fx<= eff-c 1) 1)
           (else
            (let ((min-proc (min n-proc mc (max 1 (fxquotient eff-c 2)))))
              (max 1 (min pc n-pure (fx- eff-c min-proc)))))))
         (proc-w
          (cond
           ((fx<= n-proc 0) 0)
           ((fx<= n-pure 0) (max 1 (min eff-c mc n-proc)))
           ((fx<= eff-c 1) 1)
           (else
            (max 1 (min mc n-proc (max 1 (fx- eff-c pure-w)))))))
         (overlap? (and (fx>= eff-c 2) (fx> n-pure 0) (fx> n-proc 0))))
    (values pure-w proc-w overlap?)))

(def (elapsed-ms-since (t0 : :flonum))
  => :fixnum
  (fxmax 1 (##flonum->exact-int (fl* (fl- (time->seconds (current-time)) t0) 1000.0))))

(def (run-isolated-tests (args : :list) (filter :? :string)
                        (features : :list) (verbosity : :fixnum)
                        (global? : :boolean) (cores : :fixnum) (cgroup :? :string)
                        (isolate? : :boolean := #t)
                        (incremental? : :boolean := #f)
                        (cache-dir : :string := (default-gxtest-cache-dir))
                        (cas #f)
                        (suppress-cache-summary? #f)
                        (precomputed-ctx #f)
                        (precomputed-keys #f)
                        (clamp-child-cores? #f)
                        (precomputed-dur-db #f)
                        (explicit-parallel? #f))
  => :fixnum
  (def all-files (collect-files args))
  (def cache-ctx (or precomputed-ctx (and incremental? (make-cache-context cache-dir))))
  (def dur-db (or precomputed-dur-db
                  (and cache-ctx (vector-ref cache-ctx 12))
                  (and cache-dir (load-cache-digest-db cache-dir))))
  (def file-keys (or precomputed-keys (make-hash-table)))
  (def cached-count 0)
  (def ran-count 0)
;; Phase 1 (+ +): evaluate content-addressed relocatable
  ;; test cache keys in parallel, or reuse `precomputed-ctx`/`precomputed-keys` directly
  ;; when called from `run-hybrid-tests` (avoiding duplicate SHA-256 walks & VP bloat).
  (def files
    (let (uncached
          (if (or (not incremental?) precomputed-keys)
            all-files
            (let ((evaluated
                   (let ((eval-one
                          (lambda (file)
                            (let* ((key (compute-test-cache-key file filter features global? isolate? cache-ctx))
                                   (local-hit? (cache-receipt-hit? cache-dir key))
                                   (remote-hit? (and (not local-hit?) (gxtest-cas-hit? cas key))))
                              (vector file key local-hit? remote-hit?)))))
                     (if (and (fx> cores 1) (pair? all-files) (pair? (cdr all-files)))
                       (begin
                         (ensure-smp-test-runtime! cores)
                         (parallel-map eval-one all-files workers: (min cores (broker-host-perf-cores) (length all-files))))
                       (map eval-one all-files)))))
              (save-cache-context-db! cache-ctx cache-dir)
              (let lp ((rest evaluated) (run []))
                (match rest
                  ([entry . tail]
                   (let ((file (vector-ref entry 0))
                         (key (vector-ref entry 1))
                         (local-hit? (vector-ref entry 2))
                         (remote-hit? (vector-ref entry 3)))
                     (when key
                       (hash-put! file-keys file key))
                     (if (or local-hit? remote-hit?)
                       (begin
                         (when remote-hit?
                           (cache-receipt-write! cache-dir key file cache-ctx))
                         (set! cached-count (fx1+ cached-count))
                         (when (fx> verbosity VERBOSITY-QUIET)
                           (displayln "[" file "] " (if remote-hit? "[cas-cached]" "[cached]") " OK")
                           (force-output))
                         (lp tail run))
                       (lp tail (cons file run)))))
                  (else (reverse run)))))))
      (if (fx> cores 1) (order-parallel-files uncached dur-db) uncached)))
  (def program (path-expand "~~bin/gxtest"))
  (def options
    [program "--no-cache" "-v" (number->string verbosity)
     (if global? ["-g"] []) ...
     (if filter ["-r" filter] []) ...
     (if (pair? features)
       ["-D" (string-join (map symbol->string features) ",")]
       [])
     ...])
  (def failures [])
  ;; Prevent N x N CPU, VP, & peak-heap oversubscription across parallel worker subprocesses
;; (`GAMBOPT=p1,l60,h<cap>` + cross-process POSIX FIFO token-bucket jobserver).
  (def clamp-env? (or (fx> cores 1) clamp-child-cores?))
  (def worker-heap-cap-kb
    (broker-worker-heap-cap-kb
     (max 1 (min (max 1 cores) (gxtest-mem-proc-cap) (max 1 (length files))))))
  (def (build-worker-env)
    (let* ((js-on? (jobserver-active?))
           (env (for/fold (acc []) (entry (get-environment-variables))
                  (if (and clamp-env?
                           (or (string=? (car entry) "GERBIL_BUILD_CORES")
                               (string=? (car entry) "GAMBOPT")))
                    acc
                    (cons (string-append (car entry) "=" (cdr entry)) acc)))))
      (if clamp-env?
;; When the POSIX FIFO jobserver is active, pass `GERBIL_BUILD_CORES=<cores>`
        ;; (instead of statically crippling children to `1`) so children stay at 1 self-token while
        ;; sibling slots are busy, and dynamically reclaim freed tokens to parallelize critical-path tails!
        (cons* (string-append "GERBIL_BUILD_CORES="
                              (number->string (if js-on? (max 1 cores) 1)))
               (string-append "GAMBOPT=" (gxtest-worker-gambopt (getenv "GAMBOPT" #f) 60 worker-heap-cap-kb))
               env)
        env)))
  (def use-pool? (and (fx> cores 1) (not isolate?) (not cgroup) (pair? files)))
;; Phase 2 (+): nested `:std/actor/nursery` structured supervision
  ;; governed by a root POSIX FIFO token-bucket jobserver (`jobserver-with-root`).
  (when (pair? files)
    (let ((slot-count (min (max 1 cores) (gxtest-mem-proc-cap) (length files))))
      (jobserver-with-root slot-count
        (lambda ()
          (let ((worker-env (build-worker-env)))
            (def (call-dispatcher dispatcher msg)
              (actor-call dispatcher msg +gxtest-dispatcher-proto+ timeout: 300))
            (def (relay-output dispatcher (child : Process) (file : :string))
              (with-buffered-reader (reader (child.stdout))
                (let (line (open-output-u8vector))
                  (let loop ()
                    (let (byte (reader.read-u8))
                      (cond
                       ((eof-object? byte)
                        (let (tail (get-output-u8vector line))
                          (unless (fxzero? (u8vector-length tail))
                            (call-dispatcher dispatcher ['emit-line file tail]))))
                       ((eqv? byte 10)
                        (call-dispatcher dispatcher ['emit-line file (get-output-u8vector line)])
                        (loop))
                       (else
                        (write-u8 byte line)
                        (loop))))))))
            (def (run-single-isolated! dispatcher (file : :string))
              (let ((t0 (time->seconds (current-time))))
                (try
                 (using (child (start-process! program [options ... "--" file]
                                 environment: worker-env
                                 gxexec: #t cgroup: cgroup
                                 stdin-redirection: #f stderr-to-stdout: #t) : Process)
                   (unwind-protect!
                     (begin
                       (relay-output dispatcher child file)
                       (using (result (child.wait) : ProcessExit)
                         (when (and incremental? cache-ctx)
                           (cache-digest-db-record-dur! (vector-ref cache-ctx 12) file (elapsed-ms-since t0)))
                         (cond
                          (result.signal
                           (call-dispatcher dispatcher ['failed file (string-append "signal " (number->string result.signal))]))
                          ((not (eqv? result.code 0))
                           (call-dispatcher dispatcher ['failed file (string-append "exit status " (number->string result.code))]))
                          (else
                           (call-dispatcher dispatcher ['passed file])))))
                     (child.close)))
                 (catch (e)
                   (call-dispatcher dispatcher ['failed file (exception->string e)])))))
            (def (spawn-worker dispatcher (slot-id : :fixnum))
              (let* ((tok (call-dispatcher dispatcher ['next-token slot-id]))
                     (child (: (start-process! program [options ... "--worker-token" tok]
                                 environment: worker-env
                                 gxexec: #t cgroup: #f
                                 stdin-redirection: #t stderr-to-stdout: #t)
                               Process)))
                (with-catch
                  (lambda (e)
                    (with-catch void (lambda () (using (c child : Process) (c.close))))
                    (raise e))
                  (lambda ()
                    (let (reader (open-buffered-reader (using (c child : Process) (c.stdout))))
                      (make-gxtest-worker child reader tok 0 0))))))
            (def (run-on-worker! dispatcher (w : gxtest-worker) (file : :string) (buffer? : :boolean))
              (let* ((seq (fx1+ w.seq))
                     (marker-prefix (u8vector-append #u8(0)
                                      (string->utf8
                                       (string-append "GXTEST-DONE:" w.token ":" (number->string seq) ":"))))
                     (req (string->utf8 (string-append (object->string (list seq file)) "\n")))
                     (buffered []))
                (set! w.seq seq)
                (set! w.jobs (fx1+ w.jobs))
                (def (record! (bytes : :u8vector))
                  (if buffer?
                    (set! buffered (cons bytes buffered))
                    (call-dispatcher dispatcher ['emit-line file bytes])))
                (using ((child w.child : Process)
                        (reader w.reader : BufferedReader))
                  (using (in (child.stdin) : Writer)
                    (in.write req))
                  (let (line (open-output-u8vector))
                    (let loop ()
                      (let (byte (reader.read-u8))
                        (cond
                         ((eof-object? byte)
                          (let (tail (get-output-u8vector line))
                            (unless (fxzero? (u8vector-length tail)) (record! tail)))
                          (using (result (child.wait) : ProcessExit)
                            (cond
                             (result.signal
                              (values 'eof-signal result.signal (reverse! buffered)))
                             ((eqv? result.code 0)
                              (values 'eof-ok 0 (reverse! buffered)))
                             (else
                              (values 'eof-exit result.code (reverse! buffered))))))
                         ((eqv? byte 10)
                          (let* ((raw (get-output-u8vector line))
                                 (pos (u8vector-find-sub raw marker-prefix)))
                            (if pos
                              (begin
                                (when (fx> pos 0)
                                  (record! (subu8vector raw 0 pos)))
                                (let* ((code-start (fx+ pos (u8vector-length marker-prefix)))
                                       (code-str (utf8->string (subu8vector raw code-start (u8vector-length raw))))
                                       (recycle? (string-suffix? ":recycle" code-str))
                                       (num-str (if recycle?
                                                  (substring code-str 0 (fx- (string-length code-str) 8))
                                                  code-str))
                                       (code (or (string->number num-str) 42)))
                                  (values (if recycle? 'done-recycle 'done) code (reverse! buffered))))
                              (begin
                                (record! raw)
                                (loop)))))
                         (else
                          (write-u8 byte line)
                          (loop)))))))))
            (def pool-search-dirs (if cache-ctx (vector-ref cache-ctx 4) (gxtest-default-search-dirs)))
            (def (run-pool-worker-actor! dispatcher (slot-id : :fixnum))
              (let (w #f)
                (unwind-protect
                  (let loop ()
                    (let (file (call-dispatcher dispatcher 'next-job))
                      (when file
;; Slot 0 uses implicit self-token; slots >= 1 acquire 1 FIFO
                        ;; token per test and release immediately on exit so critical-path tails burst!
                        (jobserver-with-token slot-id
                          (lambda ()
;; (`inv_GlobalCapAndFfiNeverSharePersistentWorker`):
                            ;; Process-irreversible C-FFI, global teardown, signal, actor & server
                            ;; tests ALWAYS run in a fresh isolated OS subprocess, never sharing a
                            ;; reused persistent `--worker-token` process.
                            (if (test-file-requires-fresh-process? file pool-search-dirs)
                              (run-single-isolated! dispatcher file)
                              (begin
                                (when (and w (fx>= (gxtest-worker-jobs w) +gxtest-worker-max-jobs+))
                                  (close-gxtest-worker! w #t)
                                  (set! w #f))
                                (unless w
                                  (set! w (with-catch (lambda (_) #f)
                                            (lambda () (spawn-worker dispatcher slot-id)))))
                                (if (not w)
                                  (run-single-isolated! dispatcher file)
                                  (let ((reused? (fx> (gxtest-worker-jobs w) 0))
                                        (t0 (time->seconds (current-time))))
                                    (try
                                     (let-values (((kind val lines) (run-on-worker! dispatcher w file reused?)))
                                       (case kind
                                         ((done done-recycle)
                                          (when (and incremental? cache-ctx)
                                            (cache-digest-db-record-dur! (vector-ref cache-ctx 12) file (elapsed-ms-since t0)))
                                          (when (eq? kind 'done-recycle)
                                            (close-gxtest-worker! w #f)
                                            (set! w #f))
                                          (if (eqv? val 0)
                                            (begin
                                              (when reused? (call-dispatcher dispatcher ['emit-lines file lines]))
                                              (call-dispatcher dispatcher ['passed file]))
                                            (begin
                                              (when w
                                                (close-gxtest-worker! w #t)
                                                (set! w #f))
                                              (if reused?
                                                (run-single-isolated! dispatcher file)
                                                (call-dispatcher dispatcher ['failed file (string-append "exit status " (number->string val))])))))
                                         ((eof-ok)
                                          (close-gxtest-worker! w #f)
                                          (set! w #f)
                                          (if reused?
                                            (run-single-isolated! dispatcher file)
                                            (begin
                                              (when (and incremental? cache-ctx)
                                                (cache-digest-db-record-dur! (vector-ref cache-ctx 12) file (elapsed-ms-since t0)))
                                              (call-dispatcher dispatcher ['passed file]))))
                                         ((eof-signal)
                                          (close-gxtest-worker! w #f)
                                          (set! w #f)
                                          (if reused?
                                            (run-single-isolated! dispatcher file)
                                            (call-dispatcher dispatcher ['failed file (string-append "signal " (number->string val))])))
                                         (else
                                          (close-gxtest-worker! w #f)
                                          (set! w #f)
                                          (if reused?
                                            (run-single-isolated! dispatcher file)
                                            (call-dispatcher dispatcher ['failed file (string-append "exit status " (number->string val))])))))
                                     (catch (e)
                                       (close-gxtest-worker! w #f)
                                       (set! w #f)
                                       (if reused?
                                         (run-single-isolated! dispatcher file)
                                         (call-dispatcher dispatcher ['failed file (exception->string e)]))))))))))
                        (loop))))
                  (when w
                    (close-gxtest-worker! w #t)
                    (set! w #f)))))
            (def (run-isolated-worker-actor! dispatcher (slot-id : :fixnum))
              (let loop ()
                (let (file (call-dispatcher dispatcher 'next-job))
                  (when file
                    (jobserver-with-token slot-id
                      (lambda ()
                        (run-single-isolated! dispatcher file)))
                    (loop)))))
            (def (dispatcher-loop)
              (let ((pending files)
                    (token-seq 0)
                    (d-ran 0)
                    (d-failures []))
                (let loop ()
                  (<- protocol: +gxtest-dispatcher-proto+
                    ('next-job
                     (if (null? pending)
                       (begin (--> #f) (loop))
                       (let (f (car pending))
                         (set! pending (cdr pending))
                         (--> f)
                         (loop))))
                    (['next-token slot-id]
                     (set! token-seq (fx1+ token-seq))
                     (--> (string-append (number->string (getpid)) "-"
                                         (number->string slot-id) "-"
                                         (number->string token-seq) "-"
                                         (number->string (##flonum->exact-int
                                                          (fl* (time->seconds (current-time)) 1000000.0)))))
                     (loop))
                    (['emit-line file bytes]
                     (display (string-append "[" file "] "))
                     (write-u8vector bytes (current-output-port))
                     (write-u8 10)
                     (force-output)
                     (--> 'ok)
                     (loop))
                    (['emit-lines file lines]
                     (unless (null? lines)
                       (let (prefix (string-append "[" file "] "))
                         (for-each
                           (lambda (bytes)
                             (display prefix)
                             (write-u8vector bytes (current-output-port))
                             (write-u8 10))
                           lines)
                         (force-output)))
                     (--> 'ok)
                     (loop))
                    (['passed file]
                     (set! d-ran (fx1+ d-ran))
                     (when incremental?
                       (let ((key (hash-get file-keys file)))
                         (cache-receipt-write! cache-dir key file cache-ctx)
                         (gxtest-cas-publish-pass! cas key file)))
                     (--> 'ok)
                     (loop))
                    (['failed file detail]
                     (set! d-ran (fx1+ d-ran))
                     (set! d-failures (cons (cons file detail) d-failures))
                     (displayln "ERROR MODULE " file " " detail)
                     (force-output)
                     (--> 'ok)
                     (loop))
                    ('summary
                     (--> (cons d-ran d-failures))
                     (loop))
                    ('stop
                     (--> 'stopped))))))
            (with-actor-nursery
             (lambda (outer)
               (let ((dispatcher (nursery-spawn-actor/name outer 'gxtest-dispatcher dispatcher-loop)))
                 (unwind-protect
                   (begin
                     (with-actor-nursery
                      (lambda (workers)
                        (for (slot-id (in-range slot-count))
                          (nursery-spawn-actor/name workers 'gxtest-worker
                            (lambda ()
                              (if use-pool?
                                (run-pool-worker-actor! dispatcher slot-id)
                                (run-isolated-worker-actor! dispatcher slot-id)))))))
                     (let ((summary (call-dispatcher dispatcher 'summary)))
                       (set! ran-count (car summary))
                       (set! failures (cdr summary))))
                   (with-catch void (lambda () (call-dispatcher dispatcher 'stop)))))))))
        explicit-parallel?)))
  (when (and incremental? cache-ctx (not precomputed-ctx))
    (save-cache-context-db! cache-ctx cache-dir))
  (when (and incremental? (not suppress-cache-summary?) (fx> cached-count 0))
    (displayln "gxtest cached: " cached-count " cached, " ran-count " executed")
    (force-output))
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

;; (`inv_SchemeFrontendWithinPCores`, `inv_GlobalCapTestNeverRunsInProcess`,
;;           `inv_PureTestCrashQuarantinedAndRetried`):
;; Capability-Aware Hybrid Scheduler for default multi-file `gxtest`:
;;   - Pure unit tests run in-process inside isolated thread-groups across P-cores sharing ONE
;;     warm Gerbil expander (~10x lower RSS & zero Gambit VM fork overhead);
;;   - Any pure test that fails/crashes is quarantined and automatically retried in a fresh
;;     isolated OS subprocess (zero state poisoning, zero cached failures);
;;   - Global-capability / heavy tests route directly to bounded `ActorNursery` subprocesses.
(def (run-hybrid-tests (args : :list) (suite-filter :? :string)
                       (features : :list) (verbosity : :fixnum)
                       (global? : :boolean) (cores : :fixnum)
                       (incremental? : :boolean := #f)
                       (cache-dir : :string := (default-gxtest-cache-dir))
                       (cas #f))
  => :fixnum
  (let* ((all-files (collect-files args))
         (cache-ctx (and incremental? (make-cache-context cache-dir)))
         (dur-db (if cache-ctx (vector-ref cache-ctx 12) (and cache-dir (load-cache-digest-db cache-dir))))
         (file-keys (make-hash-table))
         (cached-count 0)
         (uncached
          (if (not incremental?)
            all-files
            (let* ((eval-one
                    (lambda (file)
                      (let* ((key (compute-test-cache-key file suite-filter features global? #f cache-ctx))
                             (local-hit? (cache-receipt-hit? cache-dir key))
                             (remote-hit? (and (not local-hit?) (gxtest-cas-hit? cas key))))
                        (vector file key local-hit? remote-hit?))))
                   (p-workers (max 1 (min cores (broker-host-perf-cores) (length all-files))))
                   (evaluated
                    (if (and (fx> p-workers 1) (pair? all-files) (pair? (cdr all-files)))
                      (begin
                        (ensure-smp-test-runtime! p-workers)
                        (parallel-map eval-one all-files workers: p-workers))
                      (map eval-one all-files))))
              (save-cache-context-db! cache-ctx cache-dir)
              (let lp ((rest evaluated) (run []))
                (match rest
                  ([entry . tail]
                   (let ((file (vector-ref entry 0))
                         (key (vector-ref entry 1))
                         (local-hit? (vector-ref entry 2))
                         (remote-hit? (vector-ref entry 3)))
                     (when key
                       (hash-put! file-keys file key))
                     (if (or local-hit? remote-hit?)
                       (begin
                         (when remote-hit?
                           (cache-receipt-write! cache-dir key file cache-ctx))
                         (set! cached-count (fx1+ cached-count))
                         (when (fx> verbosity VERBOSITY-QUIET)
                           (displayln "[" file "] " (if remote-hit? "[cas-cached]" "[cached]") " OK")
                           (force-output))
                         (lp tail run))
                       (lp tail (cons file run)))))
                  (else (reverse run))))))))
    (if (null? uncached)
      (begin
        (when (and incremental? (fx> cached-count 0))
          (displayln "gxtest cached: " cached-count " cached, 0 executed")
          (force-output))
        0)
      (if (and (fx>= cores 3) (fx> (length uncached) 2))
;; Shared-Nothing `p1` Persistent Pool + POSIX FIFO Jobserver.
        ;; At `cores >= 3` and `n > 2`, bypass single-VM Gambit SMP STW-GC barriers and
        ;; P-core caps by running all suites across shared-nothing `p1` persistent worker
        ;; processes on ALL host cores (P+E), while Tier-B `fresh-proc` tests (FFI/signal/
;; actor/httpd) still execute in fresh isolated subprocesses and nested
        ;; compilers/brokers share one global POSIX FIFO token bucket!
        (let* ((slot-cap (max 1 (min cores (gxtest-mem-proc-cap))))
               (rc (run-isolated-tests uncached suite-filter features verbosity global?
                                       slot-cap #f #f incremental? cache-dir cas #t
                                       cache-ctx file-keys #t dur-db #f)))
          (when (and incremental? cache-ctx)
            (save-cache-context-db! cache-ctx cache-dir))
          (when (and incremental? (fx> cached-count 0))
            (displayln "gxtest cached: " cached-count " cached, " (length uncached) " executed")
            (force-output))
          rc)
        (let* ((cls-search-dirs (if cache-ctx (vector-ref cache-ctx 4) (gxtest-default-search-dirs)))
             (classified
              (let ((cw (max 1 (min cores (broker-host-perf-cores) (length uncached)))))
                (if (and (fx> cw 1) (fx>= (length uncached) 32))
                  (begin
                    (ensure-smp-test-runtime! cw)
                    (parallel-map (lambda (f) (cons f (test-file-requires-process? f cls-search-dirs))) uncached workers: cw))
                  (map (lambda (f) (cons f (test-file-requires-process? f cls-search-dirs))) uncached))))
             (raw-pure-files (map car (filter (lambda (p) (not (cdr p))) classified)))
             (proc-files (map car (filter cdr classified)))
             (retry-isolated [])
             (pure-passed 0)
             (proc-code 0))
        (let-values (((pure-w proc-w overlap?)
                      (gxtest-hybrid-budget cores (broker-host-perf-cores) (gxtest-mem-proc-cap)
                                            (length raw-pure-files) (length proc-files))))
          (let ((pure-files (if (and (fx> pure-w 1) (pair? raw-pure-files) (pair? (cdr raw-pure-files)))
                              (order-parallel-files raw-pure-files dur-db)
                              raw-pure-files)))
;; (`inv_HybridPcoreTotalVmBudgetAndLpt`):
            ;; Size parent Gambit VPs strictly to `pure-w` (NOT `cores`) BEFORE spawning
            ;; any concurrent nursery threads (never invoke `##cvmr` concurrently with
            ;; sibling worker I/O), keeping `pure-w + proc-w <= min(cores, pcores)`.
            (when (and (pair? pure-files) (fx> pure-w 1) (pair? (cdr pure-files)))
              (ensure-smp-test-runtime! pure-w))
            (def (run-pure-phase!)
              (when (pair? pure-files)
                (gerbil-load-expander!)
                (when features
                  (let (root (core-context-root))
                    (for (feature features)
                      (core-bind-feature! feature #f 0 root))))
                ;; Pre-warm :std/test once before spawning parallel pure jobs (matches run-worker),
                ;; avoiding first-test duration skew and concurrent import serialization.
                (with-catch void (lambda () (import-module ':std/test #f #t)))
                (let* ((allow (if suite-filter
                                (let (rx (pregexp suite-filter))
                                  (lambda (sym) (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                                (lambda (sym) #t)))
                       (out-mx (make-mutex 'gxtest-hybrid-out))
                       (run-one-pure
                        (lambda (file)
                          (let ((tg (make-thread-group 'gxtest-pure))
                                (out-port (open-output-string))
                                (t0 (time->seconds (current-time)))
                                (ok? #f))
                            (unwind-protect
                              (let ((th (thread-start!
                                         (make-thread
                                          (lambda ()
                                            (with-catch
                                             (lambda (_) #f)
                                             (lambda ()
                                               (parameterize ((current-output-port out-port)
                                                              (current-error-port out-port))
                                                 (let* ((mod (prepare-module file allow #f))
                                                        (harness (TestHarness (object->string [file])
                                                                              (TestConfig verbosity: verbosity capture-output?: #f)
                                                                              [mod]))
                                                        (result (test-run! harness)))
                                                   (and (test-result-ok? result) #t))))))
                                          'gxtest-pure-job tg))))
                                (set! ok? (with-catch (lambda (_) #f) (lambda () (thread-join! th)))))
                              (with-catch void (lambda () (kill-thread-group! tg))))
                            (when (and incremental? cache-ctx)
                              (cache-digest-db-record-dur! (vector-ref cache-ctx 12) file (elapsed-ms-since t0)))
                            (vector file ok? (get-output-string out-port)))))
                       (results
                        (if (and (fx> pure-w 1) (pair? (cdr pure-files)))
                          (parallel-map run-one-pure pure-files workers: pure-w)
                          (map run-one-pure pure-files))))
                  (for-each
                   (lambda (res)
                     (let ((file (vector-ref res 0))
                           (ok?  (vector-ref res 1))
                           (out  (vector-ref res 2)))
                       (if ok?
                         (begin
                           (set! pure-passed (fx1+ pure-passed))
                           (when incremental?
                             (let ((key (hash-get file-keys file)))
                               (cache-receipt-write! cache-dir key file cache-ctx)
                               (gxtest-cas-publish-pass! cas key file)))
                           (when (fx> verbosity VERBOSITY-QUIET)
                             (with-lock out-mx
                               (lambda ()
                                 (when (fx> (string-length out) 0)
                                   (display out))
                                 (displayln "[" file "] OK")
                                 (force-output)))))
                         ;; Crash/failure quarantine -> retry cleanly in fresh isolated OS subprocess!
                         (set! retry-isolated (cons file retry-isolated)))))
                   results))))
            (def (run-proc-phase!)
              (when (pair? proc-files)
                (set! proc-code
;; (`inv_GlobalCapAndFfiNeverSharePersistentWorker`):
                  ;; Always run global-capability / FFI `proc-files` with `isolate? = #t`.
                  (run-isolated-tests proc-files suite-filter features verbosity global?
                                      proc-w #f #t incremental? cache-dir cas #t
                                      cache-ctx file-keys (fx> cores 1) dur-db))))
;; (`inv_HybridCoreBudgetAndPCoreCap`, `inv_HybridPcoreTotalVmBudgetAndLpt`):
            ;; When `min(cores, pcores) >= 2` and both pure and global-cap tests exist, overlap them
            ;; concurrently in one native `:std/sync/nursery` within `pure-w + proc-w <= min(cores, pcores)`;
            ;; at `cores == 1`, run strictly sequentially.
            (if overlap?
              (with-nursery
               (lambda (n)
                 (nursery-spawn/name n 'gxtest-hybrid-proc run-proc-phase!)
                 (run-pure-phase!)))
              (begin
                (run-pure-phase!)
                (run-proc-phase!)))
            (let* ((retry-list (reverse retry-isolated))
                   (retry-code
                    (if (null? retry-list)
                      0
                      (begin
                        (##gc)
                        (run-isolated-tests retry-list suite-filter features verbosity global?
                                            (max 1 (min cores (broker-host-perf-cores) (gxtest-mem-proc-cap) (length retry-list)))
                                            #f #t incremental? cache-dir cas #t
                                            cache-ctx file-keys (fx> cores 1)))))
                   (total-ran (fx+ pure-passed (fx+ (length proc-files) (length retry-list)))))
              (when (and incremental? cache-ctx)
                (save-cache-context-db! cache-ctx cache-dir))
              (when (and incremental? (fx> cached-count 0))
                (displayln "gxtest cached: " cached-count " cached, " total-ran " executed")
                (force-output))
              (if (and (zero? proc-code) (zero? retry-code)) 0 42)))))))))

(def (snapshot-env)
  (let (tbl (make-hash-table))
    (for-each (lambda (entry) (hash-put! tbl (car entry) (cdr entry)))
              (get-environment-variables))
    tbl))

(def (restore-env! saved)
  (for-each
    (lambda (entry)
      (let ((k (car entry)) (v (cdr entry)))
        (if (hash-key? saved k)
          (let (orig (hash-ref saved k))
            (unless (equal? orig v) (setenv k orig)))
          (setenv k))))
    (get-environment-variables))
  (hash-for-each
    (lambda (k v)
      (unless (equal? (getenv k #f) v)
        (setenv k v)))
    saved))

(def (kill-thread-group! tg)
  (for-each kill-thread-group! (thread-group->thread-group-list tg))
  (for-each (lambda (t)
              (with-catch void (lambda () (thread-terminate! t))))
            (thread-group->thread-list tg)))

(def (run-worker (token : :string) (filter :? :string) (features : :list) (verbosity : :fixnum))
  => :fixnum
  (gerbil-load-expander!)
  (when features
    (let (root (core-context-root))
      (for (feature features)
        (core-bind-feature! feature #f 0 root))))
  ;; Pre-warm :std/test once per persistent worker.
  (with-catch void (lambda () (import-module ':std/test #f #t)))
  (let* ((allow (if filter
                  (let (rx (pregexp filter))
                    (lambda (sym) (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                  (lambda (sym) #t)))
         (orig-in (current-input-port))
         (orig-out (current-output-port))
         (orig-err (current-error-port)))
    (def (display-test-result file result)
      (if (test-result-ok? result)
        (begin
          (displayln 'OK)
          (force-output))
        (notice-error `(HARNESS (,file)) result)))
    (let ((read-err '#(gxtest-read-err)))
      (let loop ()
        (let (req (with-catch (lambda (e)
                                (display-exception e orig-err)
                                read-err)
                              (lambda () (read orig-in))))
          (cond
           ((eq? req read-err) 42)
           ((eof-object? req) 0)
           (else
            (match req
            ([seq file]
             (let ((saved-dir (current-directory))
                   (saved-lp (load-path))
                   (saved-ctx (current-expander-context))
                   (saved-env (snapshot-env))
                   (tg (make-thread-group 'gxtest-job))
                   (lingering-th? #f)
                   (code 42))
               (unwind-protect
                 (try
                  (let (job-thread
                        (thread-start!
                         (make-thread
                          (lambda ()
                            (parameterize ((current-input-port (open-input-string "")))
                              (let* ((mod (prepare-module file allow #t))
                                     (harness (TestHarness (object->string [file])
                                                           (TestConfig verbosity: verbosity capture-output?: #f)
                                                           [mod]))
                                     (result (test-run! harness)))
                                (display-test-result file result)
                                (if (test-result-ok? result) 0 42))))
                          'gxtest-job tg)))
                    (set! code (thread-join! job-thread)))
                  (catch (e)
                    (display-exception e orig-err)
                    (set! code 42)))
                 (begin
                   (set! lingering-th?
                     (or (pair? (thread-group->thread-list tg))
                         (pair? (thread-group->thread-group-list tg))))
                   (with-catch void (lambda () (kill-thread-group! tg)))
                   (with-catch void (lambda () (current-directory saved-dir)))
                   (with-catch void (lambda () (set-load-path! saved-lp)))
                   (with-catch void (lambda () (current-expander-context saved-ctx)))
                   (with-catch void (lambda () (restore-env! saved-env)))
                   (with-catch void (lambda () (force-output orig-out)))
                   (with-catch void (lambda () (force-output orig-err)))))
;; (`inv_ContaminatedOrBloatedTestWorkerNeverReused`):
               ;; Run major GC and self-recycle persistent worker if post-GC heap
               ;; exceeds 50% of `GAMBOPT` cap or the job leaked background threads.
               (##gc)
               (let* ((ps (##process-statistics))
                      (heap (max (f64vector-ref ps 15)
                                 (+ (f64vector-ref ps 17) (f64vector-ref ps 19))))
                      (cap (##get-max-heap))
                      (limit (if (> cap 0) (* 0.5 cap) 268435456.0))
                      (recycle? (or lingering-th? (> heap limit))))
                 (write-char #\nul orig-out)
                 (display (string-append "GXTEST-DONE:" token ":"
                                         (number->string seq) ":"
                                         (number->string code)
                                         (if recycle? ":recycle\n" "\n"))
                          orig-out)
                 (force-output orig-out)
                 (if recycle? 0 (loop)))))
              (else 0)))))))))

(def (run-tests args filter features verbosity
                (global? #f) (incremental? #f) (cache-dir (default-gxtest-cache-dir))
                (cas #f))
  (def all-files (collect-files args))
  (def cache-ctx (and incremental? (make-cache-context cache-dir)))
  (def file-keys (make-hash-table))
  (def cached-count 0)
  (def files
    (if (not incremental?)
      all-files
      (let (run
            (let lp ((rest all-files) (run []))
              (match rest
                ([file . tail]
                 (let* ((key (compute-test-cache-key file filter features global? #f cache-ctx))
                        (local-hit? (cache-receipt-hit? cache-dir key))
                        (remote-hit? (and (not local-hit?) (gxtest-cas-hit? cas key))))
                   (when key
                     (hash-put! file-keys file key))
                   (if (or local-hit? remote-hit?)
                     (begin
                       (when remote-hit?
                         (cache-receipt-write! cache-dir key file cache-ctx))
                       (set! cached-count (fx1+ cached-count))
                       (when (fx> verbosity VERBOSITY-QUIET)
                         (displayln "[" file "] " (if remote-hit? "[cas-cached]" "[cached]") " OK")
                         (force-output))
                       (lp tail run))
                     (lp tail (cons file run)))))
                (else (reverse run)))))
        (save-cache-context-db! cache-ctx cache-dir)
        run)))
  (def (display-test-result result)
    (if (test-result-ok? result)
      (begin
        (displayln 'OK)
        (force-output))
      (notice-error `(HARNESS ,args) result)))
  (if (and incremental? (null? files))
    (begin
      (when (fx> cached-count 0)
        (displayln "gxtest cached: " cached-count " cached, 0 executed")
        (force-output))
      0)
    (begin
      (gerbil-load-expander!)
      (when features
        (let (root (core-context-root))
          (for (feature features)
            (core-bind-feature! feature #f 0 root))))
      (let ((allow (if filter
                     (let (rx (pregexp filter))
                       (lambda (sym) (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                     (lambda (sym) #t))))
        (if (not incremental?)
          (let* ((harness (prepare-harness files allow verbosity))
                 (result  (test-run! harness)))
            (display-test-result result)
            (if (test-result-ok? result) 0 42))
          (let ((all-ok? #t)
                (ran-count 0))
            (for (file files)
              (let* ((mod (prepare-module file allow))
                     (harness (TestHarness (object->string [file])
                                           (TestConfig verbosity: verbosity capture-output?: #f)
                                           [mod]))
                     (result (test-run! harness)))
                (set! ran-count (fx1+ ran-count))
                (if (test-result-ok? result)
                  (let ((key (hash-get file-keys file)))
                    (cache-receipt-write! cache-dir key file cache-ctx)
                    (gxtest-cas-publish-pass! cas key file)
                    (displayln 'OK)
                    (force-output))
                  (begin
                    (set! all-ok? #f)
                    (notice-error `(HARNESS (,file)) result)))))
            (when (fx> cached-count 0)
              (displayln "gxtest cached: " cached-count " cached, " ran-count " executed")
              (force-output))
            (if all-ok? 0 42)))))))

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

(def (collect-files-r dir result (visited (make-hash-table)))
  (let* ((fi (with-catch (lambda (_) #f) (lambda () (file-info dir))))
         (key (and fi (cons (file-info-device fi) (file-info-inode fi)))))
    (if (and key (hash-key? visited key))
      result
      (begin
        (when key (hash-put! visited key #t))
        (for/fold (result result) (arg (get-directory-files dir))
          (let ((path (string-append dir "/" arg)))
            (cond
             ;; Skip `.`, `..`, and hidden dot-directories (`.gerbil/pkg`, `.git`).
             ((or (member arg '("." ".."))
                  (string-prefix? "." arg))
              result)
             ((not (file-exists? path))
              result)
             ((eq? (file-type path) 'directory)
              (collect-files-r path result visited))
             ((string-suffix? "-test.ss" arg)
              (cons path result))
             (else result))))))))

(def (get-directory-files dir)
  (list-sort string<? (directory-files dir)))

(def (prepare-harness (files : :list) (allow? : :procedure) (verbosity : :fixnum))
  => TestHarness
  (let* ((modules
          (for/fold (r []) (file files : :string)
            (cons (prepare-module file allow?) r)))
         (desc
          (object->string files))
         (config
          (TestConfig verbosity: verbosity capture-output?: #f)))
    (TestHarness desc config modules)))

(def (prepare-module (file : :string) (accept? : :procedure) (reload? : :boolean := #f))
  => TestModule
  (try
   (let* ((ctx     (import-module file reload? #t))
          (exports (module-context-export ctx)))
     ;; Release the expanded AST once the test module has been evaluated so
     ;; multi-module harnesses and persistent workers do not retain tens of
     ;; megabytes of expander syntax/local-context tables across GC cycles.
     (when (module-context? ctx)
       (set! (module-context-code ctx) #f))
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

;;; ============================================================================
;;; Fail-Closed Resident POSIX Copy-on-Write Fork-Zygote Engine
;;; Implements `gxtest_cow_zygote_and_resident_pool.qnt`:
;;;   - `inv_NeverForkMultiThreaded`: verifies `zygote-os-thread-count == 1` in C
;;;     immediately before every `fork()`, tainting and falling back on >1 threads.
;;;   - `inv_PureMetadataOnlyForFFIModules`: FFI/actor/signal/httpd/db/process
;;;     modules are strictly metadata-only (`.ssi` only, zero runtime init in Zygote).
;;;   - `inv_StatValidatedZeroStaleCode`: validates `stat(2)` signatures across all
;;;     loaded `.ssi` files, bundle `.o1` libraries, and `gxtest` binary before every
;;;     batch, recycling cleanly on any edit/rebuild.
;;;   - `inv_SingleOwnerZygoteLock`: exclusive `flock LOCK_EX` ownership per key.
;;;   - `inv_ZeroOrphanChildrenOnDisconnectOrRecycle`: `POLLHUP` immediately kills
;;;     and physically reaps (`waitpid`) all children of a disconnected client.
;;;   - `inv_SignalCrashQuarantineRetryNoFalseFailure`: any signaled Zygote child
;;;     is automatically retried once in a fresh `execve` subprocess.
;;; ============================================================================

(def +gxtest-zygote-max-prewarm+ 256)
(def +gxtest-zygote-default-idle-sec+ 300.0)
(def +gxtest-zygote-out-seq+ (make-atomic-fxbox 0))

(def (gxtest-zygote-eligible? no-zygote? no-daemon? cgroup isolate? worker-token)
  => :boolean
  (and (zygote-supported?)
       (not no-zygote?)
       (not no-daemon?)
       (not cgroup)
       (not isolate?)
       (not worker-token)
       #t))

(def (gxtest-zygote-key (features : :list) (global? : :boolean))
  => :string
  (let* ((d (Digest::sha256))
         (feed! (lambda (s)
                  (digest-update! d (string->utf8 (or s "")))
                  (digest-update! d #u8(0)))))
    (feed! "gxtest-zygote-v1")
    (feed! (gerbil-version-string))
    (feed! (number->string (zygote-getuid)))
    (feed! (gerbil-home))
    (feed! (gerbil-path))
    (feed! (or (getenv "GERBIL_LOADPATH" #f) ""))
    (feed! (or (getenv "DYLD_FALLBACK_LIBRARY_PATH" #f) ""))
    (feed! (or (getenv "DYLD_LIBRARY_PATH" #f) ""))
    (feed! (or (getenv "LD_LIBRARY_PATH" #f) ""))
    (feed! (if global? "g1" "g0"))
    (for-each (lambda (f) (feed! (symbol->string f)))
              (list-sort (lambda (a b) (string<? (symbol->string a) (symbol->string b)))
                         features))
    (substring (hex-encode (digest-final! d)) 0 16)))

;; Keep Unix domain socket paths strictly under macOS's 104-byte `sun_path` limit.
(def (gxtest-zygote-socket-paths (features : :list) (global? : :boolean))
  (let* ((key (gxtest-zygote-key features global?))
         (uid (number->string (zygote-getuid)))
         (raw-tmp (or (getenv "TMPDIR" #f) "/tmp"))
         (clean-tmp (if (and (fx> (string-length raw-tmp) 1)
                             (eqv? (string-ref raw-tmp (fx1- (string-length raw-tmp))) #\/))
                      (substring raw-tmp 0 (fx1- (string-length raw-tmp)))
                      raw-tmp))
         (base (if (and (fx<= (string-length clean-tmp) 56) (file-exists? clean-tmp))
                 clean-tmp
                 "/tmp"))
         (stem (string-append base "/gz-" uid "-" key)))
    (values (string-append stem ".sock")
            (string-append stem ".lock"))))

;; (`inv_PureMetadataOnlyForFFIModules`):
;; Any module touching native C-FFI, signals, actors, HTTP servers, DB drivers,
;; subprocesses, or zygote itself is strictly metadata-only (`.ssi` only) during
;; Zygote prewarming so zero native/Metal/GCD/pthread state initializes before `fork()`.
(def (gxtest-zygote-ffi-or-side-effect-module? (sym : :symbol))
  => :boolean
  (let ((s (symbol->string sym)))
    (or (string-contains-sub? s "/csrc/")
        (string-contains-sub? s "/ffi")
        (string-prefix? ":std/ffi" s)
        (string-prefix? ":std/foreign" s)
        (string-prefix? ":std/actor" s)
        (string-prefix? ":std/os/signal" s)
        (string-prefix? ":std/os/process" s)
        (string-prefix? ":std/os/pty" s)
        (string-prefix? ":std/os/zygote" s)
        (string-prefix? ":std/net/httpd" s)
        (string-prefix? ":std/net/http/server" s)
        (string-prefix? ":std/db/" s)
        (string-prefix? ":std/misc/process" s)
        (string-prefix? ":std/make/daemon" s))))

(def (gxtest-zygote-collect-prewarm-imports (files : :list))
  => :list
  (let ((counts (make-hash-table-eq)))
    (for-each
      (lambda (file)
        (let-values (((imports _includes) (cache-read-file-deps file)))
          (when imports
            (for-each
              (lambda (imp)
                (when (and (symbol? imp)
                           (fx> (string-length (symbol->string imp)) 1)
                           (eqv? (string-ref (symbol->string imp) 0) #\:))
                  (let ((s (symbol->string imp)))
                    (unless (or (string-suffix? "-test" s)
                                (string-contains-sub? s "-test-support"))
                      (hash-put! counts imp (fx1+ (hash-ref counts imp 0)))))))
              imports))))
      files)
    (let* ((pairs (list-sort (lambda (a b) (fx> (cdr a) (cdr b)))
                             (hash->list counts)))
           (ordered (map car pairs)))
      (if (fx> (length ordered) +gxtest-zygote-max-prewarm+)
        (take ordered +gxtest-zygote-max-prewarm+)
        ordered))))

;; Record stat(2) signatures of all loaded expander modules, their sibling compiled
;; objects (`.oN`/`.scm`) and parent directories (catching Early Cutoff body-only
;; edits and newly created `.oN` disk overrides), shared bundles, and `gxtest`.
(def (gxtest-zygote-record-watched! watch-tbl)
  (def (watch! p)
    (when (and (string? p) (fx> (string-length p) 0) (not (hash-key? watch-tbl p)))
      (let ((sig (zygote-stat-signature p)))
        (when sig
          (hash-put! watch-tbl p sig)))))
  (def (watch-ssi-siblings! ssi-path)
    (let* ((dir (path-directory ssi-path))
           (stem (path-strip-extension (path-strip-directory ssi-path)))
           (tilde-pfx (string-append stem "~"))
           (dot-o-pfx (string-append stem ".o"))
           (scm-name (string-append stem ".scm")))
      (watch! dir)
      (when (and (file-exists? dir) (eq? (file-type dir) 'directory))
        (with-catch
          void
          (lambda ()
            (for-each
              (lambda (name)
                (when (or (string=? name scm-name)
                          (string-prefix? tilde-pfx name)
                          (string-prefix? dot-o-pfx name))
                  (watch! (path-expand name dir))))
              (directory-files dir)))))))
  (watch! (path-expand "~~bin/gxtest"))
  (let* ((home-lib (with-catch (lambda (_) #f)
                     (lambda () (path-expand "" (path-normalize (path-expand "lib" (gerbil-home)))))))
         (in-home-lib? (lambda (p) (and home-lib (string-prefix? home-lib p))))
         (snap (gx#__module-registry-snapshot)))
    (when home-lib
      (for-each
        (lambda (bname) (watch! (path-expand bname home-lib)))
        '("libgerbil.dylib" "libgerbil.so" "libgerbil-std.o1" "libgerbil-std0.o1")))
    (hash-for-each
      (lambda (k _v)
        (when (and (string? k) (not (in-home-lib? k)))
          (cond
           ((string-suffix? ".ssi" k)
            (watch! k)
            (watch-ssi-siblings! k))
           ((string-suffix? ".ss" k)
            (watch! k)))))
      snap))
  (for-each
    (lambda (dir)
      (when (and (string? dir) (file-exists? dir))
        (for-each
          (lambda (bname)
            (watch! (path-expand bname dir)))
          '("libgerbil-bundle.o1" "libgerbil-bundle-delta.o1"
            "libgerbil-std.o1" "libgerbil-std0.o1"))))
    (gxtest-default-search-dirs))
  (hash-length watch-tbl))

(def (gxtest-zygote-prewarm-module-safe? (sym : :symbol) (dirs : :list))
  => :boolean
  (if (gxtest-zygote-ffi-or-side-effect-module? sym)
    #f
    (let ((hit (cache-resolve-library dirs sym)))
      (if (not hit)
        #f
        (let-values (((imports _includes) (cache-read-file-deps (car hit))))
          (and imports
               (not (ormap (lambda (imp)
                             (and (symbol? imp)
                                  (gxtest-zygote-ffi-or-side-effect-module? imp)))
                           imports))))))))

(def (gxtest-zygote-apply-env! (target-env : :list) (max-par : :fixnum))
  (let ((desired (make-hash-table)))
    (for-each
      (lambda (kv)
        (when (and (pair? kv) (string? (car kv)) (string? (cdr kv)))
          (hash-put! desired (car kv) (cdr kv))))
      target-env)
    (for-each
      (lambda (entry)
        (let ((k (car entry)) (v (cdr entry)))
          (if (hash-key? desired k)
            (let ((nv (hash-ref desired k)))
              (unless (string=? v nv) (setenv k nv)))
            (setenv k))))
      (get-environment-variables))
    (hash-for-each
      (lambda (k v)
        (unless (equal? (getenv k #f) v)
          (setenv k v)))
      desired)))

(def (gxtest-zygote-reap-all! running)
  (when (fx> (hash-length running) 0)
    (hash-for-each (lambda (pid _info) (zygote-kill-pid! pid 15)) running)
    (let ((deadline (+ (time->seconds (current-time)) 0.25)))
      (let lp ()
        (when (fx> (hash-length running) 0)
          (let ((res (zygote-waitpid-any)))
            (cond
             (res
              (hash-remove! running (vector-ref res 0))
              (lp))
             ((< (time->seconds (current-time)) deadline)
              (thread-sleep! 0.005)
              (lp))
             (else
              (hash-for-each (lambda (pid _info) (zygote-kill-pid! pid 9)) running)
              (let kill-lp ()
                (when (fx> (hash-length running) 0)
                  (let ((r2 (zygote-waitpid-any)))
                    (if r2
                      (begin (hash-remove! running (vector-ref r2 0)) (kill-lp))
                      (begin (thread-sleep! 0.005) (kill-lp))))))))))))))

(def (gxtest-zygote-run-child! (file : :string) (out-path : :string) (cwd : :string)
                               (verbosity : :fixnum) (filter :? :string)
                               (env-alist : :list) (max-par : :fixnum)
                               (sock-path : :string)
                               (lock-fd : :fixnum) (listen-fd : :fixnum) (client-fd : :fixnum))
  (let ((prep-rc (zygote-child-prepare-io! out-path cwd lock-fd listen-fd client-fd)))
    (unless (fxzero? prep-rc)
      (zygote-child-exit! 42)))
  (let ((code
         (with-catch
           (lambda (e)
             (with-catch void (lambda () (display-exception e (current-error-port))))
             42)
           (lambda ()
             (gxtest-zygote-apply-env! env-alist max-par)
             ;; Prevent re-entrant self-deadlock if a test spawns a nested `gxtest`
             ;; targeting the exact same parent Zygote socket while this batch is active.
             (setenv "GERBIL_ZYGOTE_ACTIVE_SOCK" sock-path)
             (when (and (string? cwd) (fx> (string-length cwd) 0))
               (current-directory cwd))
             (let* ((allow (if filter
                             (let ((rx (pregexp filter)))
                               (lambda (sym)
                                 (pregexp-match rx (if (symbol? sym) (symbol->string sym) sym))))
                             (lambda (_sym) #t)))
                    (mod (prepare-module file allow #t))
                    (harness (TestHarness (object->string [file])
                                          (TestConfig verbosity: verbosity capture-output?: #f)
                                          [mod]))
                    (result (test-run! harness)))
               (if (test-result-ok? result)
                 (begin
                   (displayln 'OK)
                   0)
                 (begin
                   (notice-error `(HARNESS (,file)) result)
                   42)))))))
    (with-catch void (lambda () (force-output (current-output-port))))
    (with-catch void (lambda () (force-output (current-error-port))))
    (zygote-child-exit! code)))

(def (run-zygote-server (sock-path : :string) (lock-path : :string)
                        (features : :list) (idle-sec : :flonum := +gxtest-zygote-default-idle-sec+))
  => :fixnum
  (unless (zygote-single-threaded?)
    (exit 0))
  ;; Double-fork detach so spawning client's `child.wait` returns immediately with 0 zombies.
  (let ((dpid (zygote-fork-safe)))
    (cond
     ((fx< dpid 0) 1)
     ((fx> dpid 0) (zygote-child-exit! 0))
     (else
      (zygote-setsid-detach!)
      (let ((lock-fd (zygote-lock-open lock-path)))
        (if (fx< lock-fd 0)
          (zygote-child-exit! 0)
          (let ((listen-fd (zygote-unix-listen sock-path)))
            (if (fx< listen-fd 0)
              (begin (zygote-fd-close lock-fd) (zygote-child-exit! 1))
              (let ((watch-tbl (make-hash-table))
                    (prewarmed (make-hash-table-eq))
                    (dirs (gxtest-default-search-dirs))
                    (last-act (time->seconds (current-time)))
                    (tainted? #f))
                (def (cleanup-and-exit! code)
                  (with-catch void (lambda () (zygote-fd-close listen-fd)))
                  (with-catch void (lambda () (when (file-exists? sock-path) (delete-file sock-path))))
                  (with-catch void (lambda () (zygote-fd-close lock-fd)))
                  (zygote-child-exit! code))
                (with-catch
                  (lambda (_) (cleanup-and-exit! 1))
                  (lambda ()
                    (gerbil-load-expander!)
                    (when features
                      (let ((root (core-context-root)))
                        (for (feature features)
                          (core-bind-feature! feature #f 0 root))))
                    (with-catch void (lambda () (import-module ':std/test #f #t)))
                    (with-catch void (lambda () (import-module ':std/test/base #f #t)))
                    (hash-put! prewarmed ':std/test #t)
                    (hash-put! prewarmed ':std/test/base #t)
                    (gxtest-zygote-record-watched! watch-tbl)
                    (##gc)
                    (unless (zygote-single-threaded?)
                      (cleanup-and-exit! 0))
                    (let accept-loop ()
                      (cond
                       ((or tainted? (not (zygote-single-threaded?)))
                        (cleanup-and-exit! 0))
                       ((> (- (time->seconds (current-time)) last-act) idle-sec)
                        (cleanup-and-exit! 0))
                       (else
                        ;; Reap any stray child before polling
                        (let drain-lp () (when (zygote-waitpid-any) (drain-lp)))
                        (let ((ev (zygote-poll-two listen-fd -1 200)))
                          (if (fxzero? (fxand ev 1))
                            (accept-loop)
                            (let ((cfd (zygote-unix-accept listen-fd)))
                              (if (fx< cfd 0)
                                (accept-loop)
                                (let ((recycle? #f))
                                  (set! last-act (time->seconds (current-time)))
                                  (unwind-protect
                                    (let ((line (zygote-fd-read-line cfd 10000)))
                                      (when (string? line)
                                        (let ((req (with-catch (lambda (_) #f)
                                                     (lambda () (call-with-input-string line read)))))
                                          (match req
                                            (['ping]
                                             (zygote-fd-write-all
                                              cfd
                                              (string-append
                                               (object->string
                                                (list 'pong (getpid) (zygote-os-thread-count) (hash-length watch-tbl)))
                                               "\n")))
                                            (['shutdown]
                                             (zygote-fd-write-all cfd "(bye)\n")
                                             (set! recycle? #t))
                                            (['run-batch cwd verbosity filter max-par env-alist prewarm-imps jobs]
                                             (cond
                                              ((not (zygote-single-threaded?))
                                               (zygote-fd-write-all cfd "(unsafe)\n")
                                               (set! tainted? #t)
                                               (set! recycle? #t))
                                              ((zygote-watch-table-stale? watch-tbl)
                                               (zygote-fd-write-all cfd "(stale)\n")
                                               (set! recycle? #t))
                                              (else
                                               ;; Pre-warm newly seen imports safely (metadata-only for FFI/actor/etc.)
                                               (let ((warmed-any? #f))
                                                 (for-each
                                                   (lambda (sym)
                                                     (when (and (not tainted?)
                                                                (symbol? sym)
                                                                (not (hash-key? prewarmed sym)))
                                                       (hash-put! prewarmed sym #t)
                                                       (let ((run-eval? (gxtest-zygote-prewarm-module-safe? sym dirs)))
                                                         (with-catch void (lambda () (import-module sym #f run-eval?)))
                                                         (set! warmed-any? #t)
                                                         (unless (zygote-single-threaded?)
                                                           (set! tainted? #t)))))
                                                   prewarm-imps)
                                                 (when warmed-any?
                                                   (gxtest-zygote-record-watched! watch-tbl)
                                                   (##gc)))
                                               (if (or tainted? (not (zygote-single-threaded?)))
                                                 (begin
                                                   (zygote-fd-write-all cfd "(unsafe)\n")
                                                   (set! tainted? #t)
                                                   (set! recycle? #t))
                                                 (let ((running (make-hash-table-eq))
                                                       (pending jobs)
                                                       (par-cap (max 1 max-par))
                                                       (aborted? #f))
                                                   (unwind-protect
                                                     (let batch-lp ()
                                                       ;; Fork up to `par-cap` concurrent children (`0.4ms` CoW each)
                                                       (let spawn-lp ()
                                                         (when (and (not aborted?)
                                                                    (not tainted?)
                                                                    (pair? pending)
                                                                    (fx< (hash-length running) par-cap))
                                                           (let* ((job (car pending))
                                                                  (jid (car job))
                                                                  (file (cadr job))
                                                                  (out-path (caddr job))
                                                                  (pid (zygote-fork-safe)))
                                                             (cond
                                                              ((fx= pid 0)
                                                               (gxtest-zygote-run-child!
                                                                file out-path cwd verbosity filter
                                                                env-alist par-cap sock-path lock-fd listen-fd cfd))
                                                              ((fx> pid 0)
                                                               (set! pending (cdr pending))
                                                               (hash-put! running pid jid)
                                                               (spawn-lp))
                                                              ((fx= pid -2)
                                                               (set! tainted? #t)
                                                               (set! aborted? #t)
                                                               (set! recycle? #t)
                                                               (zygote-fd-write-all cfd "(unsafe)\n"))
                                                              (else
                                                               (set! aborted? #t)
                                                               (zygote-fd-write-all cfd "(error fork-failed)\n"))))))
                                                       ;; Check client disconnect (POLLHUP) & reap finished children
                                                       (unless aborted?
                                                         (let ((cev (zygote-poll-two -1 cfd 2)))
                                                           (when (not (fxzero? (fxand cev 4)))
                                                             (set! aborted? #t))))
                                                       (unless aborted?
                                                         (let reap-lp ()
                                                           (let ((res (zygote-waitpid-any)))
                                                             (when res
                                                               (let* ((cpid (vector-ref res 0))
                                                                      (ex (vector-ref res 1))
                                                                      (sig (vector-ref res 2))
                                                                      (jid (hash-get running cpid)))
                                                                 (when jid
                                                                   (hash-remove! running cpid)
                                                                   (unless (zygote-fd-write-all
                                                                            cfd
                                                                            (string-append
                                                                             (object->string (list 'done jid ex sig))
                                                                             "\n"))
                                                                     (set! aborted? #t))))
                                                               (unless aborted? (reap-lp))))))
                                                       (when (and (not aborted?)
                                                                  (or (pair? pending) (fx> (hash-length running) 0)))
                                                         (batch-lp)))
                                                     (gxtest-zygote-reap-all! running))
                                                   (unless aborted?
                                                     (zygote-fd-write-all cfd "(batch-done)\n"))
                                                   (##gc)
                                                   ;; Self-recycle if post-GC heap exceeds 50% of cap
                                                   (let* ((ps (##process-statistics))
                                                          (heap (max (f64vector-ref ps 15)
                                                                     (+ (f64vector-ref ps 17) (f64vector-ref ps 19))))
                                                          (cap (##get-max-heap))
                                                          (limit (if (> cap 0) (* 0.5 cap) 536870912.0)))
                                                     (when (> heap limit)
                                                       (set! recycle? #t))))))))
                                            (_ (void))))))
                                    (zygote-fd-close cfd))
                                  (set! last-act (time->seconds (current-time)))
                                  (if recycle?
                                    (cleanup-and-exit! 0)
                                    (accept-loop)))))))))))))))))))))

(def (gxtest-zygote-spawn! (sock-path : :string) (lock-path : :string)
                           (features : :list) (global? : :boolean) (cores : :fixnum))
  (let* ((program (path-expand "~~bin/gxtest"))
         (heap-cap-kb (broker-worker-heap-cap-kb 1))
         (zenv (cons* (string-append "GAMBOPT=" (gxtest-worker-gambopt (getenv "GAMBOPT" #f) 60 heap-cap-kb))
                      (for/fold (acc []) (entry (get-environment-variables))
                        (if (string=? (car entry) "GAMBOPT")
                          acc
                          (cons (string-append (car entry) "=" (cdr entry)) acc)))))
         (args [program "--zygote-server" sock-path "--zygote-lock" lock-path
                (if global? ["-g"] []) ...
                (if (pair? features)
                  ["-D" (string-join (map symbol->string features) ",")]
                  []) ...]))
    (with-catch
      (lambda (_) #f)
      (lambda ()
        (using (child (start-process! program args
                        environment: zenv
                        gxexec: #t
                        stdin-redirection: #f
                        stderr-to-stdout: #t) : Process)
          (unwind-protect!
            (begin (child.wait) #t)
            (child.close)))))))

(def (gxtest-zygote-connect-or-spawn! (sock-path : :string) (lock-path : :string)
                                      (features : :list) (global? : :boolean) (cores : :fixnum))
  (let ((fd (zygote-unix-connect sock-path)))
    (if (fx>= fd 0)
      fd
      (begin
        (gxtest-zygote-spawn! sock-path lock-path features global? cores)
        (let ((deadline (+ (time->seconds (current-time)) 3.0)))
          (let lp ()
            (let ((fd2 (zygote-unix-connect sock-path)))
              (cond
               ((fx>= fd2 0) fd2)
               ((< (time->seconds (current-time)) deadline)
                (thread-sleep! 0.01)
                (lp))
               (else -1)))))))))

;; Binary-safe raw byte relay from a child's captured output file to stdout.
(def (gxtest-zygote-relay-output! (out-path : :string) (file : :string) (prefix? : :boolean))
  (when (file-exists? out-path)
    (with-catch
      void
      (lambda ()
        (let ((raw (call-with-input-file out-path
                     (lambda (p)
                       (let ((acc (open-output-u8vector))
                             (buf (make-u8vector 8192)))
                         (let lp ()
                           (let ((n (read-subu8vector buf 0 8192 p)))
                             (if (fx> n 0)
                               (begin (write-subu8vector buf 0 n acc) (lp))
                               (get-output-u8vector acc)))))))))
          (when (fx> (u8vector-length raw) 0)
            (if (not prefix?)
              (begin
                (write-u8vector raw (current-output-port))
                (force-output))
              (let ((pfx (string->utf8 (string-append "[" file "] ")))
                    (len (u8vector-length raw)))
                (let lp ((start 0) (i 0))
                  (cond
                   ((fx>= i len)
                    (when (fx< start len)
                      (write-u8vector pfx (current-output-port))
                      (write-subu8vector raw start len (current-output-port))
                      (write-u8 10 (current-output-port))))
                   ((fx= (u8vector-ref raw i) 10)
                    (write-u8vector pfx (current-output-port))
                    (write-subu8vector raw start i (current-output-port))
                    (write-u8 10 (current-output-port))
                    (lp (fx1+ i) (fx1+ i)))
                   (else (lp start (fx1+ i)))))
                (force-output)))))))))

(def (run-zygote-tests (args : :list) (filter :? :string) (features : :list)
                       (verbosity : :fixnum) (global? : :boolean) (cores : :fixnum)
                       (incremental? : :boolean := #f)
                       (cache-dir : :string := (default-gxtest-cache-dir))
                       (cas #f))
  (let* ((all-files (collect-files args))
         (cache-ctx (and incremental? (make-cache-context cache-dir)))
         (dur-db (if cache-ctx (vector-ref cache-ctx 12) (and cache-dir (load-cache-digest-db cache-dir))))
         (file-keys (make-hash-table))
         (cached-count 0)
         (uncached
          (if (not incremental?)
            all-files
            (let* ((eval-one
                    (lambda (file)
                      (let* ((key (compute-test-cache-key file filter features global? #f cache-ctx))
                             (local-hit? (cache-receipt-hit? cache-dir key))
                             (remote-hit? (and (not local-hit?) (gxtest-cas-hit? cas key))))
                        (vector file key local-hit? remote-hit?))))
                   (p-workers (max 1 (min cores (broker-host-perf-cores) (max 1 (length all-files)))))
                   (evaluated
                    (if (and (fx> p-workers 1) (pair? all-files) (pair? (cdr all-files)))
                      (begin
                        (ensure-smp-test-runtime! p-workers)
                        (parallel-map eval-one all-files workers: p-workers))
                      (map eval-one all-files))))
              (save-cache-context-db! cache-ctx cache-dir)
              (let lp ((rest evaluated) (run []))
                (match rest
                  ([entry . tail]
                   (let ((file (vector-ref entry 0))
                         (key (vector-ref entry 1))
                         (local-hit? (vector-ref entry 2))
                         (remote-hit? (vector-ref entry 3)))
                     (when key (hash-put! file-keys file key))
                     (if (or local-hit? remote-hit?)
                       (begin
                         (when remote-hit? (cache-receipt-write! cache-dir key file cache-ctx))
                         (set! cached-count (fx1+ cached-count))
                         (when (fx> verbosity VERBOSITY-QUIET)
                           (displayln "[" file "] " (if remote-hit? "[cas-cached]" "[cached]") " OK")
                           (force-output))
                         (lp tail run))
                       (lp tail (cons file run)))))
                  (else (reverse run))))))))
    (if (null? uncached)
      (begin
        (when (and incremental? (fx> cached-count 0))
          (displayln "gxtest cached: " cached-count " cached, 0 executed")
          (force-output))
        0)
      (let* ((ordered (if (and (fx> cores 1) (pair? (cdr uncached)))
                        (order-parallel-files uncached dur-db)
                        uncached))
             (multi? (and (pair? all-files) (pair? (cdr all-files))))
             (par-cap (max 1 (min cores (gxtest-mem-proc-cap) (length ordered))))
             (prewarm-imps (gxtest-zygote-collect-prewarm-imports ordered))
             (cwd (current-directory))
             (tmp-base (or (getenv "TMPDIR" #f) "/tmp"))
             (pid-str (number->string (getpid)))
             (out-files (make-hash-table-eq))
             (id->file (make-hash-table-eq))
             (jobs
              (let lp ((rest ordered) (idx 1) (acc []))
                (if (null? rest)
                  (reverse acc)
                  (let* ((f (car rest))
                         (seq (atomic-fxbox-fetch-add! +gxtest-zygote-out-seq+ 1 (memory-order relaxed)))
                         (outp (path-expand (string-append "gz-out-" pid-str "-" (number->string seq) ".log") tmp-base)))
                    (hash-put! out-files idx outp)
                    (hash-put! id->file idx f)
                    (lp (cdr rest) (fx1+ idx) (cons (list idx f outp) acc)))))))
        (def (cleanup-out-files!)
          (hash-for-each
            (lambda (_k p)
              (with-catch void (lambda () (when (file-exists? p) (delete-file p)))))
            out-files))
        (let-values (((sock-path lock-path) (gxtest-zygote-socket-paths features global?)))
          (if (equal? (getenv "GERBIL_ZYGOTE_ACTIVE_SOCK" #f) sock-path)
            (begin (cleanup-out-files!) #f)
            (let ((run-body
                   (lambda ()
                     (let ((env-alist (get-environment-variables)))
                       (unwind-protect
            (let attempt ((tries 0))
              (if (fx>= tries 2)
                #f
                (let ((fd (gxtest-zygote-connect-or-spawn! sock-path lock-path features global? par-cap)))
                  (if (fx< fd 0)
                    #f
                    (let ((req-str
                           (string-append
                            (object->string
                             (list 'run-batch cwd verbosity filter par-cap env-alist prewarm-imps jobs))
                            "\n"))
                          (t0 (time->seconds (current-time)))
                          (failures [])
                          (quarantine [])
                          (ran-count 0)
                          (status 'ok))
                      (unwind-protect
                        (if (not (zygote-fd-write-all fd req-str))
                          (set! status 'retry)
                          (let read-lp ()
                            (let ((line (zygote-fd-read-line fd 600000)))
                              (cond
                               ((not (string? line))
                                (set! status 'fallback))
                               (else
                                (let ((msg (with-catch (lambda (_) #f)
                                             (lambda () (call-with-input-string line read)))))
                                  (match msg
                                    (['stale]
                                     (set! status 'stale))
                                    (['unsafe]
                                     (set! status 'fallback))
                                    (['error _]
                                     (set! status 'fallback))
                                    (['done jid ex sig]
                                     (let ((file (hash-get id->file jid))
                                           (outp (hash-get out-files jid)))
                                       (when file
                                         (set! ran-count (fx1+ ran-count))
                                         (cond
                                          ;; (`inv_SignalCrashQuarantineRetryNoFalseFailure`):
                                          ;; Any fatal signal in a Zygote child is retried cleanly in fresh execve!
                                          ((fx> sig 0)
                                           (set! quarantine (cons file quarantine)))
                                          ((fx= ex 0)
                                           (when outp
                                             (gxtest-zygote-relay-output! outp file multi?)
                                             (with-catch void (lambda () (when (file-exists? outp) (delete-file outp)))))
                                           (when (and incremental? cache-ctx)
                                             (cache-digest-db-record-dur! (vector-ref cache-ctx 12) file (elapsed-ms-since t0))
                                             (let ((key (hash-get file-keys file)))
                                               (cache-receipt-write! cache-dir key file cache-ctx)
                                               (gxtest-cas-publish-pass! cas key file))))
                                          (else
                                           (when outp
                                             (gxtest-zygote-relay-output! outp file multi?)
                                             (with-catch void (lambda () (when (file-exists? outp) (delete-file outp)))))
                                           (let ((detail (string-append "exit status " (number->string ex))))
                                             (set! failures (cons (cons file detail) failures))
                                             (when multi?
                                               (displayln "ERROR MODULE " file " " detail)
                                               (force-output)))))))
                                     (read-lp))
                                    (['batch-done]
                                     (set! status 'done))
                                    (_
                                     (set! status 'fallback)))))))))
                        (zygote-fd-close fd))
                      (cond
                       ((or (eq? status 'stale) (eq? status 'retry))
                        (thread-sleep! 0.05)
                        (attempt (fx1+ tries)))
                       ((eq? status 'done)
                        (let ((q-code
                               (if (null? quarantine)
                                 0
                                 (run-isolated-tests (reverse quarantine) filter features verbosity global?
                                                     (max 1 (min par-cap (length quarantine)))
                                                     #f #t incremental? cache-dir cas #t
                                                     cache-ctx file-keys (fx> cores 1) dur-db #f))))
                          (when (and incremental? cache-ctx)
                            (save-cache-context-db! cache-ctx cache-dir))
                          (when (and incremental? (fx> cached-count 0))
                            (displayln "gxtest cached: " cached-count " cached, " ran-count " executed")
                            (force-output))
                          (cond
                           ((and (null? failures) (fx= q-code 0)) 0)
                           ((pair? failures)
                            (when multi?
                              (displayln "FAILED MODULES (" (length failures) "):")
                              (for-each
                                (lambda (failure)
                                  (displayln "  " (car failure) ": " (cdr failure)))
                                (reverse! failures))
                              (force-output))
                            42)
                           (else q-code))))
                       (else #f)))))))
                         (cleanup-out-files!))))))
              (if (fx> par-cap 1)
                (jobserver-with-root par-cap run-body #f)
                (run-body)))))))))
