;;; -*- Gerbil -*-
;;; Tests: Capability-Aware Per-File gxtest Isolation (Direct + Transitive C-FFI
;;; & Global-Singleton Teardown Safety), Persistent Test Worker `:recycle` Self-Retirement,
;;; and Deadlock-Free Bounded `expand-sem` + Periodic GC Reclaim in `:std/make`.
(import :std/test
        :std/make
        :std/os/pid
        :std/os/process
        :std/io
        :gerbil/tools/gxtest)
(export capability-isolation-and-worker-recycle-test)

(def (make-temp-dir prefix)
  (let* ((base (or (getenv "TMPDIR" #f) "/tmp"))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-"
                              (number->string (##flonum->exact-int
                                               (fl* (time->seconds (current-time)) 1000000.0))))
               base)))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (if (eq? (file-type path) 'directory)
      (begin
        (for-each (lambda (f)
                    (unless (member f '("." ".."))
                      (rm-rf! (path-expand f path))))
                  (directory-files [path: path ignore-hidden: #f]))
        (delete-directory path))
      (delete-file path))))

(def (write-text! path str)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display str p))))

(def (run-cmd! prog args (env #f) (dir #f))
  (let* ((settings
          [path: prog
           arguments: args
           directory: (or dir (current-directory))
           stdin-redirection: #f
           stdout-redirection: #t
           stderr-redirection: #f])
         (proc (open-process (if env (append settings [environment: env]) settings)))
         (out (read-line proc #f))
         (st (process-status proc)))
    (close-port proc)
    (values st (if (string? out) out ""))))

(def capability-isolation-and-worker-recycle-test
  (test-suite "test :std/make capability isolation, worker recycle, and bounded expand-sem"

    (test-case "Model 58: direct & transitive C-FFI / global-cap classifier (`test-file-requires-process?`)"
      (let ((tmp (make-temp-dir "ciw-classify")))
        (unwind-protect
          (let ((pure-f (path-expand "pure-test.ss" tmp))
                (ffi-dir-f (path-expand "direct-ffi-test.ss" tmp))
                (csrc-f (path-expand "csrc-test.ss" tmp))
                (shutdown-f (path-expand "shutdown-test.ss" tmp))
                (helper-ffi (path-expand "helper-ffi.ss" tmp))
                (helper-mid (path-expand "helper-mid.ss" tmp))
                (trans-f (path-expand "transitive-ffi-test.ss" tmp))
                (helper-pure (path-expand "helper-pure.ss" tmp))
                (trans-pure-f (path-expand "transitive-pure-test.ss" tmp)))
            (write-text! pure-f "(import :std/test)\n(export pure-test)\n(def pure-test (test-suite \"p\" (test-case \"c\" (check (+ 1 1) => 2))))\n")
            (write-text! ffi-dir-f "(import :std/test :std/ffi)\n(export f-test)\n(def f-test (test-suite \"f\" (begin-ffi (x) (define x 1))))\n")
            (write-text! csrc-f "(import :std/test :my/pkg/csrc/substrate)\n(export c-test)\n(def c-test (test-suite \"c\" (check 1 => 1)))\n")
            (write-text! shutdown-f "(import :std/test)\n(export s-test)\n(def (shutdown-default-pool!) #t)\n(def s-test (test-suite \"s\" (check (shutdown-default-pool!) => #t)))\n")
            ;; Transitive user helper chain: trans-f -> ./helper-mid -> ./helper-ffi (uses :std/foreign)
            (write-text! helper-ffi "(import :std/foreign)\n(export h-ffi)\n(def h-ffi 1)\n")
            (write-text! helper-mid "(import ./helper-ffi)\n(export h-mid)\n(def h-mid h-ffi)\n")
            (write-text! trans-f "(import :std/test ./helper-mid)\n(export t-test)\n(def t-test (test-suite \"t\" (check h-mid => 1)))\n")
            ;; Transitive pure helper chain: trans-pure-f -> ./helper-pure -> pure :std/text/json
            (write-text! helper-pure "(import :std/text/json)\n(export h-pure)\n(def h-pure 42)\n")
            (write-text! trans-pure-f "(import :std/test ./helper-pure)\n(export tp-test)\n(def tp-test (test-suite \"tp\" (check h-pure => 42)))\n")
            (check (test-file-requires-process? pure-f) => #f)
            (check (test-file-requires-fresh-process? pure-f) => #f)
            (check (test-file-requires-process? ffi-dir-f) => #t)
            (check (test-file-requires-fresh-process? ffi-dir-f) => #t)
            (check (test-file-requires-process? csrc-f) => #t)
            (check (test-file-requires-fresh-process? csrc-f) => #t)
            (check (test-file-requires-process? shutdown-f) => #t)
            (check (test-file-requires-fresh-process? shutdown-f) => #t)
            (check (test-file-requires-process? trans-f) => #t)
            (check (test-file-requires-fresh-process? trans-f) => #t)
            (check (test-file-requires-process? trans-pure-f) => #f)
            (check (test-file-requires-fresh-process? trans-pure-f) => #f))
          (rm-rf! tmp))))

    (test-case "Model 58: live `gxtest --no-cache --parallel 2` (NO --isolate) isolates FFI/teardown tests into distinct OS PIDs"
      (let ((tmp (make-temp-dir "ciw-parallel-iso")))
        (unwind-protect
          (let* ((pid-log (path-expand "pids.log" tmp))
                 (t1 (path-expand "a-teardown-test.ss" tmp))
                 (t2 (path-expand "b-teardown-test.ss" tmp))
                 (t3 (path-expand "c-teardown-test.ss" tmp))
                 (mk-test
                  (lambda (name)
                    (string-append
                     "(import :std/test :std/os/pid)\n"
                     "(export " name "-test)\n"
                     "(def *pool-alive* #t)\n"
                     "(def (shutdown-default-pool!) (set! *pool-alive* #f))\n"
                     "(def " name "-test\n"
                     "  (test-suite \"" name "\"\n"
                     "    (test-case \"fresh pid and live pool\"\n"
                     "      (check *pool-alive* => #t)\n"
                     "      (call-with-output-file [path: \"" pid-log "\" append: #t]\n"
                     "        (lambda (p) (display (getpid) p) (newline p)))\n"
                     "      (shutdown-default-pool!)\n"
                     "      (check *pool-alive* => #f))))\n"))))
            (write-text! t1 (mk-test "a"))
            (write-text! t2 (mk-test "b"))
            (write-text! t3 (mk-test "c"))
            (let-values (((st out)
                          (run-cmd! (path-expand "~~bin/gxtest")
                                    ["--no-cache" "--no-daemon" "--parallel" "2" t1 t2 t3]
                                    #f tmp)))
              (check st => 0)
              (let* ((lines (filter (lambda (s) (> (string-length s) 0))
                                    (call-with-input-file pid-log
                                      (lambda (p) (read-all p read-line)))))
                     (uniq (let lp ((xs lines) (acc []))
                             (cond ((null? xs) acc)
                                   ((member (car xs) acc) (lp (cdr xs) acc))
                                   (else (lp (cdr xs) (cons (car xs) acc)))))))
                ;; 3 teardown tests across --parallel 2 MUST have 3 distinct OS PIDs (never reused!)
                (check (length lines) => 3)
                (check (length uniq) => 3))))
          (rm-rf! tmp))))

    (test-case "Model 58: live persistent `--worker-token` self-recycles (`:recycle`) on lingering background thread"
      (let ((tmp (make-temp-dir "ciw-worker-recycle")))
        (unwind-protect
          (let* ((pid-log (path-expand "worker-pids.log" tmp))
                 (t1 (path-expand "a-leaky-test.ss" tmp))
                 (t2 (path-expand "b-clean-test.ss" tmp)))
            ;; Pure Scheme test that intentionally spawns a lingering sleeping thread in `tg`
            (write-text! t1
              (string-append
               "(import :std/test :std/os/pid)\n"
               "(export a-leaky-test)\n"
               "(def a-leaky-test\n"
               "  (test-suite \"leaky\"\n"
               "    (test-case \"leaks background thread\"\n"
               "      (call-with-output-file [path: \"" pid-log "\" append: #t]\n"
               "        (lambda (p) (display (getpid) p) (newline p)))\n"
               "      (thread-start! (make-thread (lambda () (thread-sleep! 60))))\n"
               "      (check 1 => 1))))\n"))
            (write-text! t2
              (string-append
               "(import :std/test :std/os/pid)\n"
               "(export b-clean-test)\n"
               "(def b-clean-test\n"
               "  (test-suite \"clean\"\n"
               "    (test-case \"runs on recycled fresh worker\"\n"
               "      (call-with-output-file [path: \"" pid-log "\" append: #t]\n"
               "        (lambda (p) (display (getpid) p) (newline p)))\n"
               "      (check 2 => 2))))\n"))
            ;; Drive `--worker-token` directly over stdin/stdout to verify exact `:recycle` frame!
            (let* ((proc (open-process
                          [path: (path-expand "~~bin/gxtest")
                           arguments: ["--no-cache" "--no-daemon" "--worker-token" "ciwtok"]
                           directory: tmp
                           stdin-redirection: #t
                           stdout-redirection: #t
                           stderr-redirection: #f])))
              (display (object->string (list 1 t1)) proc)
              (newline proc)
              (force-output proc)
              (let* ((out (read-line proc #f))
                     (st (process-status proc)))
                (close-port proc)
                (check st => 0)
                (check (and (string? out)
                            (let ((needle "GXTEST-DONE:ciwtok:1:0:recycle"))
                              (let ((n (string-length out)) (m (string-length needle)))
                                (let lp ((i 0))
                                  (and (<= (+ i m) n)
                                       (or (string=? (substring out i (+ i m)) needle)
                                           (lp (+ i 1))))))))
                       => #t))))
          (rm-rf! tmp))))

    (test-case "Model 58: `:std/make` bounded `expand-sem` + periodic `(##gc)` is deadlock-free on 20-module DAG"
      (let ((tmp (make-temp-dir "ciw-make-dag")))
        (unwind-protect
          (let* ((srcdir (path-expand "src" tmp))
                 (libdir (path-expand "lib" tmp))
                 (bindir (path-expand "bin" tmp))
                 (n-mods 20))
            (create-directory* srcdir)
            (create-directory* libdir)
            (create-directory* bindir)
            (write-text! (path-expand "gerbil.pkg" srcdir) "(package: ciwdag)\n")
            ;; Build a 20-module dependency DAG (chain + fan-out across 20 > 16 periodic GC stride)
            (let lp ((i 0))
              (when (< i n-mods)
                (let ((fname (path-expand (string-append "m" (number->string i) ".ss") srcdir)))
                  (if (= i 0)
                    (write-text! fname
                      "(export v0)\n(def v0 1)\n")
                    (let ((prev (number->string (- i 1)))
                          (cur  (number->string i)))
                      (write-text! fname
                        (string-append
                         "(import ./m" prev ")\n"
                         "(export v" cur ")\n"
                         "(def v" cur " (+ v" prev " 1))\n")))))
                (lp (+ i 1))))
            ;; Reverse build order intentionally stresses `expand-sem` against dependency wait!
            (let ((specs (let lp ((i (- n-mods 1)) (acc []))
                           (if (< i 0)
                             (reverse acc)
                             (lp (- i 1) (cons (string-append "m" (number->string i)) acc))))))
              ;; Test at parallelize: 2 (strict contention on 20-module reverse chain!)
              (make specs
                    srcdir: srcdir
                    libdir: libdir
                    bindir: bindir
                    optimize: #f
                    static: #f
                    parallelize: 2
                    verbose: #f)
              (check (file-exists? (path-expand "ciwdag/m19.ssi" libdir)) => #t)
              ;; Force full rebuild at parallelize: 8 to exercise multi-core wave & periodic GC
              (make specs
                    srcdir: srcdir
                    libdir: libdir
                    bindir: bindir
                    optimize: #f
                    static: #f
                    force: #t
                    parallelize: 8
                    verbose: #f)
              (check (file-exists? (path-expand "ciwdag/m19.ssi" libdir)) => #t)))
          (rm-rf! tmp))))))
