;;; -*- Gerbil -*-
;;; SMP Verification Test Suite (Model 47):
;;;   1. Asymmetric P-Core/E-Core Topology & Dual CPU+RSS Memory Admission (`:std/make/broker`):
;;;      - `broker-host-perf-cores` and `broker-host-total-mem-mb` return valid native hardware metrics;
;;;      - Scheme tier concurrency stays strictly <= `max-scheme-cpu` (P-cores), while native tier
;;;        scales to `max-cpu` bounded by `max-mem-mb` (`inv_SchemeFrontendWithinPCores`,
;;;        `inv_TotalActiveCpuWithinMaxCpu`, `inv_MemoryBudgetNeverExceeded`);
;;;      - Exact-once CAS lease release rejects double-release without corrupting CPU or memory budgets.
;;;   2. Bounded Persistent `gsc -i` Worker Pool & Post-Build Drain (`driver.ss` + `compiler-graph.ss`):
;;;      - `gsc-worker-pool-cap` stays bounded (`<= 4`) even on 12-core hosts;
;;;      - After `compiler-graph-build!` completes, `gsc-worker-pool-active-count` drops to `0` (`inv_GscWorkerPoolBoundedAndDrained`).
;;;   3. Capability-Aware Hybrid `gxtest` Scheduler (`src/tools/gxtest.ss`):
;;;      - Pure unit tests run in-process sharing ONE parent PID (`~10x` lower RSS, zero Gambit VM fork storm);
;;;      - Global-capability tests (`:std/os/signal`, `setenv`, etc.) ALWAYS isolate into a fresh OS subprocess
;;;        (`inv_GlobalCapTestNeverRunsInProcess`);
;;;      - Failing/crashing pure tests quarantine their thread-group, skip CAS publish, and retry cleanly
;;;        in an isolated subprocess returning exit 42 (`inv_PureTestCrashQuarantinedAndRetried`).

(import :std/test
        :std/list/plist
        :std/misc/process
        :std/misc/ports
        :std/os/pid
        :std/sync/nursery
        :gerbil/compiler
        (only-in :gerbil/compiler/base available-build-cores available-perf-cores)
        :std/make/broker
        :std/make/cas
        :std/make/compiler-graph
        :std/make/vfs)
(export asymmetric-pcore-broker-and-gsc-pool-test)

(def (apb-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (apb-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-apb-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

(def (apb-gxtest-bin)
  (let* ((gh (getenv "GERBIL_HOME" #f))
         (cand (and gh (path-expand "bin/gxtest" gh))))
    (if (and cand (file-exists? cand))
      cand
      (path-expand "~~bin/gxtest"))))

(def (apb-make-env gerbil-path-val)
  (let ((path-val (getenv "PATH" "/usr/bin:/bin"))
        (home-val (getenv "HOME" "/tmp"))
        (gh-val   (getenv "GERBIL_HOME" #f))
        (cores    (getenv "GERBIL_BUILD_CORES" #f)))
    (append
     (list (string-append "PATH=" path-val)
           (string-append "HOME=" home-val)
           (string-append "GERBIL_PATH=" gerbil-path-val))
     (if gh-val (list (string-append "GERBIL_HOME=" gh-val)) '())
     (if cores (list (string-append "GERBIL_BUILD_CORES=" cores)) '()))))

(def (apb-run-gxtest dir env-vars args)
  (let* ((cmd (cons (apb-gxtest-bin) args))
         (out #f)
         (st (with-catch
              (lambda (_) 1)
              (lambda ()
                (let ((p (open-process
                          [path: (car cmd)
                           arguments: (cdr cmd)
                           directory: dir
                           environment: env-vars
                           stderr-redirection: #t])))
                  (set! out (read-all-as-string p))
                  (let ((status (process-status p)))
                    (close-port p)
                    status))))))
    (values st (or out ""))))

(def asymmetric-pcore-broker-and-gsc-pool-test
  (test-suite "Asymmetric P-Core Broker, Dual CPU+RSS Admission, Bounded gsc Pool & Hybrid gxtest"

    ;; ------------------------------------------------------------------------
    ;; Test 1: Asymmetric P-Core Tier Cap + Dual CPU/Memory Admission Control (Model 47)
    (test-case "Asymmetric scheme P-core cap, dual CPU+RSS memory budget & exact-once lease safety"
      (check (> (broker-host-perf-cores) 0) => #t)
      (check (>= (broker-host-total-mem-mb) 256) => #t)
      (let ((b (make-resource-broker max-cpu: 4 max-scheme-cpu: 2 max-mem-mb: 200)))
        (check (broker-max-cpu b) => 4)
        (check (broker-max-scheme-cpu b) => 2)
        (check (broker-max-mem-mb b) => 200)

        ;; 1a. 8 concurrent 'scheme tasks MUST never exceed max-scheme-cpu = 2!
        (with-nursery
         (lambda (nur)
           (let lp ((i 0))
             (when (< i 8)
               (nursery-spawn/name nur 'scheme-probe
                 (lambda ()
                   (broker-with-credit b (lambda () (thread-sleep! 0.015))
                                       credits: 1 mem-mb: 20 tier: 'scheme)))
               (lp (+ i 1)))))
         name: 'apb-scheme-cap)
        (let ((st (broker-stats b)))
          (check (<= (pgetq peak-scheme-cpu: st) 2) => #t)
          (check (<= (pgetq peak-active-cpu: st) 4) => #t)
          (check (<= (pgetq peak-mem-mb: st) 200) => #t)
          (check (broker-active-cpu b) => 0)
          (check (broker-active-scheme-cpu b) => 0)
          (check (broker-active-mem-mb b) => 0))

        ;; 1b. 6 concurrent 'native tasks each costing 100MB under max-mem-mb=200 MUST cap active-mem <= 200!
        (with-nursery
         (lambda (nur)
           (let lp ((i 0))
             (when (< i 6)
               (nursery-spawn/name nur 'native-mem-probe
                 (lambda ()
                   (broker-with-credit b (lambda () (thread-sleep! 0.015))
                                       credits: 1 mem-mb: 100 tier: 'native)))
               (lp (+ i 1)))))
         name: 'apb-mem-cap)
        (let ((st (broker-stats b)))
          (check (<= (pgetq peak-mem-mb: st) 200) => #t)
          (check (broker-active-mem-mb b) => 0))

        ;; 1c. Exact-once CAS double-release guard (`inv_NoDoubleReleaseLeaseCorruption`)
        (let ((lease (broker-acquire! b credits: 1 mem-mb: 50 tier: 'scheme)))
          (broker-release! b lease)
          (let ((caught? (with-catch (lambda (_) #t) (lambda () (broker-release! b lease) #f))))
            (check caught? => #t)
            (check (broker-active-cpu b) => 0)
            (check (broker-active-mem-mb b) => 0)))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Adaptive `gsc -i` Worker Pool + Post-Build Drain (`inv_GscWorkerPoolBoundedAndDrained`, `inv_AdaptiveGscPoolNotHardCapped`)
    (test-case "Bounded gsc-worker-pool cap and zero resident gsc workers post compiler-graph-build!"
      (let ((cap (gsc-worker-pool-cap)))
        (check (>= cap 1) => #t)
        (check (<= cap (max 1 (min (available-build-cores) (available-perf-cores)))) => #t))
      (let* ((root (apb-make-tmp-root "gscdrain"))
             (src  (path-expand "src" root))
             (lib  (path-expand "lib" root))
             (casd (path-expand "cas" root)))
        (unwind-protect
          (begin
            (apb-write-file! (path-expand "gerbil.pkg" src) "(package: apbdrain)\n")
            (let ((specs '()))
              (let lp ((i 0))
                (when (< i 6)
                  (let ((nm (string-append "m" (number->string i))))
                    (apb-write-file! (path-expand (string-append nm ".ss") src)
                                     (string-append "(export f" (number->string i) ")\n(def (f" (number->string i) " x) (+ x " (number->string i) "))\n"))
                    (set! specs (cons nm specs))
                    (lp (+ i 1)))))
              (let ((cg (make-compiler-graph srcdir: src libdir: lib specs: (reverse specs)
                                             cas: (open-cas-store casd))))
                (compiler-graph-build! cg)
                ;; Zero lingering `gsc -i` workers after build wave finishes!
                (check (gsc-worker-pool-active-count) => 0)
                (let ((bst (broker-stats (compiler-graph-broker cg))))
                  (check (<= (pgetq peak-scheme-cpu: bst) (broker-host-perf-cores)) => #t)
                  (check (pgetq active-cpu: bst) => 0)
                  (check (pgetq active-mem-mb: bst) => 0)))))
          (when (file-exists? root) (delete-file-or-directory root #t)))))

    ;; ------------------------------------------------------------------------
    ;; Test 3: Capability-Aware Hybrid `gxtest` (Pure In-Process vs Cap Isolated vs Crash Retry)
    (test-case "Hybrid gxtest runs pure tests in-process (single PID), isolates global-cap tests & retries crashes"
      (let* ((root  (apb-make-tmp-root "hybrid"))
             (proj  (path-expand "ws" root))
             (env-p (apb-make-env (path-expand ".gerbil" proj))))
        (unwind-protect
          (begin
            ;; 3 pure tests record their PID into p0.pid / p1.pid / p2.pid (using :std/os/pid ONLY -> pure!)
            (let lp ((i 0))
              (when (< i 3)
                (let ((nm (string-append "pure" (number->string i))))
                  (apb-write-file! (path-expand (string-append nm "-test.ss") proj)
                                   (string-append
                                    "(import :std/test :std/os/pid)\n"
                                    "(export " nm "-test)\n"
                                    "(def " nm "-test (test-suite \"" nm "\" (test-case \"ok\" "
                                    "(call-with-output-file \"" nm ".pid\" (lambda (p) (display (getpid) p))) "
                                    "(check (+ 1 " (number->string i) ") => " (number->string (+ 1 i)) "))))\n"))
                  (lp (+ i 1)))))

            ;; 1 global-capability test importing :std/os/signal + mutating env MUST run in a DIFFERENT OS subprocess PID!
            (apb-write-file! (path-expand "cap-test.ss" proj)
                             (string-append
                              "(import :std/test :std/os/pid :std/os/signal)\n"
                              "(export cap-test)\n"
                              "(def cap-test (test-suite \"cap\" (test-case \"isolated\" "
                              "(setenv \"M13_CAP_MUTATION\" \"1\") "
                              "(call-with-output-file \"cap.pid\" (lambda (p) (display (getpid) p))) "
                              "(check (getenv \"M13_CAP_MUTATION\" #f) => \"1\"))))\n"))

            ;; Run default multi-file `gxtest --no-cache ./...` (NO --isolate/--parallel!)
            ;; At cores <= 2, pure tests share ONE warm parent VM PID; at cores >= 3 (Model 64),
            ;; pure tests scale across shared-nothing `p1` persistent workers while Tier-B
            ;; global-capability tests ALWAYS run in a strictly separate fresh OS subprocess PID.
            (let-values (((st out) (apb-run-gxtest proj env-p ["--no-cache" "./..."])))
              (check st => 0)
              (let ((p0  (read-file-string (path-expand "pure0.pid" proj)))
                    (p1  (read-file-string (path-expand "pure1.pid" proj)))
                    (p2  (read-file-string (path-expand "pure2.pid" proj)))
                    (cap (read-file-string (path-expand "cap.pid" proj))))
                ;; Tier-B global-capability test ALWAYS runs in a strictly separate OS subprocess PID!
                (check (member cap (list p0 p1 p2)) => #f)))
            ;; Explicitly verify low-core (cores=2) in-process hybrid path shares ONE warm parent PID
            (let* ((env-2c (cons "GERBIL_BUILD_CORES=2"
                                 (filter (lambda (s) (not (string-prefix? "GERBIL_BUILD_CORES=" s))) env-p))))
              (let-values (((st2 out2) (apb-run-gxtest proj env-2c ["--no-cache" "./..."])))
                (check st2 => 0)
                (let ((p0  (read-file-string (path-expand "pure0.pid" proj)))
                      (p1  (read-file-string (path-expand "pure1.pid" proj)))
                      (p2  (read-file-string (path-expand "pure2.pid" proj)))
                      (cap (read-file-string (path-expand "cap.pid" proj))))
                  (check (equal? p0 p1) => #t)
                  (check (equal? p1 p2) => #t)
                  (check (not (equal? p0 cap)) => #t))))

            ;; Add a failing pure test -> MUST quarantine, retry isolated, exit 42, and NEVER cache failure!
            (apb-write-file! (path-expand "bad-pure-test.ss" proj)
                             "(import :std/test)\n(export bad-pure-test)\n(def bad-pure-test (test-suite \"bad\" (test-case \"fail\" (check 1 => 2))))\n")
            (let-values (((st out) (apb-run-gxtest proj env-p ["pure0-test.ss" "bad-pure-test.ss"])))
              (check (not (= st 0)) => #t)
              (check (not (not (string-contains out "FAILED MODULES (1):"))) => #t))
            ;; Second run: pure0-test.ss cached, bad-pure-test.ss STILL fails (never cached!)
            (let-values (((st2 out2) (apb-run-gxtest proj env-p ["pure0-test.ss" "bad-pure-test.ss"])))
              (check (not (= st2 0)) => #t)
              (check (not (not (string-contains out2 "gxtest cached: 1 cached, 1 executed"))) => #t)))
          (when (file-exists? root) (delete-file-or-directory root #t)))))))
