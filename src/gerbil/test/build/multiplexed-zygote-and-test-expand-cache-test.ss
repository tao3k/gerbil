;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Domain-semantic tests for Multi-Client Multiplexed CoW Test Zygote,
;;; Transitive Safe-Subgraph Topological Prewarmer, Stable Socket Path,
;;; and Content-Addressed Test-Expansion Binary Cache (`gxtest-expand-cache`).

(import :std/test
        :std/io
        :std/io/tempfile
        :std/make/cas
        :std/os/pid
        :std/os/process
        :std/os/zygote
        :gerbil/tools/gxtest)

(export multiplexed-zygote-and-test-expand-cache-test)

(def (write-text-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (gambopt-with-p1)
  (let ((cur (getenv "GAMBOPT" #f)))
    (if (and (string? cur) (> (string-length cur) 0))
      (string-append cur ",p1")
      "p1")))

(def (wait-for-file! path (timeout-sec 10.0))
  (let ((deadline (+ (time->seconds (current-time)) timeout-sec)))
    (let lp ()
      (cond
       ((file-exists? path) #t)
       ((>= (time->seconds (current-time)) deadline) #f)
       (else
        (thread-sleep! 0.01)
        (lp))))))

(def (spawn-gxtest-cli args env-extras)
  (let* ((prog (path-expand "~~bin/gxtest"))
         (base-env (get-environment-variables))
         ;; Isolate nested gxtest processes from an outer saturated host-scheduler
         ;; or jobserver unless explicitly overridden by env-extras.
         (defaults (list (cons "GERBIL_HOST_SCHEDULER" "0")
                         (cons "GERBIL_SHARED_JOBSERVER" "0")))
         (effective-extras
          (append env-extras
                  (filter (lambda (kv) (not (assoc (car kv) env-extras))) defaults)))
         (override-keys (cons* "GERBIL_JOBSERVER" "GERBIL_HOST_CORES" (map car effective-extras)))
         (filtered (filter (lambda (kv) (not (member (car kv) override-keys))) base-env))
         (full-env (map (lambda (kv) (string-append (car kv) "=" (cdr kv)))
                        (append effective-extras filtered))))
    (start-process! prog (cons prog args)
      environment: full-env
      gxexec: #t
      stdin-redirection: #f
      stderr-to-stdout: #t)))

(def (wait-and-read-process child)
  (using (c child : Process)
    (unwind-protect!
      (let* ((out (with-buffered-reader (r (c.stdout))
                    (let ((acc (open-output-u8vector)))
                      (let lp ()
                        (let ((b (r.read-u8)))
                          (if (eof-object? b)
                            (utf8->string (get-output-u8vector acc))
                            (begin (write-u8 b acc) (lp))))))))
             (res (c.wait)))
        (values (ProcessExit-code res) out))
      (c.close))))

(def (run-gxtest-cli args env-extras)
  (wait-and-read-process (spawn-gxtest-cli args env-extras)))

(def (shutdown-zygote-socket! sock-path)
  (let ((fd (zygote-unix-connect sock-path)))
    (when (fx>= fd 0)
      (unwind-protect
        (begin
          (zygote-fd-write-all fd "(shutdown)\n")
          (zygote-fd-read-line fd 2000))
        (zygote-fd-close fd)))))

(def (ping-zygote-socket sock-path)
  (let ((fd (zygote-unix-connect sock-path)))
    (and (fx>= fd 0)
         (unwind-protect
           (and (zygote-fd-write-all fd "(ping)\n")
                (let ((line (zygote-fd-read-line fd 3000)))
                  (and (string? line)
                       (call-with-input-string line read))))
           (zygote-fd-close fd)))))

(def (compile-gxc! libdir src-file (extra-lp #f))
  (let* ((gxc-bin (path-expand "~~bin/gxc"))
         (base-env (get-environment-variables))
         (defaults (append (if extra-lp (list (cons "GERBIL_LOADPATH" extra-lp)) '())
                           (list (cons "GERBIL_HOST_SCHEDULER" "0")
                                 (cons "GERBIL_SHARED_JOBSERVER" "0"))))
         (strip-keys (cons "GERBIL_JOBSERVER" (map car defaults)))
         (filtered (filter (lambda (kv) (not (member (car kv) strip-keys))) base-env))
         (env (map (lambda (kv) (string-append (car kv) "=" (cdr kv)))
                   (append defaults filtered))))
    (using (p (start-process! gxc-bin [gxc-bin "-d" libdir src-file]
                environment: env
                gxexec: #t stdin-redirection: #f stderr-to-stdout: #t) : Process)
      (unwind-protect! (ProcessExit-code (p.wait)) (p.close)))))

(def multiplexed-zygote-and-test-expand-cache-test
  (test-suite "Multiplexed CoW Test Zygote, Transitive Prewarmer & Expand Cache"

    (test-case "stable socket path is independent of per-test TMPDIR sandboxes"
      (let ((orig-tmp (getenv "TMPDIR" #f)))
        (unwind-protect
          (begin
            (setenv "TMPDIR" "/tmp/gerbil-sandbox-alpha-111")
            (let-values (((s1 l1) (gxtest-zygote-socket-paths '() #f)))
              (setenv "TMPDIR" "/tmp/gerbil-sandbox-beta-222")
              (let-values (((s2 l2) (gxtest-zygote-socket-paths '() #f)))
                (check s1 => s2)
                (check l1 => l2)
                (check (string-prefix? "/tmp/gz-" s1) => #t)
                (check (fx< (string-length s1) 100) => #t))))
          (if orig-tmp (setenv "TMPDIR" orig-tmp) (setenv "TMPDIR")))))

    (test-case "transitive safe-subgraph prewarmer evaluates pure leaf under 2-hop impure chain and rejects 2-hop impure wrapper"
      (call-with-temporary-directory "mz-prewarm-"
        (lambda (dir)
          (let* ((libdir (path-expand "lib" dir))
                 (srcdir (path-expand "src" dir))
                 (lp (string-append libdir ":" (or (getenv "GERBIL_LOADPATH" #f) "")))
                 (f-leaf   (path-expand "mzleaf.ss" srcdir))
                 (f-impure (path-expand "mzimpure.ss" srcdir))
                 (f-mid    (path-expand "mzmid.ss" srcdir))
                 (f-top    (path-expand "mztop.ss" srcdir)))
            (create-directory* libdir)
            (create-directory* srcdir)
            (write-text-file f-leaf "(export leaf-fn)\n(def (leaf-fn) 7)\n")
            (write-text-file f-impure "(import :std/actor :mzleaf)\n(export impure-fn)\n(def (impure-fn) (leaf-fn))\n")
            (write-text-file f-mid "(import :mzimpure)\n(export mid-fn)\n(def (mid-fn) (impure-fn))\n")
            (write-text-file f-top "(import :mzmid :mzleaf)\n(export top-fn)\n(def (top-fn) (+ (mid-fn) (leaf-fn)))\n")
            (check (compile-gxc! libdir f-leaf lp) => 0)
            (check (compile-gxc! libdir f-impure lp) => 0)
            (check (compile-gxc! libdir f-mid lp) => 0)
            (check (compile-gxc! libdir f-top lp) => 0)
            (let* ((dirs (list libdir (path-expand "lib" (gerbil-home))))
                   (plan (gxtest-zygote-collect-transitive-prewarm '(:mztop) dirs))
                   (entry-leaf (assq ':mzleaf plan))
                   (entry-imp  (assq ':mzimpure plan))
                   (entry-mid  (assq ':mzmid plan))
                   (entry-top  (assq ':mztop plan)))
              (check (pair? entry-leaf) => #t)
              (check (cdr entry-leaf) => #t)
              (check (pair? entry-imp) => #t)
              (check (cdr entry-imp) => #f)
              (check (pair? entry-mid) => #t)
              (check (cdr entry-mid) => #f)
              (check (pair? entry-top) => #t)
              ;; 2-hop transitively impure MUST stay metadata-only (#f)!
              (check (cdr entry-top) => #f)
              (check (gxtest-zygote-transitive-pure? ':mzleaf dirs) => #t)
              (check (gxtest-zygote-transitive-pure? ':mztop dirs) => #f)
              ;; Bottom-up topological order: :mzleaf precedes :mzimpure and :mztop
              (let ((syms (map car plan)))
                (check (and (memq ':mzleaf syms)
                            (memq ':mztop (memq ':mzleaf syms))
                            #t)
                       => #t)))))))

    (test-case "content-addressed test-expansion cache serializability guard, invalidation, and live runtime execution"
      (check (gxtest-expand-form-serializable? '(begin (define x 42) #(1 "a" kw: #u8(1 2)))) => #t)
      (check (gxtest-expand-form-serializable? (list 'bad (lambda (x) x))) => #f)
      (call-with-temporary-directory "mz-ecache-"
        (lambda (dir)
          (let* ((libdir (path-expand "lib" dir))
                 (srcdir (path-expand "src" dir))
                 (gpath  (path-expand "gpath" dir))
                 (lp (string-append libdir ":" (or (getenv "GERBIL_LOADPATH" #f) "")))
                 (lib-ss (path-expand "mzeclib.ss" srcdir))
                 (t-ss   (path-expand "mzec-test.ss" dir))
                 (val-f  (path-expand "outval.txt" dir)))
            (create-directory* libdir)
            (create-directory* srcdir)
            (create-directory* gpath)
            (write-text-file lib-ss "(export mzec-v)\n(def (mzec-v) 11)\n")
            (check (compile-gxc! libdir lib-ss lp) => 0)
            (write-text-file t-ss
              (string-append
               "(import :std/test :mzeclib)\n"
               "(export mzec-test)\n"
               "(def mzec-test (test-suite \"ec\" (test-case \"v\" "
               "(call-with-output-file " (object->string val-f) " (lambda (p) (display (mzec-v) p))) "
               "(check (fx> (mzec-v) 0) => #t))))\n"))
            (let* ((dirs (list libdir (path-expand "lib" (gerbil-home))))
                   (k1 (gxtest-expand-cache-key t-ss '() dirs)))
              (check (string? k1) => #t)
              (check (fx= (string-length k1) 64) => #t)
              ;; Run via isolated gxtest with custom GERBIL_PATH -> populates unified CAS expand manifest
              (let ((env-ex (list (cons "GERBIL_PATH" gpath)
                                  (cons "GERBIL_LOADPATH" lp))))
                (let-values (((rc1 _o1) (run-gxtest-cli ["--no-cache" "--no-zygote" t-ss] env-ex)))
                  (check rc1 => 0)
                  (check (call-with-input-file val-f read) => 11))
                (let* ((cas (open-cas-store (path-expand "cas" gpath)))
                       (man (cas-lookup-manifest cas k1))
                       (legacy-dir (path-expand "cache/gxtest-expand" gpath)))
                  (check (CasManifest? man) => #t)
                  (check (file-exists? legacy-dir) => #f))
                ;; Second run hits unified CAS expand entry and still runs live test
                (let-values (((rc2 _o2) (run-gxtest-cli ["--no-cache" "--no-zygote" t-ss] env-ex)))
                  (check rc2 => 0)
                  (check (call-with-input-file val-f read) => 11))
                ;; Edit library runtime body (11 -> 22) and recompile: live test MUST observe 22!
                (thread-sleep! 0.05)
                (write-text-file lib-ss "(export mzec-v)\n(def (mzec-v) 22)\n")
                (check (compile-gxc! libdir lib-ss lp) => 0)
                (let-values (((rc3 _o3) (run-gxtest-cli ["--no-cache" "--no-zygote" t-ss] env-ex)))
                  (check rc3 => 0)
                  (check (call-with-input-file val-f read) => 22))
                ;; Edit test source -> expand cache key MUST change immediately!
                (write-text-file t-ss
                  (string-append
                   "(import :std/test :mzeclib)\n"
                   "(export mzec-test)\n"
                   "(def mzec-test (test-suite \"ec2\" (test-case \"v2\" "
                   "(check (mzec-v) => 22))))\n"))
                (let ((k2 (gxtest-expand-cache-key t-ss '() dirs)))
                  (check (string? k2) => #t)
                  (check (not (string=? k1 k2)) => #t))))))))

    (test-case "multi-client multiplexed Zygote runs two simultaneous external gxtest clients in parallel (zero serialization)"
      (when (zygote-supported?)
        (call-with-temporary-directory "mz-mux-"
          (lambda (dir)
            (let* ((libdir (path-expand "lib" dir))
                   (gpath  (path-expand "gpath" dir))
                   (t-warm (path-expand "mux-warm-test.ss" dir))
                   (t1 (path-expand "mux1-test.ss" dir))
                   (t2 (path-expand "mux2-test.ss" dir))
                   (m1 (path-expand "m1.started" dir))
                   (m2 (path-expand "m2.started" dir))
                   (lp (string-append libdir ":" (or (getenv "GERBIL_LOADPATH" #f) "")))
                   (env-ex (list (cons "GERBIL_PATH" gpath)
                                 (cons "GERBIL_LOADPATH" lp)
                                 (cons "GAMBOPT" (gambopt-with-p1)))))
              (create-directory* libdir)
              (create-directory* gpath)
              (write-text-file t-warm "(import :std/test)\n(export mux-warm-test)\n(def mux-warm-test (test-suite \"mw\" (test-case \"ok\" (check 1 => 1))))\n")
              ;; Deterministic two-party rendezvous barrier: each external client writes its
              ;; own start marker and waits for the sibling client's start marker. If the
              ;; Zygote serialized clients, client 1 would time out and fail.
              (write-text-file t1
                (string-append
                 "(import :std/test)\n(export mux1-test)\n"
                 "(def mux1-test (test-suite \"m1\" (test-case \"barrier\" "
                 "(call-with-output-file " (object->string m1) " (lambda (p) (display 1 p))) "
                 "(let ((dl (+ (time->seconds (current-time)) 8.0))) "
                 "  (let lp () (cond ((file-exists? " (object->string m2) ") (check #t => #t)) "
                 "                   ((>= (time->seconds (current-time)) dl) (check 'peer-started => #t)) "
                 "                   (else (thread-sleep! 0.01) (lp))))))))\n"))
              (write-text-file t2
                (string-append
                 "(import :std/test)\n(export mux2-test)\n"
                 "(def mux2-test (test-suite \"m2\" (test-case \"barrier\" "
                 "(call-with-output-file " (object->string m2) " (lambda (p) (display 2 p))) "
                 "(let ((dl (+ (time->seconds (current-time)) 8.0))) "
                 "  (let lp () (cond ((file-exists? " (object->string m1) ") (check #t => #t)) "
                 "                   ((>= (time->seconds (current-time)) dl) (check 'peer-started => #t)) "
                 "                   (else (thread-sleep! 0.01) (lp))))))))\n"))
              (let ((orig-lp (getenv "GERBIL_LOADPATH" #f))
                    (orig-gp (getenv "GERBIL_PATH" #f)))
                (unwind-protect
                  (begin
                    (setenv "GERBIL_LOADPATH" lp)
                    (setenv "GERBIL_PATH" gpath)
                    (let-values (((sock _lock) (gxtest-zygote-socket-paths '() #f)))
                      (unwind-protect
                        (begin
                          ;; Pre-warm Zygote once and capture resident Zygote PID
                          (let-values (((rc0 _o0) (run-gxtest-cli ["--no-cache" "--parallel" "1" t-warm] env-ex)))
                            (check rc0 => 0))
                          (let* ((p0 (ping-zygote-socket sock))
                                 (zpid (and (pair? p0) (cadr p0))))
                            (check (fixnum? zpid) => #t)
                            ;; Launch 2 separate external gxtest clients simultaneously!
                            ;; Both can succeed ONLY if served concurrently (zero serialization).
                            (let ((c1 (spawn-gxtest-cli ["--no-cache" "--parallel" "1" t1] env-ex))
                                  (c2 (spawn-gxtest-cli ["--no-cache" "--parallel" "1" t2] env-ex)))
                              (let-values (((rc1 _o1) (wait-and-read-process c1))
                                           ((rc2 _o2) (wait-and-read-process c2)))
                                (check rc1 => 0)
                                (check rc2 => 0)))
                            ;; Same resident Zygote served both clients & stayed single-threaded
                            (let ((p1 (ping-zygote-socket sock)))
                              (check (and (pair? p1) (fx= (cadr p1) zpid)) => #t)
                              (check (caddr p1) => 1))))
                        (shutdown-zygote-socket! sock))))
                  (if orig-lp (setenv "GERBIL_LOADPATH" orig-lp) (setenv "GERBIL_LOADPATH"))
                  (if orig-gp (setenv "GERBIL_PATH" orig-gp) (setenv "GERBIL_PATH")))))))))

    (test-case "POLLHUP on one client kills only its child and leaves concurrent sibling client unscathed"
      (when (zygote-supported?)
        (call-with-temporary-directory "mz-hup-"
          (lambda (dir)
            (let* ((libdir (path-expand "lib" dir))
                   (gpath  (path-expand "gpath" dir))
                   (t-slow (path-expand "hup-slow-test.ss" dir))
                   (t-ok   (path-expand "hup-ok-test.ss" dir))
                   (slow-started (path-expand "slow.started" dir))
                   (lp (string-append libdir ":" (or (getenv "GERBIL_LOADPATH" #f) "")))
                   (env-ex (list (cons "GERBIL_PATH" gpath)
                                 (cons "GERBIL_LOADPATH" lp)
                                 (cons "GAMBOPT" (gambopt-with-p1)))))
              (create-directory* libdir)
              (create-directory* gpath)
              (write-text-file t-slow
                (string-append
                 "(import :std/test)\n(export hup-slow-test)\n"
                 "(def hup-slow-test (test-suite \"s\" (test-case \"w\" "
                 "(call-with-output-file " (object->string slow-started) " (lambda (p) (display 1 p))) "
                 "(thread-sleep! 5.0) (check 1 => 1))))\n"))
              (write-text-file t-ok   "(import :std/test)\n(export hup-ok-test)\n(def hup-ok-test (test-suite \"k\" (test-case \"w\" (thread-sleep! 0.35) (check 2 => 2))))\n")
              (let ((orig-lp (getenv "GERBIL_LOADPATH" #f))
                    (orig-gp (getenv "GERBIL_PATH" #f)))
                (unwind-protect
                  (begin
                    (setenv "GERBIL_LOADPATH" lp)
                    (setenv "GERBIL_PATH" gpath)
                    (let-values (((sock _lock) (gxtest-zygote-socket-paths '() #f)))
                      (unwind-protect
                        (begin
                          ;; Warm up Zygote first
                          (let-values (((rc0 _o0) (run-gxtest-cli ["--no-cache" "--parallel" "1" t-ok] env-ex)))
                            (check rc0 => 0))
                          ;; Spawn slow Client A and sibling Client B concurrently
                          (let ((ca (spawn-gxtest-cli ["--no-cache" "--parallel" "1" t-slow] env-ex))
                                (cb (spawn-gxtest-cli ["--no-cache" "--parallel" "1" t-ok] env-ex)))
                            (check (wait-for-file! slow-started 8.0) => #t)
                            ;; Abruptly kill Client A -> triggers POLLHUP on Zygote!
                            (using (p ca : Process)
                              (zygote-kill-pid! (p.pid) 9)
                              (with-catch void (lambda () (p.wait)))
                              (p.close))
                            ;; Sibling Client B MUST finish cleanly with rc=0!
                            (let-values (((rcb _ob) (wait-and-read-process cb)))
                              (check rcb => 0))
                            ;; Brief grace for async SIGTERM/SIGKILL reap of Client A's child
                            (thread-sleep! 0.35)
                            (let ((p1 (ping-zygote-socket sock)))
                              (check (and (pair? p1) (eq? (car p1) 'pong)) => #t)
                              (check (caddr p1) => 1))))
                        (shutdown-zygote-socket! sock))))
                  (if orig-lp (setenv "GERBIL_LOADPATH" orig-lp) (setenv "GERBIL_LOADPATH"))
                  (if orig-gp (setenv "GERBIL_PATH" orig-gp) (setenv "GERBIL_PATH")))))))))

    (test-case "graceful stale-recycle serves new client on fresh Zygote without aborting in-flight sibling"
      (when (zygote-supported?)
        (call-with-temporary-directory "mz-stale-"
          (lambda (dir)
            (let* ((libdir (path-expand "lib" dir))
                   (srcdir (path-expand "src" dir))
                   (gpath  (path-expand "gpath" dir))
                   (lib-ss (path-expand "mzstlib.ss" srcdir))
                   (t-warm (path-expand "st-warm-test.ss" dir))
                   (t-inf  (path-expand "st-inf-test.ss" dir))
                   (t-new  (path-expand "st-new-test.ss" dir))
                   (inf-started (path-expand "inf.started" dir))
                   (release-a   (path-expand "release-a.marker" dir))
                   (lp (string-append libdir ":" (or (getenv "GERBIL_LOADPATH" #f) "")))
                   (env-ex (list (cons "GERBIL_PATH" gpath)
                                 (cons "GERBIL_LOADPATH" lp)
                                 (cons "GAMBOPT" (gambopt-with-p1)))))
              (create-directory* libdir)
              (create-directory* srcdir)
              (create-directory* gpath)
              (write-text-file lib-ss "(export mzst-v)\n(def (mzst-v) 100)\n")
              (check (compile-gxc! libdir lib-ss lp) => 0)
              (let ((v1-built-at (time->seconds (current-time))))
                (write-text-file t-warm "(import :std/test :mzstlib)\n(export st-warm-test)\n(def st-warm-test (test-suite \"w\" (test-case \"v\" (check (mzst-v) => 100))))\n")
                (write-text-file t-inf
                  (string-append
                   "(import :std/test :mzstlib)\n(export st-inf-test)\n"
                   "(def st-inf-test (test-suite \"i\" (test-case \"v\" "
                   "(call-with-output-file " (object->string inf-started) " (lambda (p) (display 1 p))) "
                   "(let ((dl (+ (time->seconds (current-time)) 15.0))) "
                   "  (let lp () (unless (or (file-exists? " (object->string release-a) ") "
                   "                         (>= (time->seconds (current-time)) dl)) "
                   "               (thread-sleep! 0.01) (lp)))) "
                   "(check (mzst-v) => 100))))\n"))
                (write-text-file t-new "(import :std/test :mzstlib)\n(export st-new-test)\n(def st-new-test (test-suite \"n\" (test-case \"v\" (check (mzst-v) => 200))))\n")
                (let ((orig-lp (getenv "GERBIL_LOADPATH" #f))
                      (orig-gp (getenv "GERBIL_PATH" #f)))
                  (unwind-protect
                    (begin
                      (setenv "GERBIL_LOADPATH" lp)
                      (setenv "GERBIL_PATH" gpath)
                      (let-values (((sock _lock) (gxtest-zygote-socket-paths '() #f)))
                        (unwind-protect
                          (begin
                            ;; Warm Zygote with v1 (100)
                            (let-values (((rc0 _o0) (run-gxtest-cli ["--no-cache" "--parallel" "1" t-warm] env-ex)))
                              (check rc0 => 0))
                            ;; Start Client A in flight with v1 and wait until it is genuinely
                            ;; executing inside the v1 Zygote fork before rebuilding mzstlib!
                            (let ((ca (spawn-gxtest-cli ["--no-cache" "--parallel" "1" t-inf] env-ex)))
                              (unwind-protect
                                (begin
                                  (check (wait-for-file! inf-started 10.0) => #t)
                                  ;; Ensure >1s elapsed since v1 compile so Linux filesystems with
                                  ;; 1-second mtime granularity observe a strictly newer mtime.
                                  (let ((rem (- (+ v1-built-at 1.15) (time->seconds (current-time)))))
                                    (when (> rem 0.0) (thread-sleep! rem)))
                                  ;; Rebuild library to v2 (200) while Client A is still in flight!
                                  (write-text-file lib-ss "(export mzst-v)\n(def (mzst-v) 200)\n")
                                  (check (compile-gxc! libdir lib-ss lp) => 0)
                                  ;; Start Client B expecting v2 (200): retiring Zygote sends (stale),
                                  ;; releases socket immediately, Client B respawns fresh Zygote -> passes 200
                                  ;; WHILE Client A is still in flight!
                                  (let ((cb (spawn-gxtest-cli ["--no-cache" "--parallel" "1" t-new] env-ex)))
                                    (let-values (((rcb _ob) (wait-and-read-process cb)))
                                      (check rcb => 0)))
                                  ;; Now release in-flight Client A -> MUST still finish cleanly with v1 (100)!
                                  (write-text-file release-a "go\n")
                                  (let-values (((rca _oa) (wait-and-read-process ca)))
                                    (check rca => 0)))
                                (unless (file-exists? release-a)
                                  (with-catch void (lambda () (write-text-file release-a "abort\n")))))))
                          (shutdown-zygote-socket! sock))))
                    (if orig-lp (setenv "GERBIL_LOADPATH" orig-lp) (setenv "GERBIL_LOADPATH"))
                    (if orig-gp (setenv "GERBIL_PATH" orig-gp) (setenv "GERBIL_PATH"))))))))))))
