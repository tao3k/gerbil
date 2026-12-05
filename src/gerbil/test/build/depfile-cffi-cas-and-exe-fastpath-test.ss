;;; -*- Gerbil -*-
;;; End-to-End Verification Suite (Model 63: Sound Compiler-Depfile `-MD -MF`
;;; C-FFI Object CAS & Stat-Validated `exe:` `zero-thread-clean?` Fastpath):
;;;   1. `cas-scm-has-c-ffi?` distinguishes real Gambit C-FFI forms from pure-Scheme
;;;      string literals containing `"#include"` (`inv_PureSchemeStringLiteralHitsDirectCas`).
;;;   2. `cas-parse-cc-depfile` parses multi-line `\\\n` continuations and `\ ` escaped
;;;      paths while failing closed on missing/malformed depfiles.
;;;   3. `cas-make-exe-obj-cache-hook` two-level C-FFI CAS:
;;;        - Refuses commit without depfile OR under mid-compile header race (`h-mt > o-mtime`)
;;;          (`inv_FfiCommitRequiresValidDepfileAndNoRace`);
;;;        - Commits with valid depfile and HITS when all headers are unchanged;
;;;        - MISSES fail-closed when ANY header changes content OR is deleted
;;;          (`inv_NoStaleFfiObjAfterHeaderEdit`).
;;;   4. Live `defbuild-script` + `exe:` with BOTH a real C-FFI `#include` module AND a
;;;      pure-Scheme `"#include"` string-literal module:
;;;        - Leaf `main.ss` edit hits CAS for BOTH the pure-Scheme string-literal module
;;;          AND the C-FFI module (only 1 `generate-executable-c`: `main`!);
;;;        - Editing the C header `.h` guarantees a C-FFI CAS MISS and fresh binary output.
;;;   5. Live `exe:` `.make-fastpath.db` (`make-fastpath-db-v2`) `zero-thread-clean?`
;;;      fastpath: persists `exe:` deps outside the 1.0s race window, stays 0-compile
;;;      NO-OP when clean, and STILL detects transitive library body edits cleanly.

(import :std/test
        :std/make/cas
        :std/os/pid
        :std/misc/ports
        :std/string/misc)
(export depfile-cffi-cas-and-exe-fastpath-test)

(def (make-temp-dir prefix)
  (let ((dir (path-expand (string-append prefix "-"
                                         (number->string (getpid)) "-"
                                         (number->string (inexact->exact (floor (* (real-time) 1000000)))))
                          "/tmp")))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((info (with-catch (lambda (_) #f) (lambda () (file-info path #f)))))
      (when info
        (if (eq? (file-info-type info) 'directory)
          (begin
            (for-each (lambda (name)
                        (unless (or (string=? name ".") (string=? name ".."))
                          (rm-rf! (path-expand name path))))
                      (directory-files [path: path ignore-hidden: #f]))
            (with-catch void (lambda () (delete-directory path))))
          (with-catch void (lambda () (delete-file path))))))))

(def (write-text! path text)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path
    (lambda (p) (display text p))))

(def (count-substr hay needle)
  (let ((n (string-length hay))
        (m (string-length needle)))
    (if (or (= m 0) (> m n))
      0
      (let lp ((i 0) (cnt 0))
        (if (> (+ i m) n)
          cnt
          (if (string=? (substring hay i (+ i m)) needle)
            (lp (+ i m) (+ cnt 1))
            (lp (+ i 1) cnt)))))))

(def (env-with-gerbil-path gp (cores 4))
  (let* ((base (let lp ((ks '("PATH" "HOME" "USER" "TMPDIR" "GERBIL_HOME"
                              "LIBRARY_PATH" "CPATH" "PKG_CONFIG_PATH"
                              "SDKROOT" "CC" "CFLAGS" "LDFLAGS")))
                 (if (null? ks)
                   '()
                   (let ((v (getenv (car ks) #f)))
                     (if v
                       (cons (string-append (car ks) "=" v) (lp (cdr ks)))
                       (lp (cdr ks)))))))
         (extra (list (string-append "GERBIL_PATH=" gp)
                      (string-append "GERBIL_BUILD_CORES=" (number->string cores)))))
    (append extra base)))

(def (run-cmd! prog args env cwd)
  (let* ((proc (open-process
                [path: prog
                 arguments: args
                 directory: cwd
                 environment: env
                 stdin-redirection: #f
                 stdout-redirection: #t
                 stderr-redirection: #t]))
         (out (read-all-as-string proc))
         (st (process-status proc)))
    (close-port proc)
    (values st out)))

(def depfile-cffi-cas-and-exe-fastpath-test
  (test-suite "Sound Depfile-Bound C-FFI CAS & Exe Zero-Thread-Clean Fastpath (Model 63)"

    (test-case "Model 63: `cas-scm-has-c-ffi?` ignores string-literal `#include` while catching Gambit C-FFI forms"
      (check (cas-scm-has-c-ffi? (string->utf8 "(define (emit-c) \"#include <stdio.h>\\n\")")) => #f)
      (check (cas-scm-has-c-ffi? (string->utf8 "(c-declare \"#include \\\"foo.h\\\"\")")) => #t)
      (check (cas-scm-has-c-ffi? (string->utf8 "(##c-declare \"static int x = 1;\")")) => #t)
      (check (cas-scm-has-c-ffi? (string->utf8 "(c-lambda (int) int \"foo\")")) => #t))

    (test-case "Model 63: `cas-parse-cc-depfile` and two-level C-FFI CAS enforce header digest, deletion, and anti-TOCTOU"
      (let ((tmp (make-temp-dir "dcf-ffi-cas")))
        (unwind-protect
          (let* ((cas (open-cas-store (path-expand "cas" tmp)))
                 (lease (cas-acquire-lease! cas))
                 (hits 0)
                 (misses 0)
                 (hook (cas-make-exe-obj-cache-hook
                        cas lease
                        on-hit: (lambda () (set! hits (+ hits 1)))
                        on-miss: (lambda () (set! misses (+ misses 1)))
                        workers: 2))
                 (lookup-fn (vector-ref hook 0))
                 (commit-fn (vector-ref hook 1))
                 (str-scm (path-expand "c_ast.scm" tmp))
                 (ffi-scm (path-expand "ffi_mod.scm" tmp))
                 (hdr (path-expand "sub dir/dcf_hdr.h" tmp))
                 (c-src (path-expand "ffi_mod.c" tmp))
                 (o-src (path-expand "ffi_mod.o" tmp))
                 (c-dst (path-expand "out.c" tmp))
                 (o-dst (path-expand "out.o" tmp))
                 (depf (path-expand "ffi_mod.o.d" tmp))
                 (bad-depf (path-expand "bad.d" tmp)))
            (unwind-protect
              (begin
                (write-text! str-scm "(define (emit-hdr) \"#include <stdint.h>\\n\")\n")
                (write-text! ffi-scm "(c-declare \"#include \\\"dcf_hdr.h\\\"\")\n")
                (write-text! hdr "#define M29_VAL 10\n")
                (write-text! c-src "/* fake c */\n")
                (write-text! o-src "obj-v1")
                ;; Pure-Scheme string-literal `#include` hits direct 1-step CAS with NO depfile!
                (commit-fn str-scm "dcf__c_ast" '() 'cc-v1 c-src o-src)
                (check (lookup-fn str-scm "dcf__c_ast" '() 'cc-v1 c-dst o-dst) => #t)
                (check hits => 1)

                ;; Escaped-space + line-continuation Makefile depfile parsing
                (let ((esc-hdr (string-append (path-expand "sub\\ dir/dcf_hdr.h" tmp))))
                  (write-text! depf (string-append o-src ": " c-src " \\\n  " esc-hdr "\n")))
                (write-text! bad-depf "no-colon-malformed\n")
                (check (cas-parse-cc-depfile bad-depf c-src) => #f)
                (let ((parsed (cas-parse-cc-depfile depf c-src)))
                  (check (list? parsed) => #t)
                  (check (length parsed) => 1)
                  (check (car parsed) => (path-normalize hdr)))

                ;; Anti-TOCTOU: if header mtime is NEWER than o-src mtime, commit MUST refuse fail-closed!
                (thread-sleep! 1.1)
                (write-text! hdr "#define M29_VAL 11\n")
                (commit-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-src o-src depf)
                (check (lookup-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-dst o-dst) => #f)

                ;; Normal compile where o-src mtime >= header mtime commits & HITS!
                (write-text! o-src "obj-v2")
                (commit-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-src o-src depf)
                (check (lookup-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-dst o-dst) => #t)
                (check (call-with-input-file o-dst read-all-as-string) => "obj-v2")

                ;; Editing header content by 1 byte MUST miss fail-closed!
                (thread-sleep! 1.1)
                (write-text! hdr "#define M29_VAL 12\n")
                (check (lookup-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-dst o-dst) => #f)

                ;; Re-committing with updated header hits again, then deleting header MUST miss!
                (write-text! o-src "obj-v3")
                (commit-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-src o-src depf)
                (check (lookup-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-dst o-dst) => #t)
                (delete-file hdr)
                (check (lookup-fn ffi-scm "dcf__ffi_mod" '() 'cc-v1 c-dst o-dst) => #f))
              (cas-release-lease! cas lease)))
          (rm-rf! tmp))))

    (test-case "Model 63: live `defbuild-script` + `exe:` caches C-FFI & string-literal modules, invalidates on `.h` edit, and reaches `zero-thread-clean?`"
      (let ((tmp (make-temp-dir "dcf-live")))
        (unwind-protect
          (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
                 (gp (path-expand "gp" tmp))
                 (env (env-with-gerbil-path gp 4))
                 (bin (path-expand "bin/dcf-app" gp))
                 (inc-dir (path-expand "inc" tmp))
                 (hdr (path-expand "dcf_live.h" inc-dir))
                 (cc-opt (string-append "-I" inc-dir))
                 (build-ss (path-expand "build.ss" tmp))
                 (fp-db-path (path-expand "lib/.make-fastpath.db" gp)))
            (create-directory* gp)
            (create-directory* inc-dir)
            (write-text! (path-expand "gerbil.pkg" tmp) "(package: dcflive)\n")
            (write-text! hdr "#define M29_LIVE_NUM 100\n")
            (write-text! (path-expand "c_ast.ss" tmp)
                         "(export emit-tag)\n(def (emit-tag) \"#include <stdio.h>\")\n")
            (write-text! (path-expand "ffi_mod.ss" tmp)
                         (string-append
                          "(import :std/ffi)\n"
                          "(export ffi-val)\n"
                          "(C-ffi-macrology)\n"
                          "(C-declare \"#include \\\"dcf_live.h\\\"\")\n"
                          "(def-C-lambda ffi-val () int \"___return(M29_LIVE_NUM);\")\n"))
            (write-text! (path-expand "main.ss" tmp)
                         "(import ./c_ast ./ffi_mod)\n(export main)\n(def (main . args) (displayln (list 'v1 (string-length (emit-tag)) (ffi-val))))\n")
            (write-text! build-ss
                         (string-append
                          "#!/usr/bin/env gxi\n"
                          "(import :std/build-script)\n"
                          "(defbuild-script\n"
                          "  '(\"c_ast\"\n"
                          "    (gxc: \"ffi_mod\" \"-cc-options\" " (object->string cc-opt) ")\n"
                          "    (exe: \"main\" bin: \"dcf-app\" \"-cc-options\" " (object->string cc-opt) ")))\n"))

            ;; 1. Cold build: populates CAS with BOTH pure-Scheme `c_ast` AND depfile-bound `ffi_mod`!
            (let-values (((st1 out1) (run-cmd! gxi (list build-ss) env tmp)))
              (check st1 => 0))
            (let-values (((rs1 rout1) (run-cmd! bin '() env tmp)))
              (check rs1 => 0)
              (check (string-trim-eol rout1) => "(v1 18 100)"))

            ;; 2. Leaf `main.ss` edit (`v1 -> v2`): BOTH `c_ast` AND `ffi_mod` MUST hit CAS!
            ;;    Only 1 `generate-executable-c` (`dcflive__main.c`), ZERO recompile of `ffi_mod` or `c_ast`!
            (thread-sleep! 1.1)
            (write-text! (path-expand "main.ss" tmp)
                         "(import ./c_ast ./ffi_mod)\n(export main)\n(def (main . args) (displayln (list 'v2 (string-length (emit-tag)) (ffi-val))))\n")
            (let-values (((st2 out2) (run-cmd! gxi (list build-ss) env tmp)))
              (check st2 => 0)
              (check (count-substr out2 "generate-executable-c") => 1)
              (check (count-substr out2 "ffi_mod.c") => 0)
              (check (count-substr out2 "c_ast.c") => 0))
            (let-values (((rs2 rout2) (run-cmd! bin '() env tmp)))
              (check rs2 => 0)
              (check (string-trim-eol rout2) => "(v2 18 100)"))

            ;; 3. Edit C header `dcf_live.h` (100 -> 250) + touch `main.ss` to trigger relink:
            ;;    `ffi_mod` MUST MISS C-FFI CAS fail-closed and recompile with updated header!
            (thread-sleep! 1.1)
            (write-text! hdr "#define M29_LIVE_NUM 250\n")
            (write-text! (path-expand "main.ss" tmp)
                         "(import ./c_ast ./ffi_mod)\n(export main)\n(def (main . args) (displayln (list 'v3 (string-length (emit-tag)) (ffi-val))))\n")
            (let-values (((st3 out3) (run-cmd! gxi (list build-ss) env tmp)))
              (check st3 => 0)
              (check (> (count-substr out3 "ffi_mod.c") 0) => #t)
              (check (count-substr out3 "c_ast.c") => 0))
            (let-values (((rs3 rout3) (run-cmd! bin '() env tmp)))
              (check rs3 => 0)
              (check (string-trim-eol rout3) => "(v3 18 250)"))

            ;; 4. Wait > 1.0s race window, run NO-OP #1 to populate `make-fastpath-db-v2` exe entry,
            ;;    verify `disk-exe` persisted, then verify NO-OP #2 stays 0-compile clean!
            (thread-sleep! 1.1)
            (let-values (((st4 out4) (run-cmd! gxi (list build-ss) env tmp)))
              (check st4 => 0)
              (check (count-substr out4 "... compile ") => 0))
            (let ((db-data (call-with-input-file fp-db-path read)))
              (check (car db-data) => 'make-fastpath-db-v2)
              (check (> (length (cadddr db-data)) 0) => #t))
            (let-values (((st5 out5) (run-cmd! gxi (list build-ss) env tmp)))
              (check st5 => 0)
              (check (count-substr out5 "... compile ") => 0))

            ;; 5. After `exe:` is cached in `.make-fastpath.db`, a body-only edit to `c_ast.ss`
            ;;    MUST STILL invalidate `exe:` cleanly (zero silent stale binary!) and skip `main` gxc!
            (thread-sleep! 1.1)
            (write-text! (path-expand "c_ast.ss" tmp)
                         "(export emit-tag)\n(def (emit-tag) \"#include <stdlib.h> /* long */\")\n")
            (let-values (((st6 out6) (run-cmd! gxi (list build-ss) env tmp)))
              (check st6 => 0)
              (check (count-substr out6 "... compile c_ast") => 1)
              (check (count-substr out6 "... compile main") => 0)
              (check (count-substr out6 "... compile exe main") => 1))
            (let-values (((rs6 rout6) (run-cmd! bin '() env tmp)))
              (check rs6 => 0)
              (check (string-trim-eol rout6) => "(v3 30 250)")))
          (rm-rf! tmp))))))
