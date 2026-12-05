;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; End-to-End Adversarial & SMP Verification Suite:
;;;   :std/make/test-engine (HermeticTestEngine over core build, Model 37)
;;;
;;; Verifies ALL 7 Model 37 invariants & Red-Team controls:
;;;   1. Zero-hardcoding automatic capability classification (direct & transitive OS-global cap -> 'process)
;;;   2. Hermetic subprocess env isolation (ambient non-whitelisted env stripped; whitelisted env bound to key)
;;;   3. Strict pass-only CAS caching (inv_NeverCacheFailure: fail/crash/timeout NEVER cached!)
;;;   4. Declared fixture file & directory invalidation (inv_FixtureAndAbiDigestSound)
;;;   5. Transitive runtime ~0 body invalidation even when CompilerGraph Early-Cuts-Off intermediate module!
;;;   6. Unrelated test 100% CAS hit when sibling module changes!
;;;   7. Pure test Crash Quarantine + orphan thread termination + timeout kill with zero sibling poison!

(import :std/list/plist
        :std/make/cas
        :std/make/broker
        :std/make/compiler-graph
        :std/make/test-engine
        :std/os/pid
        :std/sync/atomic
        :std/test)
(export hermetic-test-engine-cas-test)

(def +hte-seq+ (make-atomic-fxbox 0))

(def (make-temp-dir prefix)
  (let* ((seq (atomic-fxbox-fetch-add! +hte-seq+ 1 (memory-order relaxed)))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-" (number->string seq))
               (getenv "TMPDIR" "/tmp"))))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((ft (file-info-type (file-info path #f))))
      (if (eq? ft 'directory)
        (begin
          (for-each (lambda (f) (rm-rf! (path-expand f path))) (directory-files path))
          (delete-directory path))
        (delete-file path)))))

(def (write-text! path str)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display str p))))

(def (find-res results id)
  (let loop ((rs results))
    (cond
     ((null? rs) #f)
     ((eq? (TestRunResult-id (car rs)) id) (car rs))
     (else (loop (cdr rs))))))

(def hermetic-test-engine-cas-test
  (test-suite ":std/make/test-engine (Hermetic Test Sandbox, Capability Isolation & CAS)"

    (test-case "Model 37: Automatic capability isolation, compiler-graph + test-engine runtime ~0 invalidation, env hermeticity & CAS"
      (let* ((tmp (make-temp-dir "gerbil-hte-real"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "htepkg" (number->string (getpid)))))
        (unwind-protect
          (begin
            (create-directory* src)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            ;; Non-inlinable base.ss so ~0 body edit keeps .ssi/.ssxi stable -> CompilerGraph Early Cutoff on app.ss!
            (write-text! (path-expand "base.ss" src)
                         "(export base-val)\n(def (base-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 2)) acc)))\n")
            (write-text! (path-expand "app.ss" src)
                         "(import ./base)\n(export app-val)\n(def (app-val x) (+ (base-val x) 1))\n")
            (write-text! (path-expand "util.ss" src)
                         "(export util-val)\n(def (util-val x) (* x 3))\n")
            ;; Module that imports OS-global capability :std/os/process
            (write-text! (path-expand "proc-helper.ss" src)
                         "(import :std/os/process)\n(export helper-ok)\n(def (helper-ok) (procedure? start-process!))\n")

            ;; Pure test depending transitively on app -> base
            (write-text! (path-expand "app-test.ss" src)
                         "(import ./app :std/test)\n(export app-test)\n(def app-test (test-suite \"app\" (test-case \"v\" (check (app-val 1) => 12))))\n")
            ;; Independent pure test depending only on util
            (write-text! (path-expand "util-test.ss" src)
                         "(import ./util :std/test)\n(export util-test)\n(def util-test (test-suite \"util\" (test-case \"u\" (check (util-val 4) => 12))))\n")
            ;; Direct OS-global capability test (:std/os/signal) that ALSO asserts ambient secret is stripped!
            (write-text! (path-expand "sig-test.ss" src)
                         "(import :std/os/signal :std/test)\n(export sig-test)\n(def sig-test (test-suite \"sig\" (test-case \"hermetic\" (check (getenv \"M4_AMBIENT_SECRET\" #f) => #f) (check (getenv \"M4_ALLOWED_FLAG\" #f) => \"v1\"))))\n")
            ;; Transitive OS-global capability test (imports ./proc-helper -> :std/os/process)
            (write-text! (path-expand "trans-cap-test.ss" src)
                         "(import ./proc-helper :std/test)\n(export trans-cap-test)\n(def trans-cap-test (test-suite \"tcap\" (test-case \"ok\" (check (helper-ok) => #t))))\n")

            (setenv "M4_AMBIENT_SECRET" "top-secret-do-not-leak")
            (setenv "M4_ALLOWED_FLAG" "v1")
            (unwind-protect
              (let* ((cas (open-cas-store cas-dir))
                     (cg (make-compiler-graph
                          srcdir: src libdir: lib
                          specs: '("base" "app" "util" "proc-helper")
                          optimize: #t invoke-gsc?: #t cas: cas))
                     (specs
                      (list
                       (make-test-spec 'app-test file: "app-test.ss" srcdir: src)
                       (make-test-spec 'util-test file: "util-test.ss" srcdir: src)
                       (make-test-spec 'sig-test file: "sig-test.ss" srcdir: src
                                       env-allowlist: '("M4_ALLOWED_FLAG"))
                       ;; Hint isolation: 'pure, but transitive :std/os/process MUST force 'process!
                       (make-test-spec 'trans-cap-test file: "trans-cap-test.ss" srcdir: src
                                       isolation: 'pure)))
                     (eng (make-hermetic-test-engine specs: specs compiler-graph: cg)))

                ;; 1. Verify zero-hardcoding automatic isolation classification!
                (check (pgetq isolation: (hermetic-test-classify eng 'app-test)) => 'pure)
                (check (pgetq isolation: (hermetic-test-classify eng 'util-test)) => 'pure)
                (check (pgetq isolation: (hermetic-test-classify eng 'sig-test)) => 'process)
                (check (pgetq isolation: (hermetic-test-classify eng 'trans-cap-test)) => 'process)

                ;; 2. Cold run: all 4 pass; sig-test & trans-cap-test ran in isolated subprocesses!
                (let ((r1 (hermetic-test-run! eng)))
                  (check (length r1) => 4)
                  (check (TestRunResult-verdict (find-res r1 'app-test)) => 'pass)
                  (check (TestRunResult-isolation-used (find-res r1 'app-test)) => 'pure)
                  (check (TestRunResult-cas-hit? (find-res r1 'app-test)) => #f)
                  (check (TestRunResult-verdict (find-res r1 'util-test)) => 'pass)
                  (check (TestRunResult-verdict (find-res r1 'sig-test)) => 'pass)
                  (check (TestRunResult-isolation-used (find-res r1 'sig-test)) => 'process)
                  (check (TestRunResult-verdict (find-res r1 'trans-cap-test)) => 'pass)
                  (check (TestRunResult-isolation-used (find-res r1 'trans-cap-test)) => 'process)
                  (check (pgetq physical-running: (pgetq broker: (hermetic-test-stats eng))) => 0))

                ;; 3. Brand-new HermeticTestEngine with same CAS -> 4/4 CAS HITS (0 executions!)
                (let* ((eng2 (make-hermetic-test-engine specs: specs compiler-graph: cg))
                       (r2 (hermetic-test-run! eng2)))
                  (check (andmap TestRunResult-cas-hit? r2) => #t)
                  (check (pgetq pure-runs: (hermetic-test-stats eng2)) => 0)
                  (check (pgetq process-runs: (hermetic-test-stats eng2)) => 0))

                ;; 4. Runtime ~0 body-only edit to base.ss (+ acc 2 -> + acc 10):
                ;;    CompilerGraph Early Cuts Off app.ss, BUT app-test MUST RE-RUN & FAIL (not stale CAS hit!),
                ;;    while unrelated util-test MUST skip execution (Memo hit on eng & CAS hit on fresh eng3)!
                (let ((c-before (pgetq compiled: (compiler-graph-stats cg)))
                      (p-before (pgetq pure-runs: (hermetic-test-stats eng))))
                  (write-text! (path-expand "base.ss" src)
                               "(export base-val)\n(def (base-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 10)) acc)))\n")
                  (hermetic-test-advance-epoch! eng (list (path-expand "base.ss" src)))
                  (let ((r3 (hermetic-test-run! eng '(app-test util-test))))
                    ;; Only base.ss recompiled in compiler-graph (app.ss Early Cut Off!)
                    (check (- (pgetq compiled: (compiler-graph-stats cg)) c-before) => 1)
                    ;; ONLY 1 pure test re-executed (app-test); util-test was completely skipped!
                    (check (- (pgetq pure-runs: (hermetic-test-stats eng)) p-before) => 1)
                    ;; app-test re-ran (CAS miss) and caught the broken runtime value (52 != 12)!
                    (check (TestRunResult-cas-hit? (find-res r3 'app-test)) => #f)
                    (check (TestRunResult-verdict (find-res r3 'app-test)) => 'fail)
                    (check (TestRunResult-verdict (find-res r3 'util-test)) => 'pass))
                  ;; Fresh HermeticTestEngine with same CAS -> util-test hits CAS 100%, app-test misses & fails!
                  (let* ((eng3 (make-hermetic-test-engine specs: specs compiler-graph: cg))
                         (r3b (hermetic-test-run! eng3 '(app-test util-test))))
                    (check (TestRunResult-cas-hit? (find-res r3b 'util-test)) => #t)
                    (check (TestRunResult-verdict (find-res r3b 'util-test)) => 'pass)
                    (check (TestRunResult-cas-hit? (find-res r3b 'app-test)) => #f)
                    (check (TestRunResult-verdict (find-res r3b 'app-test)) => 'fail)))

                ;; 5. Whitelisted env change (M4_ALLOWED_FLAG v1 -> v2) invalidates sig-test CAS!
                (setenv "M4_ALLOWED_FLAG" "v2")
                (hermetic-test-advance-epoch! eng #f)
                (let ((r4 (hermetic-test-run! eng '(sig-test))))
                  (check (TestRunResult-cas-hit? (find-res r4 'sig-test)) => #f)
                  (check (TestRunResult-verdict (find-res r4 'sig-test)) => 'fail)))
              (begin
                (setenv "M4_AMBIENT_SECRET")
                (setenv "M4_ALLOWED_FLAG"))))
          (rm-rf! tmp))))

    (test-case "Model 37: Strict Pass-Only CAS, Fixture Directory Digest, & Crash Quarantine with Orphan Kill"
      (let* ((tmp (make-temp-dir "gerbil-hte-quarantine"))
             (fix-dir (path-expand "fixtures" tmp))
             (fix-file (path-expand "data.txt" fix-dir))
             (cas (open-cas-store (path-expand "cas" tmp)))
             (should-pass? (box #f))
             (flaky-runs (make-atomic-fxbox 0))
             (orphan-ticks (make-atomic-fxbox 0)))
        (unwind-protect
          (begin
            (write-text! fix-file "expected-v1")
            (let* ((specs
                    (list
                     ;; 1. Initially failing test (must NEVER be cached in CAS!)
                     (make-test-spec 'flaky-test
                                     thunk: (lambda ()
                                              (atomic-fxbox-fetch-add! flaky-runs 1 (memory-order relaxed))
                                              (unbox should-pass?)))
                     ;; 2. Fixture-dependent test (reads fixtures/data.txt)
                     (make-test-spec 'fixture-test
                                     fixtures: (list fix-dir)
                                     thunk: (lambda ()
                                              (string=? (read-file-string fix-file) "expected-v1")))
                     ;; 3. Crashing test that leaks an infinite background orphan thread!
                     (make-test-spec 'crash-orphan-test
                                     thunk: (lambda ()
                                              (thread-start!
                                               (make-thread
                                                (lambda ()
                                                  (let loop ()
                                                    (atomic-fxbox-fetch-add! orphan-ticks 1 (memory-order relaxed))
                                                    (thread-sleep! 0.005)
                                                    (loop)))))
                                              (thread-sleep! 0.02)
                                              (error "simulated fatal crash in pure test")))
                     ;; 4. Timeout test (must be killed and quarantined!)
                     (make-test-spec 'timeout-test
                                     timeout: 0.08
                                     thunk: (lambda ()
                                              (thread-sleep! 5.0)
                                              #t))
                     ;; 5. Clean sibling pure test (must NOT be poisoned by crash/timeout!)
                     (make-test-spec 'clean-sibling
                                     thunk: (lambda () #t))))
                   (eng (make-hermetic-test-engine specs: specs srcdir: tmp cas: cas)))

              ;; Run 1: flaky fails, fixture passes, crash-orphan crashes & quarantines, timeout times out, sibling passes
              (let ((r1 (hermetic-test-run! eng)))
                (check (TestRunResult-verdict (find-res r1 'flaky-test)) => 'fail)
                (check (TestRunResult-verdict (find-res r1 'fixture-test)) => 'pass)
                (check (TestRunResult-verdict (find-res r1 'crash-orphan-test)) => 'crash)
                (check (TestRunResult-quarantined? (find-res r1 'crash-orphan-test)) => #t)
                (check (TestRunResult-verdict (find-res r1 'timeout-test)) => 'timeout)
                (check (TestRunResult-quarantined? (find-res r1 'timeout-test)) => #t)
                (check (TestRunResult-verdict (find-res r1 'clean-sibling)) => 'pass)
                (check (fx>= (pgetq quarantined: (hermetic-test-stats eng)) 2) => #t))

              ;; Verify orphan thread was ACTUALLY killed by thread-group quarantine!
              (let ((t-before (atomic-fxbox-ref orphan-ticks (memory-order acquire))))
                (thread-sleep! 0.04)
                (let ((t-after (atomic-fxbox-ref orphan-ticks (memory-order acquire))))
                  (check t-after => t-before)))

              ;; Run 2: fix flaky-test -> MUST NOT replay stale 'fail; MUST re-run & pass!
              ;; Meanwhile clean-sibling stays skipped in Memo (0 extra runs) & hits CAS on fresh engine!
              (set-box! should-pass? #t)
              (let* ((pr-before (pgetq pure-runs: (hermetic-test-stats eng)))
                     (r2 (hermetic-test-run! eng '(flaky-test clean-sibling))))
                (check (TestRunResult-verdict (find-res r2 'flaky-test)) => 'pass)
                (check (TestRunResult-cas-hit? (find-res r2 'flaky-test)) => #f)
                (check (atomic-fxbox-ref flaky-runs (memory-order acquire)) => 2)
                ;; Only flaky-test executed; clean-sibling was skipped via Memo!
                (check (- (pgetq pure-runs: (hermetic-test-stats eng)) pr-before) => 1)
                (check (TestRunResult-verdict (find-res r2 'clean-sibling)) => 'pass))

              ;; Run 3: fresh engine with same CAS -> BOTH flaky-test and clean-sibling hit CAS!
              (let* ((eng-cas (make-hermetic-test-engine specs: specs srcdir: tmp cas: cas))
                     (r3 (hermetic-test-run! eng-cas '(flaky-test clean-sibling))))
                (check (TestRunResult-cas-hit? (find-res r3 'flaky-test)) => #t)
                (check (TestRunResult-cas-hit? (find-res r3 'clean-sibling)) => #t)
                (check (atomic-fxbox-ref flaky-runs (memory-order acquire)) => 2))

              ;; Run 4: mutate fixture file inside declared fixture dir -> MUST invalidate fixture-test CAS!
              (write-text! fix-file "mutated-v2")
              (hermetic-test-advance-epoch! eng (list fix-file))
              (let ((r4 (hermetic-test-run! eng '(fixture-test))))
                (check (TestRunResult-cas-hit? (find-res r4 'fixture-test)) => #f)
                (check (TestRunResult-verdict (find-res r4 'fixture-test)) => 'fail))))
          (rm-rf! tmp))))))
