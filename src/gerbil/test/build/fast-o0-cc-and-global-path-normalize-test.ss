;;; -*- Gerbil -*-
;;; Domain-semantic tests for:
;;;   1. Runtime-wide wait-free stat-validated `path-normalize` acceleration
;;;      (`__gerbil-path-normalize`, zero recursion via `##path-normalize`,
;;;      1/2/3-arg & error parity, symlink/inode freshness, 8-thread SMP soak).
;;;   2. Fail-closed Darwin integrated-assembler `-O0` C compiler selection
;;;      (`gsc-resolve-fast-o0-cc-plan`, `gsc-fast-o0-cc-sig`, CAS backend binding,
;;;      and live macro+runtime bundle compilation parity).

(import :std/test
        :std/error
        :std/io/tempfile
        :std/make
        :std/sync/barrier
        :gerbil/compiler)
(export fast-o0-cc-and-global-path-normalize-test)

(def (rm-rf! path)
  (when (file-exists? path)
    (delete-file-or-directory path #t)))

(def fast-o0-cc-and-global-path-normalize-test
  (test-suite "fast integrated-assembler -O0 C backend and runtime-wide path-normalize"

    (test-case "runtime-wide path-normalize installed with exact 1/2/3-arg, error, and symlink/inode parity"
      (check (eq? path-normalize __gerbil-path-normalize) => #t)
      (__clear-norm-path-cache!)
      (let* ((tmp (make-temporary-file-name "gpn-test"))
             (d1  (path-expand "dir1" tmp))
             (d2  (path-expand "dir2" tmp))
             (f1  (path-expand "a.ss" d1))
             (f2  (path-expand "a.ss" d2))
             (lnk (path-expand "cur" tmp))
             (via (path-expand "a.ss" lnk)))
        (unwind-protect
          (begin
            (create-directory* d1)
            (create-directory* d2)
            (call-with-output-file f1 (lambda (p) (display "(export)\n" p)))
            (call-with-output-file f2 (lambda (p) (display "(export)\n" p)))
            ;; 1. Exact 1-arg parity on miss and repeated cache hit
            (let ((raw (##path-normalize f1)))
              (check (path-normalize f1) => raw)
              (check (path-normalize f1) => raw)
              (check (path-normalize (string-append d1 "//./a.ss")) => raw))
            ;; 2. Exact 2-arg and 3-arg parity vs raw ##path-normalize
            (check (path-normalize f1 #t) => (##path-normalize f1 #t))
            (check (path-normalize f1 #f) => (##path-normalize f1 #f))
            (check (path-normalize "a.ss" #f (string-append d1 "/"))
                   => (##path-normalize "a.ss" #f (string-append d1 "/")))
            (check (path-normalize "a.ss" #t (string-append d1 "/"))
                   => (##path-normalize "a.ss" #t (string-append d1 "/")))
            ;; 3. Non-string argument fails closed with Gambit type exception
            (check-exception (path-normalize 12345) true)
            ;; 4. Missing intermediate directory fails closed with no-such-file-or-directory
            (check-exception
             (path-normalize (path-expand "no-such-dir/leaf.ss" tmp))
             (lambda (e)
               (or (no-such-file-or-directory-exception? e)
                   (and (RuntimeException? e)
                        (no-such-file-or-directory-exception? (RuntimeException-exception e))))))
            ;; 5. Ancestor symlink retarget invalidates stale cached norm immediately
            (create-symbolic-link d1 lnk)
            (let ((n1 (path-normalize via)))
              (check n1 => (##path-normalize f1))
              (delete-file lnk)
              (create-symbolic-link d2 lnk)
              (check (path-normalize via) => (##path-normalize f2)))
            ;; 6. 8-thread concurrent SMP stress across global path-normalize
            (let* ((n-threads 8)
                   (bar (make-barrier n-threads))
                   (expected (##path-normalize f1))
                   (threads
                    (let lp ((i 0) (acc '()))
                      (if (fx>= i n-threads)
                        acc
                        (lp (fx1+ i)
                            (cons (spawn
                                   (lambda ()
                                     (barrier-post! bar)
                                     (barrier-wait! bar)
                                     (let loop ((k 0) (ok? #t))
                                       (if (fx>= k 200)
                                         ok?
                                         (let ((got (path-normalize f1)))
                                           (when (fx= (fxand k 63) 0)
                                             (path-normalize f1 #t))
                                           (loop (fx1+ k) (and ok? (equal? got expected))))))))
                                  acc))))))
              (for-each (lambda (th) (check (thread-join! th) => #t)) threads)))
          (rm-rf! tmp))))

    (test-case "gsc-resolve-fast-o0-cc-plan enforces opt-level, opt-out, ABI flags, and fail-closed guards"
      (let ((gcc-base '("-O1" "-fexpensive-optimizations" "-fno-gcse"
                        "-pipe" "-fschedule-insns2" "-fmodulo-sched"
                        "-freschedule-modulo-scheduled-loops" "-foptimize-sibling-calls"
                        "-fipa-ra" "-fmove-loop-invariants" "-ftrack-macro-expansion=0"
                        "-fno-var-tracking"
                        "-Wdisabled-optimization" "-fwrapv" "-fno-strict-aliasing"
                        "-fPIC" "-fno-common" "-std=c23"
                        "-D___SINGLE_HOST" "-D___INLINE_JUMPS" "-D___TRUST_C_TCO"
                        "-I/opt/test/include")))
        ;; 1. Explicit opt-out env var always disables fast backend
        (check (gsc-resolve-fast-o0-cc-plan
                "gcc" gcc-base '("-O0") '() "mod~1.c"
                '("GERBIL_FAST_CC=off"))
               => #f)
        (check (gsc-resolve-fast-o0-cc-plan
                "gcc" gcc-base '("-O0") '() "mod~1.c"
                '("GERBIL_FAST_CC=0"))
               => #f)
        ;; 2. Production -O1 / -O2 compiles NEVER downgrade to -O0
        (check (gsc-resolve-fast-o0-cc-plan
                "gcc" gcc-base '() '() "mod~0.c" '())
               => #f)
        (check (gsc-resolve-fast-o0-cc-plan
                "gcc" gcc-base '("-O0" "-O2") '() "mod~0.c" '())
               => #f)
        ;; 3. Non-GCC configured compiler is left untouched
        (check (gsc-resolve-fast-o0-cc-plan
                "clang" gcc-base '("-O0") '() "mod~1.c" '())
               => #f)
        ;; 4. Non-.c extension fails closed
        (check (gsc-resolve-fast-o0-cc-plan
                "gcc" gcc-base '("-O0") '() "mod.cc" '())
               => #f)
        ;; 5. Unsafe user/meta flags fail closed
        (for-each
          (lambda (bad-flag)
            (check (gsc-resolve-fast-o0-cc-plan
                    "gcc" gcc-base (list "-O0" bad-flag) '() "mod~1.c" '())
                   => #f))
          '("-fsanitize=address" "-flto" "-Wa,--fatal-warnings" "-specs=custom.spec"
            "-fprofile-generate" "-fcustom-gcc-only-flag" "-B/tmp/bin"))
        ;; 6. On Darwin (enabled by default unless GERBIL_FAST_CC=off, resolved dynamically
        ;;    from PATH without hardcoded absolute paths), effective -O0 strips GCC-only
        ;;    scheduling/debug flags, preserves ABI -D___* / -std=c23 / -fPIC / -I*,
        ;;    and distinguishes CAS backend sigs across opt-out toggles.
        (cond-expand
          (darwin
           (let ((plan (gsc-resolve-fast-o0-cc-plan
                        "gcc" gcc-base
                        '("-D___DYNAMIC" "-O0" "-D___SINGLE_HOST_LIMIT=512") '()
                        "mod~1.c" '())))
             (when plan
               (check (string? (car plan)) => #t)
               (check (equal? (path-strip-directory (car plan)) "clang") => #t)
               (let ((flags (cadr plan)))
                 (check (car flags) => "-O0")
                 (check (and (member "-D___SINGLE_HOST" flags) #t) => #t)
                 (check (and (member "-D___TRUST_C_TCO" flags) #t) => #t)
                 (check (and (member "-std=c23" flags) #t) => #t)
                 (check (and (member "-fPIC" flags) #t) => #t)
                 (check (and (member "-I/opt/test/include" flags) #t) => #t)
                 (check (member "-fschedule-insns2" flags) => #f)
                 (check (member "-fmodulo-sched" flags) => #f)
                 (check (member "-fno-var-tracking" flags) => #f)
                 (check (member "-fexpensive-optimizations" flags) => #f)
                 (check (member "-fno-gcse" flags) => #f)
                 (check (member "-O1" flags) => #f))
               ;; CAS key backend tag distinguishes default-enabled vs GERBIL_FAST_CC=off
               (let ((cfg (list "gcc" gcc-base)))
                 (check (gsc-fast-o0-cc-sig cfg '("-O0") '()) => (car plan))
                 (check (gsc-fast-o0-cc-sig cfg '("-O0") '("GERBIL_FAST_CC=off")) => #f)
                 (check (gsc-fast-o0-cc-sig cfg '("-O1") '()) => #f)))))
          (else (void)))))

    (test-case "live macro+runtime package bundle builds and executes cleanly under fast -O0 backend"
      (let* ((tmp    (make-temporary-file-name "fast-o0-pkg"))
             (srcdir (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp))
             (cur-lp (load-path)))
        (unwind-protect
          (begin
            (create-directory* srcdir)
            (create-directory* libdir)
            (call-with-output-file (path-expand "gerbil.pkg" srcdir)
              (lambda (p) (display "(package: fasto0test)\n" p)))
            (call-with-output-file (path-expand "macros.ss" srcdir)
              (lambda (p)
                (display "(export def-adder)\n" p)
                (display "(defrules def-adder () ((_ name k) (def (name (x : :fixnum)) => :fixnum (fx+ x k))))\n" p)))
            (call-with-output-file (path-expand "main.ss" srcdir)
              (lambda (p)
                (display "(import ./macros)\n" p)
                (display "(export add-ten)\n" p)
                (display "(def-adder add-ten 10)\n" p)))
            (make '((gxc: "macros" "-cc-options" "-O0")
                    (gxc: "main" "-cc-options" "-O0"))
                  srcdir: srcdir
                  libdir: libdir
                  optimize: #t
                  parallelize: #t)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" libdir)) => #t)
            (add-load-path! libdir)
            (let ((res (eval '(begin (import :fasto0test/main) (add-ten 32)))))
              (check res => 42)))
          (set-load-path! cur-lp)
          (rm-rf! tmp))))))
