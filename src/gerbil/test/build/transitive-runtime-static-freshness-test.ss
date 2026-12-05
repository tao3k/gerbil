;;; -*- Gerbil -*-
;;; End-to-End Verification Suite (Model 62: Transitive Runtime-Static
;;; Freshness for `exe:` Targets & Sound `skip-gxc?` Fast Exe Relink):
;;;   1. Direct library body-only edit under early-cutoff: `lib` rebuilds
;;;      (`static/*.scm` updates while `.ssi`/`.ssxi.ss` preserve mtime);
;;;      `exe:` MUST relink using `skip-gxc?` (no `... compile main`) and print
;;;      the exact updated result (`inv_NoSilentStaleExecutable`,
;;;      `inv_TransitiveBodyEditUsesFastSkipGxc`).
;;;   2. 16-deep transitive chain (`m00 -> m01 -> ... -> m15 -> main -> exe`):
;;;      editing ONLY `m00.ss` body rebuilds `m00`, skips ALL `m01..m15` via
;;;      early cutoff (`inv_LibEarlyCutoffPreserved`), skips `gxc-compile` on
;;;      `main` (`skip-gxc?`), relinks `exe:` after waiting on `m00`, and prints
;;;      the exact updated result (`115` vs `16`).
;;;   3. Clean 0-edit build after `skip-gxc?` relink is a strict NO-OP
;;;      (`inv_ZeroEditExeNoOpPreserved`: zero `... compile` / zero relink).
;;;   4. Direct compile-time macro/interface edit, `main.ss` edit, and static
;;;      `(include "inc.ss")` edit MUST disable `skip-gxc?` and run full
;;;      `... compile main` (`inv_DirectIfaceOrMainEditRunsFullGxc`).

(import :std/test
        :std/os/pid
        :std/misc/ports
        :std/string/misc)
(export transitive-runtime-static-freshness-test)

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

(def (two-digit n)
  (if (< n 10)
    (string-append "0" (number->string n))
    (number->string n)))

(def transitive-runtime-static-freshness-test
  (test-suite "Transitive Runtime-Static Freshness & Sound skip-gxc? Exe Relink (Model 62)"

    (test-case "Model 62: 16-deep chain body-only root edit skips m01..m15 & main gxc-compile, relinks fresh binary, and preserves 0-edit NO-OP"
      (let ((tmp (make-temp-dir "trf-chain")))
        (unwind-protect
          (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
                 (gp (path-expand "gp" tmp))
                 (env (env-with-gerbil-path gp 4))
                 (bin (path-expand "bin/chain-app" gp))
                 (build-ss (path-expand "build.ss" tmp)))
            (create-directory* gp)
            (write-text! (path-expand "gerbil.pkg" tmp) "(package: trfchain)\n")
            (write-text! (path-expand "inc.ss" tmp) "(def +inc-val+ 0)\n")
            ;; m00..m15 linear chain + macro in m15
            (write-text! (path-expand "m00.ss" tmp)
                         "(export f00)\n(def (f00 x) (+ x 1))\n")
            (let lp ((i 1))
              (when (< i 16)
                (let ((cur (two-digit i))
                      (prev (two-digit (- i 1))))
                  (write-text!
                   (path-expand (string-append "m" cur ".ss") tmp)
                   (if (= i 15)
                     (string-append "(import ./m" prev ")\n"
                                    "(export f" cur " wrap15)\n"
                                    "(defrule (wrap15 e) (+ e 10))\n"
                                    "(def (f" cur " x) (+ (f" prev " x) 1))\n")
                     (string-append "(import ./m" prev ")\n"
                                    "(export f" cur ")\n"
                                    "(def (f" cur " x) (+ (f" prev " x) 1))\n"))))
                (lp (+ i 1))))
            (write-text! (path-expand "main.ss" tmp)
                         "(import ./m15)\n(export main)\n(include \"inc.ss\")\n(def (main . args) (displayln (+ (wrap15 (f15 0)) +inc-val+)))\n")
            (write-text! build-ss
                         (string-append
                          "#!/usr/bin/env gxi\n"
                          "(import :std/build-script)\n"
                          "(defbuild-script\n"
                          "  '(\"m00\" \"m01\" \"m02\" \"m03\" \"m04\" \"m05\" \"m06\" \"m07\"\n"
                          "    \"m08\" \"m09\" \"m10\" \"m11\" \"m12\" \"m13\" \"m14\" \"m15\"\n"
                          "    (exe: \"main\" bin: \"chain-app\")))\n"))

            ;; 1. Cold build: 16 + 10 + 0 = 26
            (let-values (((st1 out1) (run-cmd! gxi (list build-ss) env tmp)))
              (check st1 => 0)
              (check (> (count-substr out1 "... compile main") 0) => #t)
              (check (> (count-substr out1 "... compile exe main") 0) => #t))
            (let-values (((rs1 rout1) (run-cmd! bin '() env tmp)))
              (check rs1 => 0)
              (check (string-trim-eol rout1) => "26"))

            ;; Ensure distinct filesystem mtime second before incremental edits
            (thread-sleep! 1.1)

            ;; 2. Transitive root body-only edit in m00.ss (+ x 1 -> + x 100):
            ;;    m00 rebuilds, m01..m15 early-cutoff skipped, main gxc-compile skipped,
            ;;    exe relinks and prints 115 + 10 + 0 = 125!
            (write-text! (path-expand "m00.ss" tmp)
                         "(export f00)\n(def (f00 x) (+ x 100))\n")
            (let-values (((st2 out2) (run-cmd! gxi (list build-ss) env tmp)))
              (check st2 => 0)
              (check (count-substr out2 "... compile m00") => 1)
              (check (count-substr out2 "... compile m01") => 0)
              (check (count-substr out2 "... compile m15") => 0)
              (check (count-substr out2 "... compile main") => 0)
              (check (count-substr out2 "... compile exe main") => 1))
            (let-values (((rs2 rout2) (run-cmd! bin '() env tmp)))
              (check rs2 => 0)
              (check (string-trim-eol rout2) => "125"))

            ;; 3. Clean 0-edit build immediately after skip-gxc? relink MUST be a strict NO-OP!
            (let-values (((st3 out3) (run-cmd! gxi (list build-ss) env tmp)))
              (check st3 => 0)
              (check (count-substr out3 "... compile ") => 0))

            (thread-sleep! 1.1)

            ;; 4. Direct library body-only edit in m15.ss (+ ... 1 -> + ... 5):
            ;;    m15 rebuilds, main gxc-compile skipped, exe relinks and prints 129!
            (write-text! (path-expand "m15.ss" tmp)
                         "(import ./m14)\n(export f15 wrap15)\n(defrule (wrap15 e) (+ e 10))\n(def (f15 x) (+ (f14 x) 5))\n")
            (let-values (((st4 out4) (run-cmd! gxi (list build-ss) env tmp)))
              (check st4 => 0)
              (check (count-substr out4 "... compile m15") => 1)
              (check (count-substr out4 "... compile main") => 0)
              (check (count-substr out4 "... compile exe main") => 1))
            (let-values (((rs4 rout4) (run-cmd! bin '() env tmp)))
              (check rs4 => 0)
              (check (string-trim-eol rout4) => "129"))

            (thread-sleep! 1.1)

            ;; 5. Direct compile-time macro/interface edit in m15.ss (wrap15: + e 10 -> + e 200):
            ;;    skip-gxc? MUST be disabled -> `... compile main` MUST run -> prints 319!
            (write-text! (path-expand "m15.ss" tmp)
                         "(import ./m14)\n(export f15 wrap15)\n(defrule (wrap15 e) (+ e 200))\n(def (f15 x) (+ (f14 x) 5))\n")
            (let-values (((st5 out5) (run-cmd! gxi (list build-ss) env tmp)))
              (check st5 => 0)
              (check (count-substr out5 "... compile m15") => 1)
              (check (count-substr out5 "... compile main") => 1)
              (check (count-substr out5 "... compile exe main") => 1))
            (let-values (((rs5 rout5) (run-cmd! bin '() env tmp)))
              (check rs5 => 0)
              (check (string-trim-eol rout5) => "319"))

            (thread-sleep! 1.1)

            ;; 6. Static `(include "inc.ss")` edit while main.ss is untouched:
            ;;    skip-gxc? MUST be disabled -> `... compile main` MUST run -> prints 326!
            (write-text! (path-expand "inc.ss" tmp) "(def +inc-val+ 7)\n")
            (let-values (((st6 out6) (run-cmd! gxi (list build-ss) env tmp)))
              (check st6 => 0)
              (check (count-substr out6 "... compile main") => 1)
              (check (count-substr out6 "... compile exe main") => 1))
            (let-values (((rs6 rout6) (run-cmd! bin '() env tmp)))
              (check rs6 => 0)
              (check (string-trim-eol rout6) => "326"))

            (thread-sleep! 1.1)

            ;; 7. Direct edit of main.ss:
            ;;    skip-gxc? MUST be disabled -> `... compile main` MUST run -> prints 1326!
            (write-text! (path-expand "main.ss" tmp)
                         "(import ./m15)\n(export main)\n(include \"inc.ss\")\n(def (main . args) (displayln (+ 1000 (wrap15 (f15 0)) +inc-val+)))\n")
            (let-values (((st7 out7) (run-cmd! gxi (list build-ss) env tmp)))
              (check st7 => 0)
              (check (count-substr out7 "... compile main") => 1)
              (check (count-substr out7 "... compile exe main") => 1))
            (let-values (((rs7 rout7) (run-cmd! bin '() env tmp)))
              (check rs7 => 0)
              (check (string-trim-eol rout7) => "1326")))
          (rm-rf! tmp))))))
