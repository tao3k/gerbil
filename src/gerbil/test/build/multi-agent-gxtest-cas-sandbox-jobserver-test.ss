;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Gate 3 integration tests for Multi-Agent gxtest hardening & performance:
;;;   1. Unified CAS `gxtest-expand-v2` cross-agent sharing & fail-closed corruption fallback;
;;;   2. Default per-test short-path hermetic TMPDIR sandbox (< 104B sun_path, dotfile/readonly/symlink-safe cleanup);
;;;   3. Flake quarantine (`--retries=N`): flaky retry pass reports FLAKY (exit 0) and NEVER publishes to CAS/cache;
;;;   4. Crash-safe kernel-reclaimed `flock(2)` cross-agent host slot pool (4 concurrent agents, SIGKILL reclamation,
;;;      zero deadlock when K > H via self-token floor, and p1 multi-file worker VP clamping).

(import :std/test
        :std/io
        :std/io/tempfile
        :std/make/cas
        (only-in :std/make/cas/store ffi-cas-chmod)
        :std/os/pid
        :std/os/process
        :std/os/zygote
        :gerbil/tools/gxtest)

(export multi-agent-gxtest-cas-sandbox-jobserver-test)

(def (write-text-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (str-contains? hay needle)
  (let ((n (string-length hay))
        (m (string-length needle)))
    (let lp ((i 0))
      (and (fx<= (fx+ i m) n)
           (or (let eq-lp ((j 0))
                 (or (fx= j m)
                     (and (eqv? (string-ref hay (fx+ i j)) (string-ref needle j))
                          (eq-lp (fx1+ j)))))
               (lp (fx1+ i)))))))

(def (spawn-gxtest-cli args env-extras)
  (let* ((prog (path-expand "~~bin/gxtest"))
         (base-env (get-environment-variables))
         (override-keys (map car env-extras))
         (filtered
          (filter (lambda (kv)
                    (not (member (car kv) override-keys)))
                  base-env))
         (env-list
          (append
           (map (lambda (kv) (string-append (car kv) "=" (cdr kv))) filtered)
           (map (lambda (kv) (string-append (car kv) "=" (cdr kv))) env-extras))))
    (start-process! prog (cons prog args)
      environment: env-list
      gxexec: #t
      stdin-redirection: #f
      stderr-to-stdout: #t)))

(def (wait-gxtest-cli child)
  (using (c child : Process)
    (unwind-protect!
      (let ((out
             (with-buffered-reader (reader (c.stdout))
               (let ((acc (open-output-u8vector)))
                 (let lp ()
                   (let ((b (reader.read-u8)))
                     (if (eof-object? b)
                       (utf8->string (get-output-u8vector acc))
                       (begin (write-u8 b acc) (lp)))))))))
        (using (res (c.wait) : ProcessExit)
          (values (if res.signal (+ 128 res.signal) res.code) out)))
      (c.close))))

(def (run-gxtest-cli args env-extras)
  (wait-gxtest-cli (spawn-gxtest-cli args env-extras)))

(def (dir-entries-all dir)
  (if (file-exists? dir)
    (directory-files (list path: dir ignore-hidden: 'dot-and-dot-dot))
    []))

(def multi-agent-gxtest-cas-sandbox-jobserver-test
  (test-suite "multi-agent gxtest CAS expand, hermetic sandbox, flake quarantine & flock host jobserver"

    (test-case "short-path sandbox allocator respects macOS 104B sun_path and cleans dotfiles, read-only files & symlinks safely"
      (call-with-temporary-directory "magxt-sb-"
        (lambda (dir)
          (let* ((sb-root (path-expand "sbr" dir))
                 (ext-file (path-expand "external-keep.txt" dir))
                 (sbox (gxtest-alloc-sandbox-dir! sb-root)))
            (write-text-file ext-file "must-survive")
            ;; Default /tmp sandbox path must be < 104 bytes (sun_path ceiling)
            (let ((default-sbox (gxtest-alloc-sandbox-dir!)))
              (unwind-protect
                (check (gxtest-sandbox-path-safe? default-sbox) => #t)
                (gxtest-cleanup-sandbox-dir! default-sbox)))
            ;; Populate sandbox with hidden dotfiles, nested read-only dir, and external symlink
            (let* ((dotf (path-expand ".hidden-secret" sbox))
                   (subd (path-expand ".hidden-dir" sbox))
                   (ro-f (path-expand "readonly.txt" subd))
                   (symp (path-expand "ext-link" sbox)))
              (write-text-file dotf "dot")
              (write-text-file ro-f "ro")
              (create-symbolic-link ext-file symp)
              (ffi-cas-chmod ro-f #o444)
              (ffi-cas-chmod subd #o555)
              (gxtest-cleanup-sandbox-dir! sbox)
              (check (file-exists? sbox) => #f)
              ;; External symlink target MUST survive untouched!
              (check (file-exists? ext-file) => #t)
              (check (call-with-input-file ext-file read-line) => "must-survive"))))))

    (test-case "unified CAS gxtest-expand shares across agents and fails closed on corrupt blob"
      (call-with-temporary-directory "magxt-cas-"
        (lambda (dir)
          (let* ((shared-cas (path-expand "shared-cas" dir))
                 (gp1 (path-expand "agent1-gp" dir))
                 (gp2 (path-expand "agent2-gp" dir))
                 (t-ss (path-expand "exp-share-test.ss" dir))
                 (out-f (path-expand "run-val.txt" dir)))
            (create-directory* shared-cas)
            (create-directory* gp1)
            (create-directory* gp2)
            ;; Include enough expressions so serialized payload exceeds 2 KiB inline threshold
            ;; and exercises GCZ1 blob storage + SHA-256 tamper verification!
            (let ((pad (make-string 3200 #\a)))
              (write-text-file t-ss
                (string-append
                 "(import :std/test)\n"
                 "(export exp-share-test)\n"
                 "(def +pad+ " (object->string pad) ")\n"
                 "(def exp-share-test (test-suite \"exp\" (test-case \"ok\" "
                 "(call-with-output-file [path: " (object->string out-f) " create: 'maybe truncate: #t] "
                 "(lambda (p) (display (string-length +pad+) p))) "
                 "(check (fx= (string-length +pad+) 3200) => #t))))\n")))
            (let* ((k (gxtest-expand-cache-key t-ss '() (list (path-expand "lib" (gerbil-home)))))
                   (env1 (list (cons "GERBIL_PATH" gp1)
                               (cons "GERBIL_CAS_DIR" shared-cas)))
                   (env2 (list (cons "GERBIL_PATH" gp2)
                               (cons "GERBIL_CAS_DIR" shared-cas))))
              (check (string? k) => #t)
              ;; Agent 1 populates unified CAS expand entry
              (let-values (((rc1 _o1) (run-gxtest-cli ["--no-cache" "--no-zygote" t-ss] env1)))
                (check rc1 => 0)
                (check (call-with-input-file out-f read) => 3200))
              (let* ((cas (open-cas-store shared-cas))
                     (man (cas-lookup-manifest cas k)))
                (check (CasManifest? man) => #t)
                (check (file-exists? (path-expand "cache/gxtest-expand" gp1)) => #f)
                ;; Agent 2 (separate GERBIL_PATH) hits Agent 1's shared CAS expand entry
                (let-values (((rc2 _o2) (run-gxtest-cli ["--no-cache" "--no-zygote" t-ss] env2)))
                  (check rc2 => 0)
                  (check (call-with-input-file out-f read) => 3200))
                ;; Tamper with CAS blob on disk -> Agent 2 MUST fail closed to uncached expansion & PASS!
                (let* ((entry (car (CasManifest-outputs man)))
                       (dig (vector-ref entry 1))
                       (bp (cas-blob-path cas dig)))
                  (when (file-exists? bp)
                    (ffi-cas-chmod bp #o644)
                    (call-with-output-file [path: bp create: 'maybe truncate: #t]
                      (lambda (p) (write-u8vector #u8(1 2 3 4 5 6 7 8) p)))
                    (let-values (((rc3 _o3) (run-gxtest-cli ["--no-cache" "--no-zygote" t-ss] env2)))
                      (check rc3 => 0)
                      (check (call-with-input-file out-f read) => 3200))))))))))

    (test-case "per-test sandbox isolates parallel tests, cleans up on exit/Zygote, and honors --no-sandbox"
      (call-with-temporary-directory "magxt-iso-"
        (lambda (dir)
          (let* ((sb-root (path-expand "sbr" dir))
                 (gp (path-expand "gp" dir))
                 (t1 (path-expand "sb1-test.ss" dir))
                 (t2 (path-expand "sb2-test.ss" dir))
                 (r1 (path-expand "sb1-tmpdir.txt" dir))
                 (r2 (path-expand "sb2-tmpdir.txt" dir))
                 (caller-tmp (path-expand "caller-tmp" dir)))
            (create-directory* sb-root)
            (create-directory* gp)
            (create-directory* caller-tmp)
            (write-text-file t1
              (string-append
               "(import :std/test)\n"
               "(export sb1-test)\n"
               "(def sb1-test (test-suite \"sb1\" (test-case \"tmp\" "
               "(let ((td (getenv \"TMPDIR\" \"\"))) "
               "(call-with-output-file [path: (path-expand \".junk\" td) create: 'maybe truncate: #t] (lambda (p) (display 1 p))) "
               "(call-with-output-file [path: " (object->string r1) " create: 'maybe truncate: #t] (lambda (p) (display td p))) "
               "(check (fx> (string-length td) 0) => #t)))))\n"))
            (write-text-file t2
              (string-append
               "(import :std/test)\n"
               "(export sb2-test)\n"
               "(def sb2-test (test-suite \"sb2\" (test-case \"tmp\" "
               "(let ((td (getenv \"TMPDIR\" \"\"))) "
               "(call-with-output-file [path: (path-expand \".junk\" td) create: 'maybe truncate: #t] (lambda (p) (display 2 p))) "
               "(call-with-output-file [path: " (object->string r2) " create: 'maybe truncate: #t] (lambda (p) (display td p))) "
               "(check (fx> (string-length td) 0) => #t)))))\n"))
            (let ((env-sb (list (cons "GERBIL_PATH" gp)
                                (cons "TMPDIR" caller-tmp)
                                (cons "GERBIL_TEST_SANDBOX_ROOT" sb-root))))
              ;; Parallel isolated run: each test gets a distinct sandbox, cleaned completely after run
              (let-values (((rc _o) (run-gxtest-cli ["--no-cache" "--no-zygote" "--isolate" "--parallel" "2" t1 t2] env-sb)))
                (check rc => 0)
                (let ((td1 (call-with-input-file r1 read-line))
                      (td2 (call-with-input-file r2 read-line)))
                  (check (not (string=? td1 caller-tmp)) => #t)
                  (check (not (string=? td2 caller-tmp)) => #t)
                  (check (not (string=? td1 td2)) => #t)
                  (check (file-exists? td1) => #f)
                  (check (file-exists? td2) => #f)
                  (check (null? (dir-entries-all sb-root)) => #t)))
              ;; --no-sandbox inherits caller TMPDIR verbatim
              (let-values (((rc2 _o2) (run-gxtest-cli ["--no-cache" "--no-zygote" "--no-sandbox" t1] env-sb)))
                (check rc2 => 0)
                (check (call-with-input-file r1 read-line) => caller-tmp)))))))

    (test-case "flake quarantine (--retries=1) passes on retry, reports FLAKY, and NEVER publishes to CAS or local cache"
      (call-with-temporary-directory "magxt-flake-"
        (lambda (dir)
          (let* ((gp (path-expand "gp" dir))
                 (shared-cas (path-expand "cas" dir))
                 (counter-f (path-expand "counter.txt" dir))
                 (flaky-ss (path-expand "flaky-one-test.ss" dir))
                 (clean-ss (path-expand "clean-one-test.ss" dir)))
            (create-directory* gp)
            (create-directory* shared-cas)
            (write-text-file counter-f "0")
            ;; Fails on call 1, passes on call >= 2
            (write-text-file flaky-ss
              (string-append
               "(import :std/test)\n"
               "(export flaky-one-test)\n"
               "(def flaky-one-test (test-suite \"flaky\" (test-case \"flip\" "
               "(let* ((n (call-with-input-file " (object->string counter-f) " read)) "
               "       (n1 (fx1+ n))) "
               "(call-with-output-file [path: " (object->string counter-f) " create: 'maybe truncate: #t] "
               "  (lambda (p) (display n1 p))) "
               "(check (fx>= n1 2) => #t)))))\n"))
            (write-text-file clean-ss
              "(import :std/test)\n(export clean-one-test)\n(def clean-one-test (test-suite \"c\" (test-case \"ok\" (check 1 => 1))))\n")
            (let ((env-fl (list (cons "GERBIL_PATH" gp)
                                (cons "GERBIL_CAS_DIR" shared-cas))))
              ;; First run with --retries 1: attempt 0 fails (counter 0->1), retry 1 passes (counter 1->2) -> FLAKY (exit 0)!
              (let-values (((rc1 out1) (run-gxtest-cli ["--no-zygote" "--retries" "1" flaky-ss] env-fl)))
                (check rc1 => 0)
                (check (str-contains? out1 "FLAKY MODULES") => #t)
                (check (call-with-input-file counter-f read) => 2))
              ;; Second run WITHOUT --no-cache: MUST NOT be cached (counter MUST increment 2->3)!
              (let-values (((rc2 _out2) (run-gxtest-cli ["--no-zygote" flaky-ss] env-fl)))
                (check rc2 => 0)
                (check (call-with-input-file counter-f read) => 3))
              ;; Clean first-try pass DOES publish to CAS and hits [cas-cached] in a second agent!
              (let* ((gp2 (path-expand "gp2" dir))
                     (env-fl2 (list (cons "GERBIL_PATH" gp2)
                                    (cons "GERBIL_CAS_DIR" shared-cas))))
                (create-directory* gp2)
                (let-values (((rc3 _o3) (run-gxtest-cli ["--no-zygote" clean-ss] env-fl)))
                  (check rc3 => 0))
                (let-values (((rc4 out4) (run-gxtest-cli ["--no-zygote" clean-ss] env-fl2)))
                  (check rc4 => 0)
                  (check (str-contains? out4 "[cas-cached]") => #t))))))))

    (test-case "kernel-reclaimed flock(2) host slot pool coordinates 4 concurrent agents without deadlock and reclaims on SIGKILL"
      (when (zygote-supported?)
        (call-with-temporary-directory "magxt-js-"
          (lambda (dir)
            (let* ((slot-dir (path-expand "slots" dir))
                   (shared-cas (path-expand "cas" dir))
                   (t-ss (path-expand "agent-work-test.ss" dir))
                   (vp-f (path-expand "worker-vps.txt" dir)))
              (create-directory* slot-dir)
              (create-directory* shared-cas)
              ;; 1. Verify SIGKILL immediately frees kernel flock(2) slot (zero permanent token leak!)
              (let* ((gxi (path-expand "~~bin/gxi"))
                     (holder-ready (path-expand "holder-ready" dir))
                     (hold-expr
                      (string-append
                       "(import :std/os/zygote) "
                       "(let ((fd (zygote-lock-open " (object->string (string-append slot-dir "/s0")) "))) "
                       "  (when (fx>= fd 0) "
                       "    (call-with-output-file [path: " (object->string holder-ready) " create: 'maybe truncate: #t] (lambda (p) (display 1 p))) "
                       "    (thread-sleep! 30.0)))")))
                (using (holder (start-process! gxi [gxi "-e" hold-expr]
                                 gxexec: #t stdin-redirection: #f stderr-to-stdout: #t) : Process)
                  (unwind-protect!
                    (begin
                      ;; Wait until holder has acquired slot s0
                      (let wait-ready ((n 0))
                        (when (and (not (file-exists? holder-ready)) (fx< n 200))
                          (thread-sleep! 0.01)
                          (wait-ready (fx1+ n))))
                      (check (file-exists? holder-ready) => #t)
                      ;; Slot s0 MUST be locked while holder is alive
                      (check (gxtest-host-slot-try-acquire! slot-dir 1 0) => #f)
                      ;; SIGKILL holder -> kernel MUST release flock(2) immediately!
                      (zygote-kill-pid! (holder.pid) 9)
                      (holder.wait)
                      (let ((fd-after (gxtest-host-slot-try-acquire! slot-dir 1 0)))
                        (check (and (fixnum? fd-after) (fx>= fd-after 0)) => #t)
                        (when (and (fixnum? fd-after) (fx>= fd-after 0))
                          (zygote-fd-close fd-after))))
                    (holder.close))))
              ;; 2. Launch 4 concurrent independent gxtest agents (K=4 > H=2 host slots)
              ;;    sharing one GERBIL_HOST_SLOT_DIR & GERBIL_CAS_DIR:
              ;;    ALL 4 MUST complete cleanly with zero deadlock (self-token floor) and p1 VP clamp!
              (write-text-file t-ss
                (string-append
                 "(import :std/test)\n"
                 "(export agent-work-test)\n"
                 "(def agent-work-test (test-suite \"w\" (test-case \"vp\" "
                 "(thread-sleep! 0.03) "
                 "(check (fx= (##current-vm-processor-count) 1) => #t))))\n"))
              (let ((children
                     (let lp ((i 0) (acc []))
                       (if (fx>= i 4)
                         (reverse acc)
                         (let ((gp (path-expand (string-append "gp-" (number->string i)) dir)))
                           (create-directory* gp)
                           (lp (fx1+ i)
                               (cons (spawn-gxtest-cli
                                      ["--no-cache" "--no-zygote" "--isolate" "--parallel" "2" t-ss t-ss]
                                      (list (cons "GERBIL_PATH" gp)
                                            (cons "GAMBOPT" "p1")
                                            (cons "GERBIL_CAS_DIR" shared-cas)
                                            (cons "GERBIL_HOST_SLOT_DIR" slot-dir)
                                            (cons "GERBIL_HOST_CORES" "2")))
                                     acc)))))))
                (for-each
                  (lambda (ch)
                    (let-values (((rc out) (wait-gxtest-cli ch)))
                      (unless (fx= rc 0) (displayln "AGENT-FAIL: " out))
                      (check rc => 0)))
                  children)
                ;; Verify all host slots are cleanly released after all 4 agents exit
                (let ((fd0 (gxtest-host-slot-try-acquire! slot-dir 2 0))
                      (fd1 (gxtest-host-slot-try-acquire! slot-dir 2 1)))
                  (unwind-protect
                    (begin
                      (check (and (fixnum? fd0) (fx>= fd0 0)) => #t)
                      (check (and (fixnum? fd1) (fx>= fd1 0)) => #t))
                    (begin
                      (when (and (fixnum? fd0) (fx>= fd0 0)) (zygote-fd-close fd0))
                      (when (and (fixnum? fd1) (fx>= fd1 0)) (zygote-fd-close fd1)))))))))

    (test-case "Zygote server isolates per-job sandboxes, cleans dotfiles on reap, and releases host flock slots cleanly"
      (when (zygote-supported?)
        (call-with-temporary-directory "magxt-zyg-"
          (lambda (dir)
            (let* ((gp (path-expand "gp" dir))
                   (sb-root (path-expand "sbr" dir))
                   (slot-dir (path-expand "slots" dir))
                   (t1 (path-expand "zsb1-test.ss" dir))
                   (t2 (path-expand "zsb2-test.ss" dir))
                   (r1 (path-expand "z1.txt" dir))
                   (r2 (path-expand "z2.txt" dir)))
              (create-directory* gp)
              (create-directory* sb-root)
              (create-directory* slot-dir)
              (write-text-file t1
                (string-append
                 "(import :std/test)\n"
                 "(export zsb1-test)\n"
                 "(def zsb1-test (test-suite \"z1\" (test-case \"ok\" "
                 "(let ((td (getenv \"TMPDIR\" \"\"))) "
                 "(call-with-output-file [path: (path-expand \".zdot\" td) create: 'maybe truncate: #t] (lambda (p) (display 1 p))) "
                 "(call-with-output-file [path: " (object->string r1) " create: 'maybe truncate: #t] (lambda (p) (display td p))) "
                 "(check (fx> (string-length td) 0) => #t)))))\n"))
              (write-text-file t2
                (string-append
                 "(import :std/test)\n"
                 "(export zsb2-test)\n"
                 "(def zsb2-test (test-suite \"z2\" (test-case \"ok\" "
                 "(let ((td (getenv \"TMPDIR\" \"\"))) "
                 "(call-with-output-file [path: (path-expand \".zdot\" td) create: 'maybe truncate: #t] (lambda (p) (display 2 p))) "
                 "(call-with-output-file [path: " (object->string r2) " create: 'maybe truncate: #t] (lambda (p) (display td p))) "
                 "(check (fx> (string-length td) 0) => #t)))))\n"))
              (let ((env-z (list (cons "GERBIL_PATH" gp)
                                 (cons "GAMBOPT" "p1")
                                 (cons "GERBIL_TEST_SANDBOX_ROOT" sb-root)
                                 (cons "GERBIL_HOST_SLOT_DIR" slot-dir)
                                 (cons "GERBIL_HOST_CORES" "2"))))
                (let-values (((rc _o) (run-gxtest-cli ["--no-cache" "--parallel" "2" t1 t2] env-z)))
                  (check rc => 0)
                  (let ((td1 (call-with-input-file r1 read-line))
                        (td2 (call-with-input-file r2 read-line)))
                    (check (not (string=? td1 td2)) => #t)
                    (check (file-exists? td1) => #f)
                    (check (file-exists? td2) => #f)
                    (check (null? (dir-entries-all sb-root)) => #t))
                  ;; Verify Zygote server released every host flock slot cleanly (`inv_NoInheritedSlotFdLeak`)
                  (let ((fd0 (gxtest-host-slot-try-acquire! slot-dir 2 0))
                        (fd1 (gxtest-host-slot-try-acquire! slot-dir 2 1)))
                    (unwind-protect
                      (begin
                        (check (and (fixnum? fd0) (fx>= fd0 0)) => #t)
                        (check (and (fixnum? fd1) (fx>= fd1 0)) => #t))
                      (begin
                        (when (and (fixnum? fd0) (fx>= fd0 0)) (zygote-fd-close fd0))
                        (when (and (fixnum? fd1) (fx>= fd1 0)) (zygote-fd-close fd1))))))))))))))))
