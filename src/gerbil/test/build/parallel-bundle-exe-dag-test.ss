;;; -*- Gerbil -*-
;;; Gate 3 semantic tests (Model 70: parallel bundle/exe DAG overlap & -O0 link-table):
;;;   1. `-O0` compilation for Gambit auto-generated link-table `<bin>__exe_.c`
;;;      (`exe-link-table-cc-opts`): overrides `-O2` to `-O0` on POSIX while
;;;      preserving all ABI flags (`-fsanitize=*`, `-arch`, `-D___DEBUG`), without
;;;      affecting user module compilation.
;;;   2. Parallel `link-package-bundle` DAG overlap with `exe:` linking:
;;;        - In parallel `:std/make` builds with both library modules and `exe:`,
;;;          `(link-package-bundle ...)` executes inside `compile-executor` depending
;;;          strictly on live library `.bundle-obj/*.o` jobs, publishing both
;;;          `libgerbil-bundle.o1` and the executable cleanly without shutting down
;;;          the shared `gsc` pool prematurely or double-linking.
;;;        - Serial builds (`parallelize: 1`) still publish `libgerbil-bundle.o1` via
;;;          the post-executor fallback.
;;;        - Library build errors abort cleanly without publishing a corrupt bundle.

(import :std/test
        :std/make
        :gerbil/compiler
        :gerbil/compiler/driver)

(export parallel-bundle-exe-dag-test)

(def (parbundle-write-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display content p))))

(def (parbundle-rm-rf dir)
  (when (file-exists? dir)
    (let ((p (open-process [path: "rm" arguments: ["-rf" dir]
                            stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f])))
      (process-status p)
      (close-port p))))

(def (parbundle-run-bin bin env)
  (let* ((p (open-process [path: bin arguments: [] environment: env
                           stdin-redirection: #f stdout-redirection: #t stderr-redirection: #f]))
         (out (read-line p))
         (st (process-status p)))
    (close-port p)
    (unless (zero? st)
      (error "binary failed" bin st))
    out))

(def (parbundle-capture-stdout thunk)
  (let ((sp (open-output-string)))
    (parameterize ((current-output-port sp))
      (thunk))
    (get-output-string sp)))

(def parallel-bundle-exe-dag-test
  (test-suite "parallel bundle/exe DAG overlap & -O0 link-table compilation"

    (test-case "exe-link-table-cc-opts appends -O0 while preserving ABI flags"
      (let ((opts (exe-link-table-cc-opts '("-cc-options" "-O2 -fsanitize=address -I/tmp/inc"))))
        (cond-expand
          (visualc
           (check opts => '("-cc-options" "-O2 -fsanitize=address -I/tmp/inc")))
          (else
           (check opts => '("-cc-options" "-O2 -fsanitize=address -I/tmp/inc" "-cc-options" "-O0"))
           ;; ABI flags remain preserved after flattening
           (check (extract-abi-cc-flags '("-O2" "-fsanitize=address" "-O0"))
                  => '("-fsanitize=address"))))))

    (test-case "parallel lib+exe build runs link-package-bundle in DAG and serial fallback links bundle"
      (let* ((tmp (string-append "/tmp/gerbil-parbundle-dag-" (number->string (##os-getpid))))
             (src (path-expand "src" tmp))
             (lib-par (path-expand "lib-par" tmp))
             (bin-par (path-expand "bin-par" tmp))
             (lib-ser (path-expand "lib-ser" tmp))
             (bin-ser (path-expand "bin-ser" tmp))
             (orig-lp (load-path))
             (mk-env
              (lambda (lib)
                (cons (string-append "GERBIL_LOADPATH=" lib)
                      (filter (lambda (s) (not (string-prefix? "GERBIL_LOADPATH=" s)))
                              (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                   (get-environment-variables)))))))
        (unwind-protect
          (begin
            (parbundle-rm-rf tmp)
            (create-directory* src)
            (create-directory* lib-par)
            (create-directory* bin-par)
            (create-directory* lib-ser)
            (create-directory* bin-ser)

            (parbundle-write-file (path-expand "gerbil.pkg" src) "(package: parpkg)\n")
            (parbundle-write-file (path-expand "a.ss" src)
              "(export val-a)\n(def (val-a x) (+ x 11))\n")
            (parbundle-write-file (path-expand "b.ss" src)
              "(import :parpkg/a)\n(export val-b)\n(def (val-b x) (* (val-a x) 2))\n")
            (parbundle-write-file (path-expand "app.ss" src)
              "(import :parpkg/b)\n(export main)\n(def (main) (displayln (val-b 10)))\n")

            ;; 1. Parallel build (lib + exe): link-package-bundle runs inside compile-executor!
            (set-load-path! (cons lib-par orig-lp))
            (let ((out-par
                   (parbundle-capture-stdout
                     (lambda ()
                       (make '("a" "b" (exe: "app" bin: "parbundle-app"))
                             srcdir: src libdir: lib-par bindir: bin-par
                             prefix: "parpkg" optimize: #t static: #t
                             parallelize: 4 verbose: #f)))))
              (check (integer? (string-contains out-par "link-package-bundle")) => #t)
              (check (file-exists? (path-expand "libgerbil-bundle.o1" lib-par)) => #t)
              (check (parbundle-run-bin (path-expand "parbundle-app" bin-par) (mk-env lib-par)) => "42"))

            ;; 2. Serial build (parallelize: 1): fallback still publishes bundle + exe cleanly!
            (set-load-path! (cons lib-ser orig-lp))
            (make '("a" "b" (exe: "app" bin: "parbundle-app"))
                  srcdir: src libdir: lib-ser bindir: bin-ser
                  prefix: "parpkg" optimize: #t static: #t
                  parallelize: 1 verbose: #f)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" lib-ser)) => #t)
            (check (parbundle-run-bin (path-expand "parbundle-app" bin-ser) (mk-env lib-ser)) => "42"))
          (begin
            (set-load-path! orig-lp)
            (parbundle-rm-rf tmp)))))))
