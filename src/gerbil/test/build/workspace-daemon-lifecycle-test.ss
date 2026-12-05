;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; End-to-End Adversarial & SMP Verification Suite:
;;;   :std/make/daemon (WorkspaceDaemon over core build, Model 38)
;;;
;;; Verifies ALL 5 Model 38 invariants against real POSIX flock(2), native kqueue(2)
;;; EVFILT_VNODE / inotify, broker physical process drain, and TCP loopback RPC:
;;;   1. inv_SingleDaemonOwnerLock: Second daemon on same workspace raises DaemonLockError
;;;      (and succeeds cleanly AFTER first daemon calls workspace-daemon-stop!)
;;;   2. Native kqueue EVFILT_VNODE live edit detection + event coalescing -> CompilerGraph Early Cutoff
;;;      + test-engine affected-only test re-run inside warm daemon
;;;   3. inv_OverflowTriggersFullRescan: Overflow flag triggers atomic full-stat rescan &
;;;      picks up un-notified edits to arbitrary files
;;;   4. inv_EpochMonotonicNoStaleEventRegression: Late pre-rescan queued event with
;;;      event-epoch < current-epoch is dropped and never regresses VFS
;;;   5. inv_OldEpochDrainedBeforeNewPublish & inv_ClientDisconnectReapsChildren:
;;;      Client disconnect / active-epoch cancel kills running test/subprocess and drains
;;;      `broker-physical-running == 0` cleanly before next epoch runs!

(import :std/build-script
        :std/list/plist
        :std/make/broker
        :std/make/compiler-graph
        :std/make/test-engine
        :std/make/daemon
        :std/os/pid
        :std/sync/atomic
        :std/test)
(export workspace-daemon-lifecycle-test)

(def +wd-seq+ (make-atomic-fxbox 0))

(def (make-temp-dir prefix)
  (let* ((seq (atomic-fxbox-fetch-add! +wd-seq+ 1 (memory-order relaxed)))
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
          (for-each (lambda (f) (rm-rf! (path-expand f path)))
                    (directory-files (list path: path ignore-hidden: 'dot-and-dot-dot)))
          (delete-directory path))
        (delete-file path)))))

(def (write-text! path str)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display str p))))

(def (find-test-res results id)
  (let loop ((rs results))
    (cond
     ((null? rs) #f)
     ((eq? (TestRunResult-id (car rs)) id) (car rs))
     (else (loop (cdr rs))))))

(def workspace-daemon-lifecycle-test
  (test-suite ":std/make/daemon (Single-Owner Warm Build+Test Workspace Daemon)"

    (test-case "Model 38: Exclusive flock split-brain prevention, kqueue watch coalescing, overflow full-rescan, stale-event drop & warm RPC"
      (let* ((tmp (make-temp-dir "gerbil-wd-daemon"))
             (src (path-expand "src" tmp))
             (pkg (string-append "wdpkg" (number->string (getpid)))))
        (unwind-protect
          (begin
            (create-directory* src)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand "core.ss" src)
                         "(export core-val)\n(def (core-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 2)) acc)))\n")
            (write-text! (path-expand "app.ss" src)
                         "(import ./core)\n(export app-val)\n(def (app-val x) (+ (core-val x) 1))\n")
            (write-text! (path-expand "util.ss" src)
                         "(export util-val)\n(def (util-val x) (* x 4))\n")
            (write-text! (path-expand "app-test.ss" src)
                         "(import ./app :std/test)\n(export app-test)\n(def app-test (test-suite \"app\" (test-case \"v\" (check (app-val 1) => 12))))\n")
            (write-text! (path-expand "util-test.ss" src)
                         "(import ./util :std/test)\n(export util-test)\n(def util-test (test-suite \"util\" (test-case \"u\" (check (util-val 3) => 12))))\n")

            (let ((d (open-workspace-daemon
                      workspace-root: tmp
                      srcdir: src
                      module-specs: '("core" "app" "util")
                      test-specs: (list (make-test-spec 'app-test file: "app-test.ss" srcdir: src)
                                        (make-test-spec 'util-test file: "util-test.ss" srcdir: src))
                      optimize: #t
                      invoke-gsc?: #t
                      start-rpc?: #t)))
              (unwind-protect
                (begin
                  ;; 1. Single-owner flock(2) LOCK_EX rejects split-brain second daemon!
                  (check-exception
                   (open-workspace-daemon workspace-root: tmp srcdir: src)
                   DaemonLockError?)

                  ;; 2. Cold build+test inside warm daemon
                  (let* ((bt1 (workspace-daemon-build-and-test! d))
                         (tr1 (pgetq test: bt1)))
                    (check (length (pgetq build: bt1)) => 3)
                    (check (TestRunResult-verdict (find-test-res tr1 'app-test)) => 'pass)
                    (check (TestRunResult-verdict (find-test-res tr1 'util-test)) => 'pass))

                  ;; 3. Loopback TCP RPC ping + warm 0-edit build-and-test!
                  (let ((port (workspace-daemon-rpc-port d)))
                    (check (integer? port) => #t)
                    (let ((pong (workspace-daemon-rpc-request port '(ping))))
                      (check (car pong) => 'pong))
                    (let ((rpc-bt (workspace-daemon-rpc-request port '(build-and-test))))
                      (check (car rpc-bt) => 'ok)
                      (check (pgetq build: (cdr rpc-bt)) => 3)))

                  ;; 4. Live filesystem edit + native kqueue EVFILT_VNODE detection + event coalescing!
                  ;;    Burst-write core.ss twice + inject duplicate events -> coalesces into 1 epoch bump;
                  ;;    CompilerGraph Early Cuts Off app.ss, test-engine re-runs app-test (fails: 52 != 12), util-test stays pass!
                  (let ((comp-before (pgetq compiled: (compiler-graph-stats (workspace-daemon-compiler-graph d))))
                        (ep-before (workspace-daemon-epoch d)))
                    (write-text! (path-expand "core.ss" src)
                                 "(export core-val)\n(def (core-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 5)) acc)))\n")
                    (write-text! (path-expand "core.ss" src)
                                 "(export core-val)\n(def (core-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 10)) acc)))\n")
                    ;; Inject 5 duplicate events for core.ss to verify coalescing telemetry
                    (for-each (lambda (_) (workspace-daemon-inject-event! d (path-expand "core.ss" src)))
                              '(1 2 3 4 5))
                    (let ((poll-info (workspace-daemon-poll-watch! d)))
                      (check (fx> (pgetq epoch: poll-info) ep-before) => #t)
                      (check (fx>= (pgetq coalesced-events: (workspace-daemon-stats d)) 4) => #t))
                    (let* ((bt2 (workspace-daemon-build-and-test! d))
                           (tr2 (pgetq test: bt2)))
                      ;; Only core.ss recompiled (app.ss Early Cut Off!)
                      (check (- (pgetq compiled: (compiler-graph-stats (workspace-daemon-compiler-graph d)))
                                comp-before) => 1)
                      (check (TestRunResult-verdict (find-test-res tr2 'app-test)) => 'fail)
                      (check (TestRunResult-verdict (find-test-res tr2 'util-test)) => 'pass)))

                  ;; 5. Overflow full-stat rescan recovery (inv_OverflowTriggersFullRescan):
                  ;;    Edit core.ss back to +2 AND trigger explicit overflow -> full rescan recovers!
                  (let ((ep-pre-ov (workspace-daemon-epoch d)))
                    (write-text! (path-expand "core.ss" src)
                                 "(export core-val)\n(def (core-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 2)) acc)))\n")
                    (workspace-daemon-inject-overflow! d)
                    (let ((ov-info (workspace-daemon-poll-watch! d)))
                      (check (pgetq full-rescan?: ov-info) => #t)
                      (check (fx> (pgetq epoch: ov-info) ep-pre-ov) => #t)
                      (check (fx>= (pgetq full-rescans: (workspace-daemon-stats d)) 1) => #t))
                    ;; 6. Late stale pre-rescan event (event-epoch < current-epoch) MUST be dropped!
                    ;;    (inv_EpochMonotonicNoStaleEventRegression)
                    (let ((ep-after-ov (workspace-daemon-epoch d)))
                      (workspace-daemon-inject-event! d (path-expand "core.ss" src) 1)
                      (let ((st-info (workspace-daemon-poll-watch! d)))
                        (check (pgetq epoch: st-info) => ep-after-ov)
                        (check (pgetq stale-dropped: st-info) => 1)
                        (check (fx>= (pgetq stale-events-dropped: (workspace-daemon-stats d)) 1) => #t)))
                    ;; Build+test now passes again cleanly!
                    (let* ((bt3 (workspace-daemon-build-and-test! d))
                           (tr3 (pgetq test: bt3)))
                      (check (TestRunResult-verdict (find-test-res tr3 'app-test)) => 'pass)
                      (check (TestRunResult-verdict (find-test-res tr3 'util-test)) => 'pass))))
                (workspace-daemon-stop! d)))

            ;; 7. After primary daemon stops, flock is released and a new daemon acquires cleanly!
            (let ((d2 (open-workspace-daemon workspace-root: tmp srcdir: src)))
              (unwind-protect
                (check (workspace-daemon-running? d2) => #t)
                (workspace-daemon-stop! d2))))
          (rm-rf! tmp))))

    (test-case "Model 38: Active-epoch cancel & client disconnect reaps children (physical-running == 0)"
      (let* ((tmp (make-temp-dir "gerbil-wd-cancel"))
             (src (path-expand "src" tmp))
             (started (make-atomic-fxbox 0))
             (slow-spec (make-test-spec 'slow-test
                                        timeout: 30.0
                                        thunk: (lambda ()
                                                 (atomic-fxbox-set! started 1 (memory-order release))
                                                 (thread-sleep! 10.0)
                                                 #t)))
             (fast-spec (make-test-spec 'fast-test thunk: (lambda () #t))))
        (unwind-protect
          (begin
            (create-directory* src)
            (let ((d (open-workspace-daemon
                      workspace-root: tmp
                      srcdir: src
                      test-specs: (list slow-spec fast-spec)
                      start-rpc?: #t)))
              (unwind-protect
                (let ((port (workspace-daemon-rpc-port d)))
                  ;; Connect a client, send slow test request, wait until active, then abruptly disconnect!
                  (let ((conn (open-tcp-client (list server-address: "127.0.0.1" port-number: port))))
                    (write '(test slow-test) conn)
                    (newline conn)
                    (force-output conn)
                    ;; Wait for slow-test to start inside daemon
                    (let loop ((i 0))
                      (when (and (fx= (atomic-fxbox-ref started (memory-order acquire)) 0) (fx< i 200))
                        (thread-sleep! 0.01)
                        (loop (fx+ i 1))))
                    (check (atomic-fxbox-ref started (memory-order acquire)) => 1)
                    ;; Abrupt client disconnect -> daemon disconnect monitor cancels & drains epoch!
                    (close-port conn))
                  ;; Subsequent fast-test request MUST succeed cleanly with zero leaked physical procs!
                  (let ((res (workspace-daemon-rpc-request port '(test fast-test))))
                    (check (car res) => 'ok)
                    (check (pgetq physical-running: (pgetq broker: (workspace-daemon-stats d))) => 0)
                    (check (fx>= (pgetq cancels: (workspace-daemon-stats d)) 1) => #t)))
                (workspace-daemon-stop! d))))
          (rm-rf! tmp))))

    (test-case "Downstream defbuild-script native integration: meta, compile --cas, test auto-discovery & CAS hit"
      (let* ((tmp (make-temp-dir "gerbil-wd-build-script"))
             (src (path-expand "pkg" tmp))
             (lib (path-expand "lib" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "bspkg" (number->string (getpid))))
             (build-file (path-expand "build.ss" src)))
        (unwind-protect
          (begin
            (create-directory* src)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand "math.ss" src)
                         "(export sq)\n(def (sq x) (* x x))\n")
            (write-text! (path-expand "math-test.ss" src)
                         "(import ./math :std/test)\n(export math-test)\n(def math-test (test-suite \"m\" (test-case \"sq\" (check (sq 7) => 49))))\n")
            (write-text! build-file "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"math\"))\n")

            ;; 1. ./build.ss meta advertises all unified commands
            (let ((meta-str (with-output-to-string
                              (lambda () (build-main '("meta") '("math") '() build-file)))))
              (check (call-with-input-string meta-str read)
                     => '("spec" "compile" "clean" "test" "daemon" "watch" "cas")))

            ;; 2. ./build.ss compile --cas --cas-dir <cas> builds via compiler-graph CompilerGraph into lib!
            (build-main (list "compile" "--cas" "--cas-dir" cas-dir)
                        '("math")
                        (list libdir: lib)
                        build-file)
            (check (file-exists? (path-expand (string-append pkg "/math.ssi") lib)) => #t)
            (check (file-exists? (path-expand (string-append pkg "/math~0.o1") lib)) => #t)

            ;; 3. ./build.ss test auto-discovers math-test.ss, runs via test-engine, and caches pass in CAS!
            (let* ((res1 (with-output-to-string
                           (lambda ()
                             (build-main (list "test" "--cas-dir" cas-dir)
                                         '("math")
                                         (list libdir: lib)
                                         build-file))))
                   (res2 (with-output-to-string
                           (lambda ()
                             (build-main (list "test" "--cas-dir" cas-dir)
                                         '("math")
                                         (list libdir: lib)
                                         build-file)))))
              (check (and (string-contains res1 "OK (1 tests: 1 passed, 0 failed, 0 cached") #t) => #t)
              (check (and (string-contains res2 "OK (1 tests: 1 passed, 0 failed, 1 cached") #t) => #t))

            ;; 4. Transparent Auto-Attach + Speculative Watch Pre-Warming + Idle TTL Auto-Stop!
            (let ((d (open-workspace-daemon
                      workspace-root: src
                      srcdir: src
                      libdir: lib
                      module-specs: '("math")
                      test-specs: (list (make-test-spec 'math-test file: "math-test.ss" srcdir: src))
                      start-rpc?: #t
                      speculative-build?: #t
                      debounce-sec: 0.02
                      idle-timeout: 120.0)))
              (unwind-protect
                (begin
                  ;; ./build.ss compile --cas and ./build.ss test transparently auto-attach to daemon!
                  (let ((out-c (with-output-to-string
                                 (lambda () (build-main '("compile" "--cas") '("math") (list libdir: lib) build-file))))
                        (out-t (with-output-to-string
                                 (lambda () (build-main '("test") '("math") (list libdir: lib) build-file)))))
                    (check (and (string-contains out-c "[daemon] built 1 module(s)") #t) => #t)
                    (check (and (string-contains out-t "[daemon] OK (1 tests: 1 passed, 0 failed") #t) => #t))
                  ;; Speculative pre-warming: edit math.ss -> background watcher automatically rebuilds!
                  (let ((sb-before (pgetq speculative-builds: (workspace-daemon-stats d))))
                    (write-text! (path-expand "math.ss" src)
                                 "(export sq)\n(def (sq x) (+ (* x x) 0))\n")
                    (let loop ((i 0))
                      (when (and (fx<= (pgetq speculative-builds: (workspace-daemon-stats d)) sb-before)
                                 (fx< i 200))
                        (thread-sleep! 0.025)
                        (loop (fx+ i 1))))
                    (check (fx> (pgetq speculative-builds: (workspace-daemon-stats d)) sb-before) => #t)))
                (workspace-daemon-stop! d)))

            ;; 5. Idle TTL auto-shutdown: daemon with idle-timeout: 0.12s stops itself & releases flock!
            (let ((d-ttl (open-workspace-daemon
                          workspace-root: src
                          srcdir: src
                          idle-timeout: 0.12)))
              (let loop ((i 0))
                (when (and (workspace-daemon-running? d-ttl) (fx< i 80))
                  (thread-sleep! 0.02)
                  (loop (fx+ i 1))))
              (check (workspace-daemon-running? d-ttl) => #f))

            ;; 6. 4-Layer Memory Control: post-epoch GC reclaim (0 GC on warm No-Op!) +
            ;;    high-watermark self-healing recycle with 100% durable CAS continuity!
            (let ((d-mem (open-workspace-daemon
                          workspace-root: src
                          srcdir: src
                          libdir: lib
                          module-specs: '("math")
                          start-rpc?: #t
                          max-heap-bytes: 1024)))
              ;; Force a real compile (fresh edit) -> triggers post-epoch reclaim -> exceeds 1KB watermark!
              (write-text! (path-expand "math.ss" src)
                           "(export sq)\n(def (sq x) (+ (* x x) 1))\n")
              (let ((res (workspace-daemon-build! d-mem)))
                (check (length res) => 1)
                (check (pgetq gc-reclaims: (workspace-daemon-stats d-mem)) => 1)
                (check (workspace-daemon-recycle-requested? d-mem) => #t))
              ;; Wait for quiescent self-recycle to stop d-mem & release flock + endpoint
              (let loop ((i 0))
                (when (and (workspace-daemon-running? d-mem) (fx< i 100))
                  (thread-sleep! 0.02)
                  (loop (fx+ i 1))))
              (check (workspace-daemon-running? d-mem) => #f)
              ;; Fresh replacement daemon immediately acquires flock & gets 100% CAS hit (0 recompiles)
              ;; AND 0-edit warm No-Op triggers ZERO extra GC reclaims!
              (let ((d-next (open-workspace-daemon
                             workspace-root: src
                             srcdir: src
                             libdir: lib
                             module-specs: '("math")
                             max-heap-bytes: (* 512 1024 1024))))
                (unwind-protect
                  (let* ((r1 (workspace-daemon-build! d-next))
                         (gc1 (pgetq gc-reclaims: (workspace-daemon-stats d-next)))
                         (r2 (workspace-daemon-build! d-next))
                         (gc2 (pgetq gc-reclaims: (workspace-daemon-stats d-next))))
                    (check (ModuleBuildResult-cas-hit? (car r1)) => #t)
                    (check (pgetq compiled: (compiler-graph-stats (workspace-daemon-compiler-graph d-next))) => 0)
                    (check gc1 => 0)
                    (check gc2 => 0)
                    (check (workspace-daemon-recycle-requested? d-next) => #f))
                  (workspace-daemon-stop! d-next)))))
          (rm-rf! tmp))))))
