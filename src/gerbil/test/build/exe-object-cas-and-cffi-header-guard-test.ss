;;; -*- Gerbil -*-
;;; Tests: Universal Zero-Config Executable Object CAS (`:std/make` +
;;; `:std/make/cas` + `compiler-graph.ss` + `gerbil/compiler/driver.ss`),
;;; Fail-Closed C-FFI `#include`/`c-declare` Bypass Guard, `gambuild-obj-config`
;;; CC-ABI Key Soundness, and Lazy CAS Lease Lifetime.
(import :std/test
        :std/make
        :std/make/cas
        :std/os/pid
        :std/io)
(export exe-object-cas-and-cffi-header-guard-test)

(def (make-temp-dir prefix)
  (let* ((base (or (getenv "TMPDIR" #f) "/tmp"))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-"
                              (number->string (##flonum->exact-int
                                               (fl* (time->seconds (current-time)) 1000000.0))))
               base)))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (if (eq? (file-type path) 'directory)
      (begin
        (for-each (lambda (f)
                    (unless (member f '("." ".."))
                      (rm-rf! (path-expand f path))))
                  (directory-files [path: path ignore-hidden: #f]))
        (delete-directory path))
      (delete-file path))))

(def (write-text! path str)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display str p))))

(def (count-substr hay needle)
  (let ((n (string-length hay))
        (m (string-length needle)))
    (let lp ((i 0) (cnt 0))
      (if (> (+ i m) n)
        cnt
        (if (string=? (substring hay i (+ i m)) needle)
          (lp (+ i m) (+ cnt 1))
          (lp (+ i 1) cnt))))))

(def (run-cmd! prog args (env #f) (dir #f))
  (let* ((settings
          [path: prog
           arguments: args
           directory: (or dir (current-directory))
           stdin-redirection: #f
           stdout-redirection: #t
           stderr-redirection: #t])
         (proc (open-process (if env (append settings [environment: env]) settings)))
         (out (read-line proc #f))
         (st (process-status proc)))
    (close-port proc)
    (values st (if (string? out) out ""))))

(def (env-with-gerbil-path gp (cores #f))
  (let* ((rest (filter (lambda (e)
                         (and (not (string=? (car e) "GERBIL_PATH"))
                              (or (not cores) (not (string=? (car e) "GERBIL_BUILD_CORES")))))
                       (get-environment-variables)))
         (base (cons (string-append "GERBIL_PATH=" gp)
                     (map (lambda (e) (string-append (car e) "=" (cdr e))) rest))))
    (if cores
      (cons (string-append "GERBIL_BUILD_CORES=" (number->string cores)) base)
      base)))

(def exe-object-cas-and-cffi-header-guard-test
  (test-suite "test :std/make universal executable object CAS and C-FFI header guard"

    (test-case "Model 59: `cas-scm-has-c-include?` detects `#include` & `c-declare` fail-closed"
      (check (cas-scm-has-c-include? (string->utf8 "(define (f x) (+ x 1))")) => #f)
      (check (cas-scm-has-c-include? (string->utf8 "(c-declare \"#include \\\"foo.h\\\"\")")) => #t)
      (check (cas-scm-has-c-include? (string->utf8 "(##c-declare \"static int x = 1;\")")) => #t)
      (check (cas-scm-has-c-include? (string->utf8 "/* #include <stdio.h> */")) => #t))

    (test-case "Model 59: `cas-make-exe-obj-cache-hook` atomic pair hit/miss, C-FFI bypass & batch lookup"
      (let ((tmp (make-temp-dir "eoc-hook")))
        (unwind-protect
          (let* ((cas (open-cas-store (path-expand "cas" tmp)))
                 (lease (cas-acquire-lease! cas))
                 (hits 0)
                 (misses 0)
                 (bypasses 0)
                 (hook (cas-make-exe-obj-cache-hook
                        cas lease
                        on-hit: (lambda () (set! hits (+ hits 1)))
                        on-miss: (lambda () (set! misses (+ misses 1)))
                        on-bypass: (lambda () (set! bypasses (+ bypasses 1)))
                        workers: 4))
                 (lookup-fn (vector-ref hook 0))
                 (commit-fn (vector-ref hook 1))
                 (batch-fn  (vector-ref hook 2))
                 (pure-scm (path-expand "pure.scm" tmp))
                 (ffi-scm  (path-expand "ffi.scm" tmp))
                 (c1 (path-expand "pure.c" tmp))
                 (o1 (path-expand "pure.o" tmp))
                 (c2 (path-expand "pure2.c" tmp))
                 (o2 (path-expand "pure2.o" tmp))
                 (fc (path-expand "ffi.c" tmp))
                 (fo (path-expand "ffi.o" tmp)))
            (unwind-protect
              (begin
                (write-text! pure-scm "(define (foo x) (+ x 1))\n")
                (write-text! ffi-scm  "(c-declare \"#include \\\"bar.h\\\"\")\n")
                (write-text! c1 "/* pure c */\n")
                (write-text! o1 "pure-obj-bytes")
                (write-text! fc "/* ffi c */\n")
                (write-text! fo "ffi-obj-bytes")
                ;; Initial miss + commit for pure module
                (check (lookup-fn pure-scm "m__pure" '() 'cc-v1 c2 o2) => #f)
                (check misses => 1)
                (commit-fn pure-scm "m__pure" '() 'cc-v1 c1 o1)
                ;; Second lookup with same CC sig MUST hit & materialize both .c and .o!
                (check (lookup-fn pure-scm "m__pure" '() 'cc-v1 c2 o2) => #t)
                (check hits => 1)
                (check (file-exists? c2) => #t)
                (check (file-exists? o2) => #t)
                ;; Changing CC sig MUST miss (`inv_ZeroStaleOrTornExeObjHit`)!
                (check (lookup-fn pure-scm "m__pure" '() 'cc-v2 c2 o2) => #f)
                ;; C-FFI `#include` module MUST bypass both commit and lookup (`inv_NoFfiIncludeModuleInCas`)!
                (commit-fn ffi-scm "m__ffi" '() 'cc-v1 fc fo)
                (check (lookup-fn ffi-scm "m__ffi" '() 'cc-v1 fc fo) => #f)
                (check bypasses => 1)
                ;; Batch lookup returns `(#t #f)` for `(pure, ffi)`
                (let ((c3 (path-expand "pure3.c" tmp))
                      (o3 (path-expand "pure3.o" tmp))
                      (fc3 (path-expand "ffi3.c" tmp))
                      (fo3 (path-expand "ffi3.o" tmp)))
                  (check (batch-fn (list (list pure-scm c3 o3 "m__pure")
                                         (list ffi-scm  fc3 fo3 "m__ffi"))
                                   '() 'cc-v1)
                         => '(#t #f))
                  (check (file-exists? c3) => #t)
                  (check (file-exists? o3) => #t)))
              (cas-release-lease! cas lease)))
          (rm-rf! tmp))))

    (test-case "Model 59: library-only `:std/make` NEVER eagerly creates CAS (`inv_LazyCasZeroStartupOnLibOnly`)"
      (let ((tmp (make-temp-dir "eoc-libonly")))
        (unwind-protect
          (let ((src (path-expand "src" tmp))
                (gp  (path-expand "gp" tmp)))
            (create-directory* src)
            (create-directory* gp)
            (write-text! (path-expand "gerbil.pkg" src) "(package: eoclib)\n")
            (write-text! (path-expand "a.ss" src) "(export a) (def a 1)\n")
            (write-text! (path-expand "build.ss" src)
              "(import :std/build-script)\n(defbuild-script '(\"a\"))\n")
            (let-values (((st out)
                          (run-cmd! (path-expand "~~bin/gxi")
                                    [(path-expand "build.ss" src)]
                                    (env-with-gerbil-path gp)
                                    src)))
              (check st => 0)
              (check (file-exists? (path-expand "cache/cas" gp)) => #f)))
          (rm-rf! tmp))))

    (test-case "Model 59: live 8-module `defbuild-script` + `exe:` skips ALL unchanged `.c`/`.o` on leaf edit"
      (let ((tmp (make-temp-dir "eoc-exe-incr")))
        (unwind-protect
          (let ((src (path-expand "src" tmp))
                (gp  (path-expand "gp" tmp))
                (env #f))
            (create-directory* src)
            (create-directory* gp)
            (set! env (env-with-gerbil-path gp 4))
            (write-text! (path-expand "gerbil.pkg" src) "(package: eocexe)\n")
            (write-text! (path-expand "m0.ss" src) "(export f0) (def (f0 x) (+ x 1))\n")
            (let lp ((i 1))
              (when (< i 8)
                (write-text! (path-expand (string-append "m" (number->string i) ".ss") src)
                  (string-append "(import ./m" (number->string (- i 1)) ")\n"
                                 "(export f" (number->string i) ")\n"
                                 "(def (f" (number->string i) " x) (+ (f" (number->string (- i 1)) " x) " (number->string i) "))\n"))
                (lp (+ i 1))))
            (write-text! (path-expand "main.ss" src)
              "(import ./m7)\n(export main)\n(def (main . args) (displayln (list 'v1 (f7 10))))\n")
            (write-text! (path-expand "build.ss" src)
              "(import :std/build-script)\n(defbuild-script '(\"m0\" \"m1\" \"m2\" \"m3\" \"m4\" \"m5\" \"m6\" \"m7\" (exe: \"main\" bin: \"eoc-bin\")))\n")
            ;; Cold build populates `<gp>/cache/cas`
            (let-values (((st1 out1) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st1 => 0)
              (check (file-exists? (path-expand "cache/cas" gp)) => #t)
              (let-values (((rst1 rout1) (run-cmd! (path-expand "bin/eoc-bin" gp) [] env src)))
                (check rst1 => 0)
                (check (count-substr rout1 "(v1 39)") => 1)))
            ;; Edit ONLY leaf `main.ss` -> m0..m7 MUST hit exe-obj CAS (ONLY 1 generate-executable-c!)
            (thread-sleep! 1.1)
            (write-text! (path-expand "main.ss" src)
              "(import ./m7)\n(export main)\n(def (main . args) (displayln (list 'v2 (f7 10))))\n")
            (let-values (((st2 out2) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st2 => 0)
              ;; Only `eocexe__main.c` generated (NOT m0..m7!)
              (check (count-substr out2 "generate-executable-c") => 1)
              ;; Only `main.c` + `__exe_.c` compiled to `.o` (`__exe.c` hits stub CAS under build-system!)
              (check (count-substr out2 "compile-executable-object") => 2)
              (let-values (((rst2 rout2) (run-cmd! (path-expand "bin/eoc-bin" gp) [] env src)))
                (check rst2 => 0)
                (check (count-substr rout2 "(v2 39)") => 1))))
          (rm-rf! tmp))))

    (test-case "Model 59: live C-FFI `#include` header edit NEVER serves stale `.o` in `exe:`"
      (let ((tmp (make-temp-dir "eoc-ffi-hdr")))
        (unwind-protect
          (let ((src (path-expand "src" tmp))
                (gp  (path-expand "gp" tmp))
                (env #f))
            (create-directory* src)
            (create-directory* gp)
            (set! env (env-with-gerbil-path gp 4))
            (write-text! (path-expand "gerbil.pkg" src) "(package: eochdr)\n")
            (write-text! (path-expand "val.h" src) "#define M25_HDR_VAL 10\n")
            (write-text! (path-expand "ffi-mod.ss" src)
              (string-append
               "(import :std/ffi)\n"
               "(export get-hdr-val)\n"
               "(C-ffi-macrology)\n"
               "(C-declare \"#include \\\"val.h\\\"\")\n"
               "(def-C-lambda get-hdr-val () int \"___return(M25_HDR_VAL);\")\n"))
            (write-text! (path-expand "main.ss" src)
              "(import ./ffi-mod)\n(export main)\n(def (main . args) (displayln (list 'hdr (get-hdr-val))))\n")
            (write-text! (path-expand "build.ss" src)
              (string-append
               "(import :std/build-script)\n"
               "(defbuild-script `((gxc: \"ffi-mod\" \"-cc-options\" \"-I" src "\")\n"
               "                   (exe: \"main\" bin: \"eoc-hdr-bin\" \"-cc-options\" \"-I" src "\")))\n"))
            ;; Cold build -> prints (hdr 10)
            (let-values (((st1 out1) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st1 => 0)
              (let-values (((rst1 rout1) (run-cmd! (path-expand "bin/eoc-hdr-bin" gp) [] env src)))
                (check rst1 => 0)
                (check (count-substr rout1 "(hdr 10)") => 1)))
            ;; Mutate ONLY external C header `val.h` + touch `main.ss` (ffi-mod.ss UNCHANGED!)
            (thread-sleep! 1.1)
            (write-text! (path-expand "val.h" src) "#define M25_HDR_VAL 99\n")
            (write-text! (path-expand "main.ss" src)
              "(import ./ffi-mod)\n(export main)\n(def (main . args) (displayln (list 'hdr-v2 (get-hdr-val))))\n")
            (let-values (((st2 out2) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st2 => 0)
              (let-values (((rst2 rout2) (run-cmd! (path-expand "bin/eoc-hdr-bin" gp) [] env src)))
                (check rst2 => 0)
                (check (count-substr rout2 "(hdr-v2 99)") => 1))))
          (rm-rf! tmp))))))
