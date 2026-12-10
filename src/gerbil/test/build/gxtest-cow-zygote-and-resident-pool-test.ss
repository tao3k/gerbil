;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Domain-semantic tests for Fail-Closed POSIX Copy-on-Write Test Zygote
;;; and Auto-Warm Resident Zygote Pool (`:std/os/zygote` + `gxtest`).

(import :std/test
        :std/io
        :std/io/tempfile
        :std/os/pid
        :std/os/process
        :std/os/zygote
        :gerbil/tools/gxtest)

(export gxtest-cow-zygote-and-resident-pool-test)

(def (write-text-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file path
    (lambda (p) (display content p))))

(def (gambopt-with-p1)
  (let ((cur (getenv "GAMBOPT" #f)))
    (if (and (string? cur) (> (string-length cur) 0))
      (string-append cur ",p1")
      "p1")))

(def (run-gxtest-cli args env-extras)
  (let* ((prog (path-expand "~~bin/gxtest"))
         (base-env (get-environment-variables))
         ;; Isolate nested gxtest from outer saturated host-scheduler / jobserver
         ;; unless explicitly overridden by env-extras.
         (defaults (list (cons "GERBIL_HOST_SCHEDULER" "0")
                         (cons "GERBIL_SHARED_JOBSERVER" "0")))
         (effective-extras
          (append env-extras
                  (filter (lambda (kv) (not (assoc (car kv) env-extras))) defaults)))
         (override-keys (cons "GERBIL_JOBSERVER" (map car effective-extras)))
         (filtered (filter (lambda (kv) (not (member (car kv) override-keys))) base-env))
         (full-env (map (lambda (kv) (string-append (car kv) "=" (cdr kv)))
                        (append effective-extras filtered))))
    (using (child (start-process! prog (cons prog args)
                    environment: full-env
                    gxexec: #t
                    stdin-redirection: #f
                    stderr-to-stdout: #t) : Process)
      (unwind-protect!
        (let* ((out (with-buffered-reader (r (child.stdout))
                      (let ((acc (open-output-u8vector)))
                        (let lp ()
                          (let ((b (r.read-u8)))
                            (if (eof-object? b)
                              (utf8->string (get-output-u8vector acc))
                              (begin (write-u8 b acc) (lp))))))))
               (res (child.wait)))
          (values (ProcessExit-code res) out))
        (child.close)))))

(def (shutdown-zygote-socket! sock-path)
  (let ((fd (zygote-unix-connect sock-path)))
    (when (fx>= fd 0)
      (unwind-protect
        (begin
          (zygote-fd-write-all fd "(shutdown)\n")
          (zygote-fd-read-line fd 2000))
        (zygote-fd-close fd)))))

(def gxtest-cow-zygote-and-resident-pool-test
  (test-suite "Fail-Closed POSIX CoW Test Zygote & Resident Pool"

    (test-case "native zygote primitives: OS thread count, stat signature, single-owner lock, sun_path bound"
      (check (boolean? (zygote-supported?)) => #t)
      (when (zygote-supported?)
        (check (fx> (zygote-os-thread-count) 0) => #t)
        (call-with-temporary-directory "zygote-prim-"
          (lambda (dir)
            (let* ((f (path-expand "watched.txt" dir))
                   (lk (path-expand "owner.lock" dir))
                   (watch (make-hash-table)))
              (write-text-file f "v1\n")
              (let ((s1 (zygote-stat-signature f)))
                (check (vector? s1) => #t)
                (check (fx= (vector-length s1) 4) => #t)
                (hash-put! watch f s1)
                (check (zygote-watch-table-stale? watch) => #f)
                ;; Mutate file -> watch table MUST immediately detect staleness
                (write-text-file f "v2-longer-content\n")
                (check (zygote-watch-table-stale? watch) => #t))
              ;; Single-owner flock LOCK_EX rejects concurrent second owner
              (let ((fd1 (zygote-lock-open lk)))
                (check (fx>= fd1 0) => #t)
                (unwind-protect
                  (check (fx< (zygote-lock-open lk) 0) => #t)
                  (zygote-fd-close fd1)))))))
      ;; Socket path must always stay well under macOS 104-byte sun_path ceiling
      (let-values (((sock lock) (gxtest-zygote-socket-paths '() #f)))
        (check (fx< (string-length sock) 100) => #t)
        (check (string-suffix? ".sock" sock) => #t)
        (check (string-suffix? ".lock" lock) => #t)))

    (test-case "FFI/actor/signal/httpd modules are strictly metadata-only & eligibility guards fail closed"
      (check (gxtest-zygote-ffi-or-side-effect-module? ':std/ffi) => #t)
      (check (gxtest-zygote-ffi-or-side-effect-module? ':std/actor/nursery) => #t)
      (check (gxtest-zygote-ffi-or-side-effect-module? ':std/os/signal) => #t)
      (check (gxtest-zygote-ffi-or-side-effect-module? ':std/net/httpd) => #t)
      (check (gxtest-zygote-ffi-or-side-effect-module? ':pkg/csrc/ffi-engine) => #t)
      (check (gxtest-zygote-ffi-or-side-effect-module? ':std/test) => #f)
      (check (gxtest-zygote-ffi-or-side-effect-module? ':std/iter) => #f)
      (check (gxtest-zygote-eligible? #t #f #f #f #f) => #f)
      (check (gxtest-zygote-eligible? #f #t #f #f #f) => #f)
      (check (gxtest-zygote-eligible? #f #f "/cg" #f #f) => #f)
      (check (gxtest-zygote-eligible? #f #f #f #t #f) => #f)
      (check (gxtest-zygote-eligible? #f #f #f #f "tok") => #f)
      (check (gxtest-zygote-eligible? #f #f #f #f #f #t) => #f)
      (check (gxtest-zygote-eligible? #f #f #f #f #f) => (zygote-supported?))
      (check (gxtest-gambopt-multi-proc? #f) => #f)
      (check (gxtest-gambopt-multi-proc? "") => #f)
      (check (gxtest-gambopt-multi-proc? "p1,l60,h1048576") => #f)
      (check (gxtest-gambopt-multi-proc? "~~lib=/tmp/p4,p1") => #f)
      (check (gxtest-gambopt-multi-proc? "p4") => #t)
      (check (gxtest-gambopt-multi-proc? "l60,p12,h524288") => #t))

    (test-case "live Resident CoW Fork-Zygote: distinct OS PIDs, warm reuse, stat invalidation on library edit, and clean shutdown"
      (when (zygote-supported?)
        (call-with-temporary-directory "zygote-live-"
          (lambda (dir)
            (let* ((libdir (path-expand "lib" dir))
                   (srcdir (path-expand "src" dir))
                   (lib-ss (path-expand "zdemo.ss" srcdir))
                   (t1 (path-expand "t1-test.ss" dir))
                   (t2 (path-expand "t2-test.ss" dir))
                   (pid1-file (path-expand "pid1.txt" dir))
                   (pid2-file (path-expand "pid2.txt" dir))
                   (val-file (path-expand "val.txt" dir))
                   (lp (string-append libdir ":" (or (getenv "GERBIL_LOADPATH" #f) "")))
                   (env-ex (list (cons "GERBIL_LOADPATH" lp)
                                 (cons "GAMBOPT" (gambopt-with-p1))))
                   (gxc-bin (path-expand "~~bin/gxc")))
              (create-directory* libdir)
              (create-directory* srcdir)
              ;; Compile v1 library into isolated libdir
              (write-text-file lib-ss "(export zdemo-val)\n(def (zdemo-val) 101)\n")
              (using (p (start-process! gxc-bin [gxc-bin "-d" libdir lib-ss]
                          gxexec: #t stdin-redirection: #f stderr-to-stdout: #t) : Process)
                (unwind-protect! (check (ProcessExit-code (p.wait)) => 0) (p.close)))
              (write-text-file t1
                (string-append
                 "(import :std/test :std/os/pid :zdemo)\n"
                 "(export t1-test)\n"
                 "(def t1-test (test-suite \"t1\" (test-case \"v\" "
                 "(call-with-output-file " (object->string pid1-file) " (lambda (p) (display (getpid) p))) "
                 "(call-with-output-file " (object->string val-file) " (lambda (p) (display (zdemo-val) p))) "
                 "(check (zdemo-val) => 101))))\n"))
              (write-text-file t2
                (string-append
                 "(import :std/test :std/os/pid :zdemo)\n"
                 "(export t2-test)\n"
                 "(def t2-test (test-suite \"t2\" (test-case \"v\" "
                 "(call-with-output-file " (object->string pid2-file) " (lambda (p) (display (getpid) p))) "
                 "(check (zdemo-val) => 101))))\n"))
              (let ((orig-lp (getenv "GERBIL_LOADPATH" #f)))
                (unwind-protect
                  (begin
                    (setenv "GERBIL_LOADPATH" lp)
                    (let-values (((sock _lock) (gxtest-zygote-socket-paths '() #f)))
                      (unwind-protect
                        (begin
                          ;; Run 1: auto-spawns Resident Zygote and forks two distinct OS PIDs
                          (let-values (((rc1 out1) (run-gxtest-cli ["--no-cache" "--parallel" "2" t1 t2] env-ex)))
                            (check rc1 => 0)
                            (check (file-exists? pid1-file) => #t)
                            (check (file-exists? pid2-file) => #t)
                            (let ((p1 (call-with-input-file pid1-file read))
                                  (p2 (call-with-input-file pid2-file read)))
                              (check (and (fixnum? p1) (fixnum? p2) (not (fx= p1 p2))) => #t))
                            (check (call-with-input-file val-file read) => 101))
                          ;; Verify resident Zygote is alive & single-threaded via ping
                          (let ((fd (zygote-unix-connect sock)))
                            (check (fx>= fd 0) => #t)
                            (unwind-protect
                              (begin
                                (check (zygote-fd-write-all fd "(ping)\n") => #t)
                                (let ((reply (call-with-input-string (zygote-fd-read-line fd 5000) read)))
                                  (check (car reply) => 'pong)
                                  (check (caddr reply) => 1)))
                              (zygote-fd-close fd)))
                          ;; Edit & recompile library to v2 (202): Resident Zygote MUST detect staleness & recycle!
                          (thread-sleep! 0.05)
                          (write-text-file lib-ss "(export zdemo-val)\n(def (zdemo-val) 202)\n")
                          (using (p (start-process! gxc-bin [gxc-bin "-d" libdir lib-ss]
                                      gxexec: #t stdin-redirection: #f stderr-to-stdout: #t) : Process)
                            (unwind-protect! (check (ProcessExit-code (p.wait)) => 0) (p.close)))
                          (write-text-file t1
                            (string-append
                             "(import :std/test :zdemo)\n"
                             "(export t1-test)\n"
                             "(def t1-test (test-suite \"t1\" (test-case \"v2\" "
                             "(call-with-output-file " (object->string val-file) " (lambda (p) (display (zdemo-val) p))) "
                             "(check (zdemo-val) => 202))))\n"))
                          (let-values (((rc2 _out2) (run-gxtest-cli ["--no-cache" t1] env-ex)))
                            (check rc2 => 0)
                            (check (call-with-input-file val-file read) => 202)))
                        (shutdown-zygote-socket! sock))))
                  (if orig-lp (setenv "GERBIL_LOADPATH" orig-lp) (setenv "GERBIL_LOADPATH")))))))))))
