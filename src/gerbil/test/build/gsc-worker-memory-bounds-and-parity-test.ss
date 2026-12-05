;;; -*- Gerbil -*-
;;; Regression Tests (Model 57):
;;;   1. Single-source canonical `available-host-mem-mb`, `worker-heap-cap-kb`,
;;;      `worker-gambopt`, and `env-with-worker-gambopt` in `:gerbil/compiler/base`
;;;      (using PATH-resolved `sysctl`, delegated by `:std/make/broker`).
;;;   2. Persistent `gsc -i` worker native `GAMBOPT` hard heap ceiling + post-GC
;;;      live-heap high-watermark self-recycle (`gsc-worker-pool-recycle-count`).
;;;   3. Full-workspace `WorkspaceDaemon` executable (`exe:`) build parity,
;;;      O(1) clean NO-OP fast-path, and atomic exe invalidation on source edit.
(import :std/test
        :std/os/pid
        :gerbil/compiler
        :gerbil/compiler/base
        :std/make/broker
        :std/make/daemon)
(export gsc-worker-memory-bounds-and-parity-test)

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

(def (run-bin-stdout bin-path)
  (let* ((p (open-process [path: bin-path
                           arguments: '()
                           stdout-redirection: #t
                           stderr-redirection: #t]))
         (out (trim-eol (or (read-line p #f) "")))
         (st (process-status p)))
    (close-port p)
    (unless (= (quotient st 256) 0)
      (error "binary exited non-zero" bin-path st out))
    out))

(def gsc-worker-memory-bounds-and-parity-test
  (test-suite "single-source gsc worker memory bounds, self-recycle & daemon exe parity"
    (test-case "single-source compiler/base worker memory helpers delegate cleanly to broker"
      (check (>= (available-host-mem-mb) 256) => #t)
      (check (broker-host-total-mem-mb) => (available-host-mem-mb))
      (check (broker-worker-heap-cap-kb 4 4096) => (worker-heap-cap-kb 4 4096))
      (check (broker-worker-gambopt "~~lib=/opt,p8" 60 524288)
             => (worker-gambopt "~~lib=/opt,p8" 60 524288))
      ;; env-with-worker-gambopt injects default cap while preserving explicit user overrides
      (let* ((env1 (env-with-worker-gambopt '("FOO=1" "GAMBOPT=~~lib=/x,p8") 60 524288))
             (g1 (car env1))
             (env2 (env-with-worker-gambopt '("FOO=1" "GAMBOPT=max-heap=1G,l80") 60 524288))
             (g2 (car env2)))
        (check (has-sub? g1 "GAMBOPT=") => #t)
        (check (has-sub? g1 "~~lib=/x") => #t)
        (check (has-sub? g1 "p1") => #t)
        (check (has-sub? g1 "l60") => #t)
        (check (has-sub? g1 "h524288") => #t)
        (check (has-sub? g2 "max-heap=1G") => #t)
        (check (has-sub? g2 "h524288") => #f)
        (check (has-sub? g2 "l80") => #t)
        (check (has-sub? g2 "l60") => #f)))

    (test-case "persistent gsc -i workers enforce GAMBOPT heap cap and self-recycle above watermark"
      (let* ((root (path-expand
                    (string-append "gerbil-gwm-gsc-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (scm1 (path-expand "a.scm" root))
             (c1 (path-expand "a.c" root))
             (scm2 (path-expand "b.scm" root))
             (c2 (path-expand "b.c" root))
             (gsc (path-expand "bin/gsc" (gerbil-home))))
        (create-directory* root)
        (unwind-protect
          (begin
            (write-file! scm1 "(define (gwm-a x) (+ x 1))\n")
            (write-file! scm2 "(define (gwm-b x) (* x 2))\n")
            ;; 1. Normal compile -> succeeds and keeps worker warmly pooled
            (gsc-compile-to-c gsc ["-c" "-o" c1 scm1])
            (check (file-exists? c1) => #t)
            (check (>= (gsc-worker-pool-active-count) 1) => #t)
            ;; 2. Tight explicit 16 MB heap cap (8 MB 50% watermark < gsc live heap) ->
            ;;    compilation still succeeds AND bloated worker self-recycles immediately!
            (let* ((before-rec (gsc-worker-pool-recycle-count))
                   (base-env (filter (lambda (s) (not (string-prefix? "GAMBOPT=" s)))
                                     (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                          (get-environment-variables))))
                   (tight-env (cons "GAMBOPT=h16384" base-env)))
              (gsc-compile-to-c gsc ["-c" "-o" c2 scm2] tight-env)
              (check (file-exists? c2) => #t)
              (check (> (gsc-worker-pool-recycle-count) before-rec) => #t)))
          (begin
            (gsc-worker-pool-shutdown!)
            (delete-file-or-directory root #t)))))

    (test-case "WorkspaceDaemon builds modules + executables atomically with O(1) NO-OP and edit invalidation"
      (let* ((root (path-expand
                    (string-append "gerbil-gwm-dexe-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (srcdir (path-expand "src" root))
             (libdir (path-expand "lib" root))
             (bindir (path-expand "bin" root))
             (sdir (path-expand ".gerbil/daemon" root))
             (exe-path (path-expand "cli" bindir)))
        (create-directory* srcdir)
        (create-directory* libdir)
        (create-directory* bindir)
        (unwind-protect
          (begin
            (write-file! (path-expand "gerbil.pkg" srcdir) "(package: gwmexe)\n")
            (write-file! (path-expand "lib.ss" srcdir) "(export msg)\n(def (msg) \"v1\")\n")
            (write-file! (path-expand "cli.ss" srcdir)
                         "(import ./lib)\n(export main)\n(def (main . _) (displayln (msg)))\n")
            (let ((d (open-workspace-daemon
                      workspace-root: root
                      srcdir: srcdir
                      libdir: libdir
                      bindir: bindir
                      state-dir: sdir
                      module-specs: '("lib" "cli")
                      exe-specs: '((exe: "cli"))
                      start-rpc?: #t
                      speculative-build?: #f)))
              (unwind-protect
                (let ((port (workspace-daemon-rpc-port d)))
                  ;; 1. Initial warm RPC build produces BOTH modules and executable
                  (let ((r1 (workspace-daemon-rpc-request port '(build))))
                    (check (and (pair? r1) (eq? (car r1) 'ok) (eq? (cadr r1) mods:)) => #t)
                    (check (file-exists? exe-path) => #t)
                    (check (run-bin-stdout exe-path) => "v1"))
                  ;; 2. Clean NO-OP hits O(1) fast-path
                  (let ((r2 (workspace-daemon-rpc-request port '(build))))
                    (check (and (pair? r2) (eq? (car r2) 'ok) (eq? (cadr r2) mods:)) => #t)
                    (check (>= (or (pgetq fast-path-hits: (workspace-daemon-stats d)) 0) 1) => #t))
                  ;; 3. Edit dependency lib.ss -> invalidates fast cache & rebuilds cli binary to "v2"
                  (write-file! (path-expand "lib.ss" srcdir) "(export msg)\n(def (msg) \"v2\")\n")
                  (workspace-daemon-inject-event! d (path-expand "lib.ss" srcdir))
                  (let ((r3 (workspace-daemon-rpc-request port '(build))))
                    (check (and (pair? r3) (eq? (car r3) 'ok) (eq? (cadr r3) mods:)) => #t)
                    (check (run-bin-stdout exe-path) => "v2")))
                (workspace-daemon-stop! d))))
          (delete-file-or-directory root #t))))))
