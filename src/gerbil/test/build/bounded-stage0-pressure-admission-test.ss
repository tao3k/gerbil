;;; -*- Gerbil -*-
;;; Gate 3 semantic test (Model 67: bounded-heap Stage-0 pool & AIMD admission):
;;;   1. Closed-loop AIMD CPU/load & memory-weighted admission governor with
;;;      slot-0 forward-progress floor and exact-once FIFO token conservation.
;;;   2. Process-isolated bounded-heap Stage-0 worker pool (`make-stage0-worker-pool`)
;;;      with hidden macro-generated dependency `need-deps` handoff, live-DAG
;;;      `exe:` linking, clean teardown, and incremental rebuild soundness.

(import :std/test
        :std/make
        (only-in :gerbil/compiler/base
                 current-pressure-probe
                 admission-reset!
                 admission-effective-cap
                 admission-active-slots
                 admission-reserved-mem-mb
                 admission-try-acquire!
                 admission-release!
                 compile-job-est-mem-mb
                 compile-executor-pending-count
                 jobserver-with-root
                 jobserver-with-token
                 jobserver-try-acquire!
                 jobserver-release!))
(export bounded-stage0-pressure-admission-test)

(def (s0test-trim-eol s)
  (let lp ((n (string-length s)))
    (if (and (fx> n 0)
             (let ((c (string-ref s (fx1- n))))
               (or (eqv? c #\newline) (eqv? c #\return))))
      (lp (fx1- n))
      (substring s 0 n))))

(def (s0test-run-bin bin env)
  (let* ((p (open-process [path: bin
                           arguments: []
                           environment: env
                           stdin-redirection: #f
                           stdout-redirection: #t
                           stderr-redirection: #f]))
         (out (unwind-protect
                (let ((ln (read-line p #f)))
                  (if (eof-object? ln) "" ln))
                (begin
                  (with-catch void (lambda () (process-status p)))
                  (with-catch void (lambda () (close-port p)))))))
    (s0test-trim-eol out)))

(def (s0test-write-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (s0test-rm-rf path)
  (when (file-exists? path)
    (if (eq? (file-type path) 'directory)
      (begin
        (for-each (lambda (e) (s0test-rm-rf (path-expand e path)))
                  (directory-files [path: path ignore-hidden: 'dot-and-dot-dot]))
        (delete-directory path))
      (delete-file path))))

(def bounded-stage0-pressure-admission-test
  (test-suite "bounded-heap Stage-0 worker pool & closed-loop AIMD pressure admission"

    (test-case "AIMD multiplicative decrease, additive recovery, memory-weighted rejection, and slot-0 forward progress"
      (let ((cur-sample (vector 1.0 20000 32000)))
        (unwind-protect
          (parameterize ((current-pressure-probe (lambda () cur-sample)))
            (admission-reset!)
            ;; Healthy headroom preserves full configured cap
            (check (admission-effective-cap 8) => 8)

            ;; Severe CPU load spike with healthy RAM trims oversubscription to cpu-load-floor
            ;; (`floor(8*2/3) = 5`), preventing TCP-Vegas self-starvation against external loads.
            (set! cur-sample (vector 999.0 20000 32000))
            (check (admission-effective-cap 8) => 5)
            (check (admission-effective-cap 8) => 5)

            ;; Healthy recovery increases additively (+1 per sample)
            (set! cur-sample (vector 0.5 20000 32000))
            (check (admission-effective-cap 8) => 6)
            (check (admission-effective-cap 8) => 7)

            ;; Severe physical memory pressure (< total/6) contracts multiplicatively all the way to 1
            (set! cur-sample (vector 0.5 1024 32000))
            (check (admission-effective-cap 8) => 3)
            (check (admission-effective-cap 8) => 1)

            ;; Forward-progress floor: even under extreme load + low RAM, slot 0 ALWAYS runs
            (let ((ran0? #f))
              (jobserver-with-root 3
                (lambda ()
                  (jobserver-with-token 0 (lambda () (set! ran0? #t)) 512))
                #t)
              (check ran0? => #t)
              (check (admission-active-slots) => 0)
              (check (admission-reserved-mem-mb) => 0))

            ;; Memory-weighted admission rejects extra heavy job when avail - mem-low would be breached,
            ;; without leaking any FIFO token, while allowing a lighter job that fits!
            ;; total=32000 => mem-low=5333; avail=6500 => mem-budget=1167 MB.
            (admission-reset!)
            (set! cur-sample (vector 0.5 20000 32000))
            (check (admission-effective-cap 4) => 4)
            (set! cur-sample (vector 0.5 6500 32000))
            (jobserver-with-root 3
              (lambda ()
                (let ((t0 (admission-try-acquire! 0 4 900)))
                  (check (vector? t0) => #t)
                  (check (admission-active-slots) => 1)
                  (check (admission-reserved-mem-mb) => 900)
                  ;; Heavy extra job (500 MB: 900 + 500 = 1400 > 1167) MUST be rejected
                  (check (admission-try-acquire! 1 4 500) => #f)
                  ;; Lighter extra job (200 MB: 900 + 200 = 1100 <= 1167) MUST succeed
                  (let ((t1 (admission-try-acquire! 1 4 200)))
                    (check (vector? t1) => #t)
                    (check (admission-active-slots) => 2)
                    (check (admission-reserved-mem-mb) => 1100)
                    (admission-release! t1))
                  (admission-release! t0))
                ;; Exact-once FIFO token conservation: all (3 - 1) = 2 tokens remain intact
                (check (admission-active-slots) => 0)
                (check (admission-reserved-mem-mb) => 0)
                (check (jobserver-try-acquire!) => #t)
                (check (jobserver-try-acquire!) => #t)
                (check (jobserver-try-acquire!) => #f)
                (jobserver-release!)
                (jobserver-release!))
              #t)

            ;; Native memory-weight estimator scales `compile-module-object` higher than `generate-module-c`
            (check (> (compile-job-est-mem-mb '(compile-module-object "big.scm") (* 4 2097152))
                      (compile-job-est-mem-mb '(generate-module-c "big.scm") 2097152))
                   => #t))
          (admission-reset!))))

    (test-case "Process-isolated bounded-heap Stage-0 worker pool with hidden macro dep and live-DAG exe"
      (let* ((tmp-root (or (getenv "TMPDIR" #f) "/tmp"))
             (tmp (create-temporary-directory
                   [path: (path-expand "stage0-pool-test" tmp-root) permissions: #o700]))
             (src (path-expand "src" tmp))
             (gp  (path-expand "gp" tmp))
             (lib (path-expand "lib" tmp))
             (bin (path-expand "bin" tmp))
             (orig-lp (load-path))
             (orig-gp (getenv "GERBIL_PATH" #f))
             (run-env (map (lambda (e) (string-append (car e) "=" (cdr e)))
                           (get-environment-variables))))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* gp)
            (create-directory* lib)
            (create-directory* bin)
            (setenv "GERBIL_PATH" gp)
            ;; Package declares a custom prelude (`pkg-pre`) whose own helper (`pre-helper`)
            ;; explicitly overrides `prelude: :gerbil/core` (the exact `gebril-yuanxu` DAG
            ;; pattern: `core-read-module` + `prune-active-pre-deps-cycles!` must never deadlock!).
            (s0test-write-file (path-expand "gerbil.pkg" src)
              "(package: stage0pkg prelude: :stage0pkg/pkg-pre)\n")
            (s0test-write-file (path-expand "pre-helper.ss" src)
              "prelude: :gerbil/core\n(export helper-tag)\n(def (helper-tag) 0)\n")
            (s0test-write-file (path-expand "pkg-pre.ss" src)
              "prelude: :gerbil/core\n(import :gerbil/core :stage0pkg/pre-helper)\n(export (import: :gerbil/core) (import: :stage0pkg/pre-helper))\n")
            (s0test-write-file (path-expand "base.ss" src)
              "(export base-val)\n(def (base-val) (+ 10 (helper-tag)))\n")
            (s0test-write-file (path-expand "hidden-dep.ss" src)
              "(import :stage0pkg/base)\n(export hidden-val)\n(def (hidden-val) (+ (base-val) 7))\n")
            ;; Macro with optimized `begin-syntax` helper (exercises warm Stage-0 worker
            ;; post-compile `.ss` eviction so compiled `~1.scm` `__0` helpers are always loaded!)
            ;; AND expands into a hidden import of :stage0pkg/hidden-dep not visible in consumer's syntax
            (s0test-write-file (path-expand "mac.ss" src)
              (string-append
               "(export def-hidden-user)\n"
               "(begin-syntax\n"
               "  (def (make-hv-id name (bias 0)) (datum->syntax name 'hidden-val)))\n"
               "(defsyntax (def-hidden-user stx)\n"
               "  (syntax-case stx ()\n"
               "    ((_ name)\n"
               "     (with-syntax ((hv (make-hv-id #'name)))\n"
               "       #'(begin\n"
               "           (import :stage0pkg/hidden-dep)\n"
               "           (def (name) (hv)))))))\n"))
            ;; String relative import ("base.ss") and symbol relative import (./base)
            ;; must both be pre-resolved by `spec-active-import-hints` without triggering
            ;; unnecessary Stage-0 `need-deps` retries!
            (s0test-write-file (path-expand "w1.ss" src)
              "(import \"base.ss\")\n(export w1-val)\n(def (w1-val) (+ (base-val) 1))\n")
            (s0test-write-file (path-expand "w2.ss" src)
              "(import ./base)\n(export w2-val)\n(def (w2-val) (+ (base-val) 2))\n")
            (s0test-write-file (path-expand "consumer.ss" src)
              "(import :stage0pkg/mac)\n(export consumer-val)\n(def-hidden-user consumer-val)\n")
            (s0test-write-file (path-expand "app.ss" src)
              (string-append
               "(import :stage0pkg/consumer :stage0pkg/w1 :stage0pkg/w2)\n"
               "(export main)\n"
               "(def (main . _)\n"
               "  (displayln (+ (consumer-val) (w1-val) (w2-val))))\n"))

            (let ((spec '("consumer" "mac" "hidden-dep" "w1" "w2" "base" "pkg-pre" "pre-helper"
                          (exe: "app" bin: "stage0-app"))))
              (set-load-path! (cons lib orig-lp))
              (check (compile-executor-pending-count) => 0)
              ;; 8 dirty gxc: modules (including pkg-prelude override) + exe: in parallel ->
              ;; engages Process-Isolated Bounded-Heap Stage-0 Worker Pool automatically!
              (make spec
                    srcdir: src libdir: lib bindir: bin
                    prefix: "stage0pkg" optimize: #t static: #t
                    parallelize: 4 verbose: #f)
              (check (compile-executor-pending-count) => 0)
              (let ((stats (stage0-worker-pool-stats)))
                ;; All 8 library modules must have compiled in isolated Stage-0 workers
                ;; with at most the hidden-dep macro module (`consumer`) ever needing retry
                (check (>= (vector-ref stats 0) 8) => #t)
                (check (<= (vector-ref stats 3) 2) => #t))
              (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
              (check (s0test-run-bin (path-expand "stage0-app" bin) run-env) => "40")

              ;; Incremental edit to hidden-dep.ss must propagate cleanly to consumer & exe
              (thread-sleep! 1.1)
              (s0test-write-file (path-expand "hidden-dep.ss" src)
                "(import :stage0pkg/base)\n(export hidden-val)\n(def (hidden-val) (+ (base-val) 17))\n")
              (make spec
                    srcdir: src libdir: lib bindir: bin
                    prefix: "stage0pkg" optimize: #t static: #t
                    parallelize: 4 verbose: #f)
              (check (s0test-run-bin (path-expand "stage0-app" bin) run-env) => "50")))
          (begin
            (if orig-gp
              (setenv "GERBIL_PATH" orig-gp)
              (setenv "GERBIL_PATH"))
            (set-load-path! orig-lp)
            (s0test-rm-rf tmp)))))

    (test-case "Gambit max_heap GC-thrashing circuit breaker fails fast with recoverable Heap overflow"
      (let* ((gsc (or (getenv "GERBIL_GSC" #f)
                      (path-expand "bin/gsc" (getenv "GERBIL_HOME" "."))))
             (t0 (time->seconds (current-time)))
             (p (open-process
                 [path: gsc
                  arguments: ["-:h256M" "-i" "-e"
                              "(with-exception-catcher (lambda (e) (display \"RECOVERABLE_HEAP_OVERFLOW\\n\") (exit 0)) (lambda () (let lp ((n 0) (acc '())) (if (< n 5500000) (lp (+ n 1) (cons n acc)) (length acc)))))"]
                  stdin-redirection: #f
                  stdout-redirection: #t
                  stderr-redirection: #t]))
             (out (read-line p #f))
             (status (process-status p))
             (dt (- (time->seconds (current-time)) t0)))
        (close-port p)
        (check status => 0)
        (check (and (string? out)
                    (integer? (string-contains out "RECOVERABLE_HEAP_OVERFLOW")))
               => #t)
        ;; Must fail fast into recoverable Heap overflow (< 10s), never livelock!
        (check (< dt 10.0) => #t)))))
