;;; -*- Gerbil -*-
;;; Parallel native incremental base linkfile emission and cross-executable
;;; in-batch single-flight static object deduplication verification suite.
(import :std/test
        :std/misc/process
        :gerbil/expander
        :gerbil/compiler
        :gerbil/compiler/base
        :gerbil/compiler/driver)
(export parallel-linkfile-and-exe-static-dedup-test)

(def (with-temp-work-dir thunk)
  (let ((dir (create-temporary-directory
              [path: "/tmp/gerbil-link-dedup-test" permissions: #o700])))
    (unwind-protect
      (thunk dir)
      (when (file-exists? dir)
        (delete-file-or-directory dir #t)))))

(def (read-linker-info-sexp path)
  (call-with-input-file path
    (lambda (port)
      (let ((first (read-line port)))
        (and (equal? first "#ifdef ___LINKER_INFO")
             (read port))))))

(def (read-file-string path)
  (call-with-input-file path (cut read-line <> #f)))

(def (run-exe-stdout path)
  (run-process [path] coprocess: (cut read-line <> #f)))

(def (compile-fixture-c-files! dir count)
  (let ((gsc (path-expand "bin/gsc" (gerbil-home)))
        (cs []))
    (let lp ((i 0))
      (when (< i count)
        (let* ((name (string-append "linkfix_" (number->string i)))
               (scm (path-expand (string-append name ".scm") dir))
               (c (path-expand (string-append name ".c") dir)))
          (call-with-output-file scm
            (lambda (p)
              (parameterize ((current-output-port p))
                (displayln "(define (linkfix-fn-" i " x) (+ x " i "))")
                (when (> i 0)
                  (displayln "(define (linkfix-call-" i " x) (linkfix-fn-" (- i 1) " x))"))
                (displayln "(define linkfix-sym-" i " 'sym-" i ")")
                (displayln "(define linkfix-kw-" i " kw-" i ":)"))))
          (gsc-compile-to-c gsc ["-c" "-o" c "-module-ref" name "-linker-name" name scm])
          (set! cs (cons c cs))
          (lp (+ i 1)))))
    (reverse cs)))

(def parallel-linkfile-and-exe-static-dedup-test
  (test-suite "parallel-linkfile-and-exe-static-dedup"

    (test-case "parallel native base linkfile matches gsc -link linker-info and supports incremental chaining"
      (with-temp-work-dir
       (lambda (dir)
         (let* ((gsc (path-expand "bin/gsc" (gerbil-home)))
                (gambit-c (path-expand "lib/_gambit.c" (gerbil-home)))
                (cs (compile-fixture-c-files! dir 18))
                (native-out (path-expand "base_native_.c" dir))
                (gsc-out (path-expand "base_gsc_.c" dir))
                (child-scm (path-expand "child_mod.scm" dir))
                (child-c (path-expand "child_mod.c" dir))
                (child-link-native (path-expand "child_from_native_.c" dir))
                (child-link-gsc (path-expand "child_from_gsc_.c" dir)))
           (let-values (((e0 _h0 f0) (gsc-link-native-stats)))
             (gsc-link-incremental gsc gambit-c cs [] native-out [] "base_test_" #f #t)
             (let-values (((e1 _h1 f1) (gsc-link-native-stats)))
               (check (> e1 e0) => #t)
               (check (= f1 f0) => #t)))
           ;; Reference linkfile from external gsc -link
           (run-process [gsc "-link" "-l" gambit-c "-o" gsc-out "-linker-name" "base_test_"
                         "-nopreload" cs ...])
           (let ((nat-info (read-linker-info-sexp native-out))
                 (gsc-info (read-linker-info-sexp gsc-out)))
             (check (pair? nat-info) => #t)
             (check (pair? gsc-info) => #t)
             ;; Exact structural parity across all Gambit ___LINKER_INFO fields:
             ;; version, target, name, supply-modules, demand-modules, mods-and-flags,
             ;; symbols, keywords, globals-s-d, globals-s-nd, globals-ns, meta-info.
             (check (list-ref nat-info 0) => (list-ref gsc-info 0))
             (check (list-ref nat-info 1) => (list-ref gsc-info 1))
             (check (list-ref nat-info 2) => (list-ref gsc-info 2))
             (check (list-ref nat-info 3) => (list-ref gsc-info 3))
             (check (list-ref nat-info 4) => (list-ref gsc-info 4))
             (check (list-ref nat-info 5) => (list-ref gsc-info 5))
             (check (list-ref nat-info 6) => (list-ref gsc-info 6))
             (check (list-ref nat-info 7) => (list-ref gsc-info 7))
             (check (list-ref nat-info 8) => (list-ref gsc-info 8))
             (check (list-ref nat-info 9) => (list-ref gsc-info 9))
             (check (list-ref nat-info 10) => (list-ref gsc-info 10))
             (check (list-ref nat-info 11) => (list-ref gsc-info 11)))
           ;; Downstream incremental linking against native base linkfile works in BOTH
           ;; in-process `gsc-link-incremental` AND external `gsc -link -l`.
           (call-with-output-file child-scm
             (lambda (p)
               (display "(define (child-entry x) (linkfix-fn-0 x))\n" p)))
           (gsc-compile-to-c gsc ["-c" "-o" child-c "-module-ref" "child_mod" "-linker-name" "child_mod" child-scm])
           (gsc-link-incremental gsc native-out [] [child-c] child-link-native)
           (check (file-exists? child-link-native) => #t)
           (run-process [gsc "-link" "-l" native-out "-o" child-link-gsc child-c])
           (check (file-exists? child-link-gsc) => #t)))))

    (test-case "parallel native base linkfile fails closed on missing or non-Gambit input without leaving partial output"
      (with-temp-work-dir
       (lambda (dir)
         (let* ((gsc (path-expand "bin/gsc" (gerbil-home)))
                (gambit-c (path-expand "lib/_gambit.c" (gerbil-home)))
                (cs (compile-fixture-c-files! dir 16))
                (corrupt-c (path-expand "corrupt_header.c" dir))
                (plain-c (path-expand "plain_non_gambit.c" dir))
                (out-err (path-expand "should_not_corrupt_.c" dir))
                (out-fb (path-expand "fallback_plain_.c" dir)))
           (call-with-output-file corrupt-c
             (lambda (p) (display "#ifdef ___LINKER_INFO\n(((unterminated\n" p)))
           (call-with-output-file out-err
             (lambda (p) (display "SENTINEL-PRIOR-CONTENT" p)))
           ;; 1. Corrupt ___LINKER_INFO header: native fails closed, fallback `gsc -link`
           ;;    errors cleanly, and pre-existing valid output file is NOT clobbered/torn.
           (let-values (((e0 _h0 f0) (gsc-link-native-stats)))
             (let ((raised?
                    (with-catch (lambda (_) #t)
                      (lambda ()
                        (gsc-link-incremental gsc gambit-c (append cs [corrupt-c]) [] out-err [] #f #f #t)
                        #f))))
               (check raised? => #t)
               (let-values (((e1 _h1 f1) (gsc-link-native-stats)))
                 (check (= e1 e0) => #t)
                 (check (> f1 f0) => #t)))
             (check (read-file-string out-err) => "SENTINEL-PRIOR-CONTENT"))
           ;; 2. Plain non-Gambit C file: native fails closed and delegates to `gsc -link`.
           (call-with-output-file plain-c
             (lambda (p) (display "/* plain C file without ___LINKER_INFO */\n" p)))
           (let-values (((e0 _h0 f0) (gsc-link-native-stats)))
             (gsc-link-incremental gsc gambit-c (append cs [plain-c]) [] out-fb [] #f #f #t)
             (let-values (((e1 _h1 f1) (gsc-link-native-stats)))
               (check (= e1 e0) => #t)
               (check (> f1 f0) => #t)
               (check (file-exists? out-fb) => #t)))))))

    (test-case "cross-executable in-batch static object single-flight deduplicates shared modules"
      (with-temp-work-dir
       (lambda (dir)
         (let* ((libdir (path-expand "lib" dir))
                (bindir (path-expand "bin" dir))
                (orig-lp (load-path)))
           (create-directory* libdir)
           (create-directory* bindir)
           (unwind-protect
             (begin
               (add-load-path! libdir)
               (for-each
                (lambda (m)
                  (let ((src (path-expand (string-append m ".ss") dir)))
                    (call-with-output-file src
                      (lambda (p)
                        (parameterize ((current-output-port p))
                          (displayln "package: dedupbench")
                          (displayln "(export #t)")
                          (displayln "(def (compute-" m " x) (+ x " (if (equal? m "mod-a") 10 20) "))"))))
                    (compile-module src [output-dir: libdir invoke-gsc: #t optimize: #t debug: #f static: #t])))
                '("mod-a" "mod-b"))
               (for-each
                (lambda (k)
                  (let* ((ks (number->string k))
                         (src (path-expand (string-append "app" ks ".ss") dir)))
                    (call-with-output-file src
                      (lambda (p)
                        (parameterize ((current-output-port p))
                          (displayln "package: dedupbench")
                          (displayln "(import :dedupbench/mod-a :dedupbench/mod-b)")
                          (displayln "(export main)")
                          (displayln "(def (main . args) (displayln (+ (compute-mod-a " ks ") (compute-mod-b " ks "))))"))))
                    (compile-module src [output-dir: libdir invoke-gsc: #t optimize: #t debug: #f static: #t])))
                '(1 2 3 4))
               (let-values (((hits0 misses0) (gsc-exe-static-dedup-stats)))
                 (for-each
                  (lambda (k)
                    (let ((ks (number->string k)))
                      (compile-exe (path-expand (string-append "app" ks ".ss") dir)
                                   [output-dir: libdir
                                    invoke-gsc: #t
                                    output-file: (path-expand (string-append "app" ks) bindir)
                                    debug: #f
                                    parallel: #t
                                    gsc-options: '("-cc-options" "-Wno-unused")])))
                  '(1 2 3 4))
                 (execute-pending-compile-jobs!)
                 (let-values (((hits1 misses1) (gsc-exe-static-dedup-stats)))
                   ;; 2 shared modules across 4 sibling exes => 6 follower hits (3 per shared module)
                   (check (>= (- hits1 hits0) 6) => #t)
                   (check (>= (- misses1 misses0) 6) => #t)))
               (for-each
                (lambda (k)
                  (let* ((ks (number->string k))
                         (bin (path-expand (string-append "app" ks) bindir))
                         (out (run-exe-stdout bin)))
                    (check out => (string-append (number->string (+ k 10 k 20)) "\n"))))
                '(1 2 3 4)))
             (set-load-path! orig-lp))))))

    (test-case "cross-executable static dedup isolates distinct compiler flags"
      (with-temp-work-dir
       (lambda (dir)
         (let* ((libdir (path-expand "lib" dir))
                (bindir (path-expand "bin" dir))
                (orig-lp (load-path)))
           (create-directory* libdir)
           (create-directory* bindir)
           (unwind-protect
             (begin
               (add-load-path! libdir)
               (let ((shared-src (path-expand "shared.ss" dir)))
                 (call-with-output-file shared-src
                   (lambda (p)
                     (parameterize ((current-output-port p))
                       (displayln "package: flagiso")
                       (displayln "(export #t)")
                       (displayln "(def (val x) (* x 3))"))))
                 (compile-module shared-src [output-dir: libdir invoke-gsc: #t optimize: #t debug: #f static: #t]))
               (for-each
                (lambda (k)
                  (let* ((ks (number->string k))
                         (src (path-expand (string-append "bin" ks ".ss") dir)))
                    (call-with-output-file src
                      (lambda (p)
                        (parameterize ((current-output-port p))
                          (displayln "package: flagiso")
                          (displayln "(import :flagiso/shared)")
                          (displayln "(export main)")
                          (displayln "(def (main . args) (displayln (val " ks ")))"))))
                    (compile-module src [output-dir: libdir invoke-gsc: #t optimize: #t debug: #f static: #t])))
                '(1 2))
               (let-values (((hits0 misses0) (gsc-exe-static-dedup-stats)))
                 (compile-exe (path-expand "bin1.ss" dir)
                              [output-dir: libdir
                               invoke-gsc: #t
                               output-file: (path-expand "bin1" bindir)
                               debug: #f
                               parallel: #t
                               gsc-options: '("-cc-options" "-Wno-unused")])
                 (compile-exe (path-expand "bin2.ss" dir)
                              [output-dir: libdir
                               invoke-gsc: #t
                               output-file: (path-expand "bin2" bindir)
                               debug: #f
                               parallel: #t
                               gsc-options: '("-cc-options" "-Wno-shadow")])
                 (execute-pending-compile-jobs!)
                 (let-values (((hits1 misses1) (gsc-exe-static-dedup-stats)))
                   ;; Distinct -cc-options must NEVER alias on shared.scm
                   (check (= (- hits1 hits0) 0) => #t)
                   (check (>= (- misses1 misses0) 4) => #t)))
               (check (run-exe-stdout (path-expand "bin1" bindir)) => "3\n")
               (check (run-exe-stdout (path-expand "bin2" bindir)) => "6\n"))
             (set-load-path! orig-lp))))))

    (test-case "concurrent SMP parallel base linkfile emission is byte-deterministic"
      (with-temp-work-dir
       (lambda (dir)
         (let* ((gsc (path-expand "bin/gsc" (gerbil-home)))
                (gambit-c (path-expand "lib/_gambit.c" (gerbil-home)))
                (cs (compile-fixture-c-files! dir 20))
                (outs (map (lambda (i)
                             (path-expand (string-append "det_" (number->string i) "_.c") dir))
                           '(0 1 2 3)))
                (threads
                 (map (lambda (out)
                        (spawn
                         (lambda ()
                           (gsc-link-incremental gsc gambit-c cs [] out [] "det_base_" #f #t))))
                      outs)))
           (for-each thread-join! threads)
           (let ((ref (read-file-string (car outs))))
             (for-each
              (lambda (o)
                (let ((s (read-file-string o)))
                  ;; Strip line 2 (`; File: "det_N_.c"...`) which carries basename
                  (check (substring s (or (string-index s #\() 0) (string-length s))
                         =>
                         (substring ref (or (string-index ref #\() 0) (string-length ref)))))
              (cdr outs)))))))))
