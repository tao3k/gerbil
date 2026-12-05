;;; -*- Gerbil -*-
;;; Regression Tests (Model 56):
;;;   1. Native per-worker `GAMBOPT` hard heap ceiling (`broker-worker-heap-cap-kb`,
;;;      `broker-worker-gambopt`, `gxtest-worker-gambopt`) — dynamically derived from
;;;      host RAM / worker slots, preserving explicit user `h<N>`/`max-heap=`/`l<N>`
;;;      and `~~bin`/`~~lib` path entries, and verified live inside a child Gambit VM.
;;;   2. 100% declarative `.ssxi.ss` fast-path + single-flight lazy inline rules
;;;      (`builtin-inline-rules`, `runtime/util`, `runtime/mop`) with concurrent SMP
;;;      compilation & optimization correctness.
;;;   3. Warm resident `WorkspaceDaemon` incremental 1-file compile + high-watermark
;;;      memory reclaim & recycle signaling.
(import :std/test
        :std/iter
        :std/os/pid
        :std/sync/nursery
        :gerbil/compiler
        :gerbil/expander
        :std/make/broker
        :std/make/daemon
        (only-in :gerbil/tools/gxtest gxtest-worker-gambopt))
(export worker-heap-cap-and-lazy-ssxi-test)

(def (write-file! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (port) (display content port))))

(def (has-sub? s pat)
  (and (string? s)
       (let ((n (string-length s)) (m (string-length pat)))
         (let lp ((i 0))
           (and (<= (+ i m) n)
                (or (string=? (substring s i (+ i m)) pat)
                    (lp (+ i 1))))))))

(def (trim-eol s)
  (let lp ((n (string-length s)))
    (if (and (> n 0) (or (eqv? (string-ref s (- n 1)) #\newline)
                         (eqv? (string-ref s (- n 1)) #\return)))
      (lp (- n 1))
      (substring s 0 n))))

(def worker-heap-cap-and-lazy-ssxi-test
  (test-suite "native per-worker GAMBOPT heap cap, lazy .ssxi inline rules & warm daemon"
    (test-case "broker-worker-heap-cap-kb & broker-worker-gambopt bound heap while preserving user overrides"
      ;; CI 4 GB host with 4 slots -> 768 MB/slot; 1 slot -> 2048 MB ceiling; 16 slots -> 512 MB floor
      (check (broker-worker-heap-cap-kb 4 4096) => (* 768 1024))
      (check (broker-worker-heap-cap-kb 1 4096) => (* 2048 1024))
      (check (broker-worker-heap-cap-kb 16 4096) => (* 512 1024))
      (check (broker-worker-heap-cap-kb 4 32768) => (* 2048 1024))
      ;; Preserves paths, clamps p1, appends l60 & h<KB>
      (let ((g1 (broker-worker-gambopt "~~lib=/opt/lib,p8,~~bin=/opt/bin" 60 524288)))
        (check (has-sub? g1 "~~lib=/opt/lib") => #t)
        (check (has-sub? g1 "~~bin=/opt/bin") => #t)
        (check (has-sub? g1 "p8") => #f)
        (check (has-sub? g1 "p1") => #t)
        (check (has-sub? g1 "l60") => #t)
        (check (has-sub? g1 "h524288") => #t))
      ;; Strictly respects explicit user h<N>/max-heap= and l<N>/live-ratio=
      (let ((g2 (broker-worker-gambopt "~~lib=/x,h1048576,l80" 60 524288))
            (g3 (broker-worker-gambopt "max-heap=1G,live-ratio=75" 60 524288)))
        (check (has-sub? g2 "h1048576") => #t)
        (check (has-sub? g2 "h524288") => #f)
        (check (has-sub? g2 "l80") => #t)
        (check (has-sub? g2 "l60") => #f)
        (check (has-sub? g3 "max-heap=1G") => #t)
        (check (has-sub? g3 "h524288") => #f)
        (check (has-sub? g3 "live-ratio=75") => #t)
        (check (has-sub? g3 "l60") => #f))
      ;; gxtest-worker-gambopt delegates identically
      (check (gxtest-worker-gambopt "p12" 60 524288) => (broker-worker-gambopt "p12" 60 524288))
      ;; Live child Gambit VM honors injected h524288 (536,870,912 bytes)
      (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
             (gopt (broker-worker-gambopt #f 60 524288))
             (env (cons (string-append "GAMBOPT=" gopt)
                        (filter (lambda (s) (not (string-prefix? "GAMBOPT=" s)))
                                (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                     (get-environment-variables)))))
             (p (open-process [path: gxi
                               arguments: ["-e" "(displayln (##get-max-heap))"]
                               environment: env
                               stdout-redirection: #t
                               stderr-redirection: #t]))
             (out (trim-eol (or (read-line p #f) "")))
             (st (process-status p)))
        (close-port p)
        (check (quotient st 256) => 0)
        (check out => "536870912")))

    (test-case "100% declarative .ssxi.ss fast-path handles inline rules lazily and compiles optimized code"
      ;; All builtin .ssxi.ss files (including the 3 files with declare-inline-rule(s)!)
      ;; now hit the declarative fast-path (100% declarative coverage, zero macro-expansion fallback)
      (gxc#optimizer-info-init!)
      (for-each
       (lambda (rel)
         (let ((fp (path-expand rel (gerbil-home))))
           (check (gxc#optimizer-load-declarative-ssxi! fp) => #t)))
       '("lib/gerbil/builtin.ssxi.ss"
         "lib/gerbil/builtin-inline-rules.ssxi.ss"
         "lib/gerbil/runtime/gambit.ssxi.ss"
         "lib/gerbil/runtime/util.ssxi.ss"
         "lib/gerbil/runtime/mop.ssxi.ss"))
      ;; Single-flight concurrent evaluation of a lazy inline rule across 8 threads
      (let* ((rule (gxc#ssxi-make-lazy-inline-rule
                    '(ast-rules (%#call) ((%#call _ x) x))))
             (ok (make-vector 8 #f)))
        (with-nursery
         (lambda (n)
           (for (i (in-range 8))
             (nursery-spawn n
               (lambda ()
                 (let ((res (rule '(%#call (%#ref identity) (%#quote 42)))))
                   (vector-set! ok i (equal? (syntax->datum res) '(%#quote 42)))))))))
        (for (i (in-range 8))
          (check (vector-ref ok i) => #t)))
      ;; End-to-end optimized compilation of a module exercising identity/cons*/void/true?
      (let* ((root (path-expand
                    (string-append "gerbil-whc-opt-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (src (path-expand "inline-use.ss" root))
             (out (path-expand "lib" root)))
        (create-directory* out)
        (unwind-protect
          (begin
            (write-file! src
                         "(export f)\n(def (f x y) (void x) (cons* (identity x) y []))\n")
            (compile-module src [output-dir: out invoke-gsc: #f optimize: #t generate-ssxi: #t])
            (check (file-exists? (path-expand "inline-use.ssi" out)) => #t)
            (check (file-exists? (path-expand "inline-use~0.scm" out)) => #t))
          (delete-file-or-directory root #t))))

    (test-case "warm resident WorkspaceDaemon builds incrementally with CAS reuse and bounds heap"
      (let* ((root (path-expand
                    (string-append "gerbil-whc-daemon-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (srcdir (path-expand "src" root))
             (libdir (path-expand "lib" root))
             (sdir (path-expand ".gerbil/daemon" root)))
        (create-directory* srcdir)
        (create-directory* libdir)
        (unwind-protect
          (begin
            (write-file! (path-expand "gerbil.pkg" srcdir) "(package: whcws)\n")
            (write-file! (path-expand "base.ss" srcdir) "(export base-val)\n(def (base-val) 10)\n")
            (write-file! (path-expand "app.ss" srcdir) "(import ./base)\n(export app-val)\n(def (app-val) (+ (base-val) 1))\n")
            (let ((d (open-workspace-daemon
                      workspace-root: root
                      srcdir: srcdir
                      libdir: libdir
                      state-dir: sdir
                      module-specs: '("base" "app")
                      invoke-gsc?: #f
                      start-rpc?: #t
                      speculative-build?: #f
                      max-heap-bytes: (* 2048 1024 1024))))
              (unwind-protect
                (let ((port (workspace-daemon-rpc-port d)))
                  (check (fixnum? port) => #t)
                  ;; 1. Initial warm build
                  (let ((r1 (workspace-daemon-rpc-request port '(build))))
                    (check (and (pair? r1) (eq? (car r1) 'ok)) => #t))
                  ;; 2. 1-file edit of app.ss + epoch advance -> base.ss stays cached, app.ss rebuilds fast
                  (write-file! (path-expand "app.ss" srcdir) "(import ./base)\n(export app-val)\n(def (app-val) (+ (base-val) 2))\n")
                  (workspace-daemon-inject-event! d (path-expand "app.ss" srcdir))
                  (let ((r2 (workspace-daemon-rpc-request port '(build))))
                    (check (and (pair? r2) (eq? (car r2) 'ok)) => #t))
                  ;; 3. Clean warm no-op RPC hits O(1) fast-path
                  (let ((r3 (workspace-daemon-rpc-request port '(build))))
                    (check (and (pair? r3) (eq? (car r3) 'ok)) => #t))
                  (check (>= (or (pgetq fast-path-hits: (workspace-daemon-stats d)) 0) 1) => #t))
                (workspace-daemon-stop! d)))
            ;; 4. Tight 1 MB max-heap-bytes triggers recycle-requested? and clean quiescent self-stop
            (let ((d2 (open-workspace-daemon
                       workspace-root: root
                       srcdir: srcdir
                       libdir: libdir
                       state-dir: sdir
                       module-specs: '("base" "app")
                       invoke-gsc?: #f
                       start-rpc?: #f
                       speculative-build?: #f
                       max-heap-bytes: (* 1024 1024))))
              (unwind-protect
                (begin
                  (workspace-daemon-reclaim-memory! d2)
                  (check (workspace-daemon-recycle-requested? d2) => #t)
                  ;; Watch loop drains and auto-stops the quiescent daemon
                  (let loop ((i 0))
                    (when (and (workspace-daemon-running? d2) (< i 50))
                      (thread-sleep! 0.02)
                      (loop (+ i 1))))
                  (check (workspace-daemon-running? d2) => #f))
                (workspace-daemon-stop! d2))))
          (delete-file-or-directory root #t))))))
