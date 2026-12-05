;;; -*- Gerbil -*-
;;; Gate 3 semantic tests (Model 68: relative .ssi resolution & LPT workq):
;;;   1. Precompiled `.ssi` resolution for relative string imports (`"./dep.ss"`)
;;;      and re-exports (`(export (import: "./dep.ss"))`) during compilation,
;;;      eliminating quadratic source re-expansion while preserving:
;;;        - `eq?` module-context identity between `import` and `export (import: ...)`
;;;        - fresh-only redirect (falls back to `.ss` when `.ss` is newer than `.ssi`)
;;;        - interactive non-compiling `.ss` preservation (`current-expander-compiling? = #f`)
;;;        - `(include ...)` edit invalidation through `:std/make`
;;;   2. Critical-Path LPT Priority Ready-Queue (`make-priority-workq`,
;;;      `compute-critical-path-weights`): max-weight pop ordering, exact item
;;;      conservation, and clean close wakeup for blocked workers.

(import :std/test
        :std/make
        :gerbil/expander)

(export relative-ssi-lpt-workq-test)

(def (relssi-write-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display content p))))

(def (relssi-rm-rf dir)
  (when (file-exists? dir)
    (let ((p (open-process [path: "rm" arguments: ["-rf" dir]
                            stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f])))
      (process-status p)
      (close-port p))))

(def (relssi-run-bin bin env)
  (let* ((p (open-process [path: bin arguments: [] environment: env
                           stdin-redirection: #f stdout-redirection: #t stderr-redirection: #f]))
         (out (read-line p))
         (st (process-status p)))
    (close-port p)
    (unless (zero? st)
      (error "binary failed" bin st))
    out))

(def relative-ssi-lpt-workq-test
  (test-suite "relative string import .ssi resolution & LPT priority workq"

    (test-case "make-priority-workq pops highest critical-path priority first and wakes on close"
      (let ((q (make-priority-workq)))
        (workq-put! q 10 'small)
        (workq-put! q 95 'critical)
        (workq-put! q 40 'medium)
        (workq-put! q 95 'critical-tie)
        (let ((r1 (workq-get! q))
              (r2 (workq-get! q))
              (r3 (workq-get! q))
              (r4 (workq-get! q)))
          (check (memq r1 '(critical critical-tie)) ? pair?)
          (check (memq r2 '(critical critical-tie)) ? pair?)
          (check (not (eq? r1 r2)) => #t)
          (check r3 => 'medium)
          (check r4 => 'small))
        ;; Blocked worker wakes cleanly with #!eof on workq-close!
        (let* ((res-box (box 'unset))
               (th (spawn (lambda () (set-box! res-box (workq-get! q))))))
          (thread-sleep! 0.03)
          (workq-close! q)
          (thread-join! th)
          (check (eof-object? (unbox res-box)) => #t))))

    (test-case "compute-critical-path-weights propagates downstream heavy chain weights"
      (let* ((tmp (string-append "/tmp/gerbil-relssi-cp-" (number->string (##os-getpid))))
             (f0 (path-expand "a.ss" tmp))
             (f1 (path-expand "b.ss" tmp))
             (f2 (path-expand "heavy.ss" tmp)))
        (unwind-protect
          (begin
            (relssi-write-file f0 (make-string 200 #\a))
            (relssi-write-file f1 (make-string 100 #\b))
            (relssi-write-file f2 (make-string 5000 #\c))
            (let ((srcs (make-hash-table-eq))
                  (deps (make-hash-table-eq)))
              (hash-put! srcs 'm0 f0)
              (hash-put! srcs 'm1 f1)
              (hash-put! srcs 'm2 f2)
              ;; m2 depends on m0 => m0 is on the critical path of heavy m2!
              (hash-put! deps 'm2 '(m0))
              (let ((cp (compute-critical-path-weights '(m0 m1 m2) srcs deps)))
                (check (> (hash-ref cp 'm0) (hash-ref cp 'm2)) => #t)
                (check (> (hash-ref cp 'm2) (hash-ref cp 'm1)) => #t)
                (check (hash-ref cp 'm0) => 5200)
                (check (hash-ref cp 'm1) => 100))))
          (relssi-rm-rf tmp))))

    (test-case "core-resolve-imported-module-path resolves fresh .ssi only when compiling and respects staleness"
      (let* ((tmp (string-append "/tmp/gerbil-relssi-pkg-" (number->string (##os-getpid))))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp))
             (bin (path-expand "bin" tmp))
             (orig-lp (load-path))
             (run-env (cons (string-append "GERBIL_LOADPATH=" lib)
                            (filter (lambda (s) (not (string-prefix? "GERBIL_LOADPATH=" s)))
                                    (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                         (get-environment-variables))))))
        (unwind-protect
          (begin
            (relssi-rm-rf tmp)
            (create-directory* src)
            (create-directory* lib)
            (create-directory* bin)
            (relssi-write-file (path-expand "gerbil.pkg" src) "(package: relpkg)\n")
            (relssi-write-file (path-expand "inc.ss" src) "(def +inc-val+ 11)\n")
            (relssi-write-file (path-expand "leaf.ss" src)
              "(include \"inc.ss\")\n(export leaf-val)\n(def (leaf-val) (+ +inc-val+ 9))\n")
            (relssi-write-file (path-expand "mid.ss" src)
              "(import \"./leaf.ss\")\n(export mid-val (import: \"./leaf.ss\"))\n(def (mid-val) (+ (leaf-val) 10))\n")
            (relssi-write-file (path-expand "facade.ss" src)
              "(import \"./mid.ss\" \"./leaf.ss\")\n(export (import: \"./mid.ss\") (import: \"./leaf.ss\"))\n")
            (relssi-write-file (path-expand "consumer.ss" src)
              "(import \"./facade.ss\")\n(export consumer-val)\n(def (consumer-val) (+ (mid-val) (leaf-val)))\n")
            (relssi-write-file (path-expand "app.ss" src)
              "(import \"./consumer.ss\")\n(export main)\n(def (main) (displayln (consumer-val)))\n")

            (let ((spec '("leaf" "mid" "facade" "consumer"
                          (exe: "app" bin: "relssi-app"))))
              (make spec
                    srcdir: src libdir: lib bindir: bin
                    prefix: "relpkg" optimize: #t static: #t
                    parallelize: 4 verbose: #f)
              ;; leaf=20, mid=30, consumer=50
              (check (relssi-run-bin (path-expand "relssi-app" bin) run-env) => "50")

              ;; Direct resolver verification with libdir-first load-path
              (let ((leaf-ss (path-normalize (path-expand "leaf.ss" src)))
                    (leaf-ssi (path-normalize (path-expand "relpkg/leaf.ssi" lib))))
                (check (file-exists? leaf-ssi) => #t)
                (set-load-path! (cons lib orig-lp))
                ;; 1. Compiling mode + fresh .ssi => resolves to .ssi!
                (parameterize ((current-expander-compiling? #t))
                  (let ((r (core-resolve-imported-module-path "./leaf.ss" (path-expand "mid.ss" src))))
                    (check r => leaf-ssi)))
                ;; 2. Non-compiling interactive mode => preserves .ss!
                (parameterize ((current-expander-compiling? #f))
                  (let ((r (core-resolve-imported-module-path "./leaf.ss" (path-expand "mid.ss" src))))
                    (check (path-normalize r) => leaf-ss)))
                ;; 3. Stale .ssi (source edited newer than .ssi) => falls back to .ss!
                (thread-sleep! 1.1)
                (relssi-write-file (path-expand "leaf.ss" src)
                  "(include \"inc.ss\")\n(export leaf-val)\n(def (leaf-val) (+ +inc-val+ 19))\n")
                (parameterize ((current-expander-compiling? #t))
                  (let ((r (core-resolve-imported-module-path "./leaf.ss" (path-expand "mid.ss" src))))
                    (check (path-normalize r) => leaf-ss)))
                (set-load-path! orig-lp))

              ;; Incremental rebuild after leaf.ss edit: leaf=30, mid=40, consumer=70
              (make spec
                    srcdir: src libdir: lib bindir: bin
                    prefix: "relpkg" optimize: #t static: #t
                    parallelize: 4 verbose: #f)
              (check (relssi-run-bin (path-expand "relssi-app" bin) run-env) => "70")

              ;; Incremental rebuild after (include "inc.ss") edit: inc=21 => leaf=40, mid=50, consumer=90
              (thread-sleep! 1.1)
              (relssi-write-file (path-expand "inc.ss" src) "(def +inc-val+ 21)\n")
              (make spec
                    srcdir: src libdir: lib bindir: bin
                    prefix: "relpkg" optimize: #t static: #t
                    parallelize: 4 verbose: #f)
              (check (relssi-run-bin (path-expand "relssi-app" bin) run-env) => "90")))
          (begin
            (set-load-path! orig-lp)
            (relssi-rm-rf tmp)))))))
