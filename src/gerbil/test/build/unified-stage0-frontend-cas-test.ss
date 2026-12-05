;;; -*- Gerbil -*-
;;; Gate 3 semantic tests (Model 72: unified_stage0_frontend_cas.qnt):
;;;   1. 100% hermetic multi-module clean rebuild (`rm -rf lib bin`):
;;;        - Cold build commits Stage-0 (`.ssi`/`.ssxi.ss`/`~N.scm`/`static/*.scm`/`jobs.sexp`)
;;;          and Stage-1/2 (`.bundle-obj/*.{c,o}`) into the unified `:std/make/cas` store.
;;;        - Warm clean rebuild hits Stage-0 CAS for ALL modules with ZERO Stage-0 `gxi`
;;;          workers spawned (`(vector-ref (stage0-worker-pool-stats) 0) => 0`),
;;;          writable outputs (0644), working bundle + exe, and immediate clean NO-OP.
;;;   2. `inv_Stage0TransitiveDepAndIncludeSoundness`:
;;;        - Editing an `(include ...)` file invalidates Stage-0 CAS cleanly.
;;;        - Editing a macro body (`~1.scm`) invalidates downstream consumers cleanly.
;;;   3. `inv_Stage0NonHermeticAndForceBypass`:
;;;        - Non-hermetic compile-time IO macro (`defsyntax` + `call-with-input-file`)
;;;          always bypasses Stage-0 CAS and observes external file changes.
;;;        - `force: #t` bypasses Stage-0 CAS lookup and executes Stage-0 workers.
;;;   4. `inv_Stage0OptAndDirIsolation`:
;;;        - Toggling `optimize: #t` <-> `optimize: #f` isolates Stage-0 CAS entries.

(import :std/test
        :std/make
        :std/make/cas)

(export unified-stage0-frontend-cas-test)

(def (s0cas-write-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display content p))))

(def (s0cas-rm-rf dir)
  (when (file-exists? dir)
    (let ((p (open-process [path: "rm" arguments: ["-rf" dir]
                            stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f])))
      (process-status p)
      (close-port p))))

(def (s0cas-trim-eol s)
  (let lp ((n (string-length s)))
    (if (and (fx> n 0)
             (let ((c (string-ref s (fx- n 1))))
               (or (eqv? c #\newline) (eqv? c #\return))))
      (lp (fx- n 1))
      (substring s 0 n))))

(def (s0cas-run-cmd prog args env dir)
  (let* ((p (open-process [path: prog
                           arguments: args
                           directory: dir
                           environment: env
                           stdin-redirection: #f
                           stdout-redirection: #t
                           stderr-redirection: #t]))
         (out (read-line p #f))
         (st (process-status p)))
    (close-port p)
    (values st (if (eof-object? out) "" out))))

(def (s0cas-with-gp gp thunk)
  (let ((orig (getenv "GERBIL_PATH" #f)))
    (unwind-protect
      (begin
        (setenv "GERBIL_PATH" gp)
        (thunk))
      (if orig
        (setenv "GERBIL_PATH" orig)
        (setenv "GERBIL_PATH")))))

(def unified-stage0-frontend-cas-test
  (test-suite "unified Stage-0 frontend CAS"

    (test-case "Model 72: cas-stage0-non-hermetic? detects compile-time IO fail-closed"
      (check (cas-stage0-non-hermetic? (string->utf8 "(def (f x) (read-file-string x))") #t) => #f)
      (check (cas-stage0-non-hermetic? (string->utf8 "(defsyntax (m stx) #'42)") #t) => #f)
      (check (cas-stage0-non-hermetic? (string->utf8 "(defsyntax (m stx) (read-file-string \"x\"))") #t) => #t)
      (check (cas-stage0-non-hermetic? (string->utf8 "(begin-syntax (getenv \"FOO\"))") #t) => #t)
      (check (cas-stage0-non-hermetic? (string->utf8 "(define (macro-fn) (call-with-input-file \"x\" read))") #f) => #t)
      (check (cas-stage0-non-hermetic? (string->utf8 "(define (macro-fn x) (+ x 1))") #f) => #f))

    (test-case "Model 72: 100% hermetic clean rebuild hits Stage-0 CAS with 0 worker runs, plus force: and optimize: isolation"
      (let* ((tmp (string-append "/tmp/gerbil-s0cas-herm-" (number->string (##os-getpid))))
             (src (path-expand "src" tmp))
             (gp  (path-expand "gp" tmp))
             (lib (path-expand "lib" gp))
             (bin (path-expand "bin" gp))
             (orig-lp (load-path)))
        (s0cas-rm-rf tmp)
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* gp)
            (s0cas-write-file (path-expand "gerbil.pkg" src) "(package: s0casherm)\n")
            (s0cas-write-file (path-expand "inc-const.ss" src) "(def +inc-c+ 500)\n")
            (s0cas-write-file (path-expand "m0.ss" src) "(export f0) (def (f0 x) (+ x 10))\n")
            (s0cas-write-file (path-expand "mac.ss" src)
              "(export add-magic)\n(defsyntax (add-magic stx) (syntax-case stx () ((_ e) #'(+ e 100))))\n")
            (s0cas-write-file (path-expand "m1.ss" src)
              "(import ./m0 ./mac)\n(export f1)\n(def (f1 x) (add-magic (f0 x)))\n")
            (s0cas-write-file (path-expand "m2.ss" src)
              "(import ./m1)\n(export f2)\n(include \"inc-const.ss\")\n(def (f2 x) (+ (f1 x) +inc-c+))\n")
            (s0cas-write-file (path-expand "m3.ss" src)
              "(import ./m2)\n(export f3)\n(def (f3 x) (+ (f2 x) 1))\n")
            (s0cas-write-file (path-expand "main.ss" src)
              "(import ./m3)\n(export main)\n(def (main . _) (displayln (f3 5)))\n")
            (let ((specs '("m0" "mac" "m1" "m2" "m3" (exe: "main" bin: "s0cas-app"))))
              (s0cas-with-gp gp
                (lambda ()
                  (set-load-path! (cons lib orig-lp))
                  ;; 1. Cold build: Stage-0 runs all 5 library modules (5 + 10 + 100 + 500 + 1 = 616)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 5)
                  (let-values (((st out) (s0cas-run-cmd (path-expand "s0cas-app" bin) [] #f src)))
                    (check st => 0)
                    (check (s0cas-trim-eol out) => "616"))

                  ;; 2. Clean `lib` & `bin` -> Warm Stage-0 + Stage-1/2 CAS clean rebuild!
                  ;;    ZERO Stage-0 worker runs!
                  (s0cas-rm-rf lib)
                  (s0cas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 0)
                  (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
                  ;; Outputs must be writable (0644)
                  (let ((ssi-mode (file-info-mode (file-info (path-expand "s0casherm/m2.ssi" lib) #t))))
                    (check (not (fxzero? (fxand ssi-mode #o200))) => #t))
                  (let-values (((st out) (s0cas-run-cmd (path-expand "s0cas-app" bin) [] #f src)))
                    (check st => 0)
                    (check (s0cas-trim-eol out) => "616"))

                  ;; 3. Immediate follow-up NO-OP build compiles 0 modules
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 0)

                  ;; 4. `force: #t` bypasses Stage-0 CAS lookup and executes all 5 Stage-0 workers
                  (s0cas-rm-rf lib)
                  (s0cas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t force: #t parallelize: 4)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 5)

                  ;; 5. `optimize: #f` misses `optimize: #t` CAS entries (`inv_Stage0OptAndDirIsolation`)
                  (s0cas-rm-rf lib)
                  (s0cas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #f parallelize: 4)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 5)

                  ;; 6. Edit `(include "inc-const.ss")` (500 -> 777) -> invalidates m2 (and m3 via m2's dep)
                  (thread-sleep! 1.1)
                  (s0cas-write-file (path-expand "inc-const.ss" src) "(def +inc-c+ 777)\n")
                  (s0cas-rm-rf lib)
                  (s0cas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  ;; m0, mac, m1 hit Stage-0 CAS (0 runs); m2 (and possibly m3) re-expand -> >= 1 run, < 5 runs!
                  (let ((runs (vector-ref (stage0-worker-pool-stats) 0)))
                    (check (and (>= runs 1) (<= runs 2)) => #t))
                  (let-values (((st out) (s0cas-run-cmd (path-expand "s0cas-app" bin) [] #f src)))
                    (check st => 0)
                    (check (s0cas-trim-eol out) => "893"))

                  ;; 7. Edit macro body in `mac.ss` (100 -> 200) -> invalidates mac AND downstream m1/m2/m3!
                  (thread-sleep! 1.1)
                  (s0cas-write-file (path-expand "mac.ss" src)
                    "(export add-magic)\n(defsyntax (add-magic stx) (syntax-case stx () ((_ e) #'(+ e 200))))\n")
                  (s0cas-rm-rf lib)
                  (s0cas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (let-values (((st out) (s0cas-run-cmd (path-expand "s0cas-app" bin) [] #f src)))
                    (check st => 0)
                    (check (s0cas-trim-eol out) => "993"))))))
          (set-load-path! orig-lp)
          (s0cas-rm-rf tmp))))

    (test-case "Model 72: non-hermetic compile-time IO macro & its consumers bypass Stage-0 CAS"
      (let* ((tmp (string-append "/tmp/gerbil-s0cas-nonherm-" (number->string (##os-getpid))))
             (src (path-expand "src" tmp))
             (gp  (path-expand "gp" tmp))
             (lib (path-expand "lib" gp))
             (bin (path-expand "bin" gp))
             (ext (path-expand "ext.txt" tmp))
             (orig-lp (load-path)))
        (s0cas-rm-rf tmp)
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* gp)
            (s0cas-write-file ext "EXT-V1")
            (s0cas-write-file (path-expand "gerbil.pkg" src) "(package: s0casnh)\n")
            (s0cas-write-file (path-expand "p0.ss" src) "(export p0) (def p0 1)\n")
            (s0cas-write-file (path-expand "p1.ss" src) "(export p1) (def p1 2)\n")
            (s0cas-write-file (path-expand "nh-mac.ss" src)
              (string-append
               "(export read-ext-macro)\n"
               "(defsyntax (read-ext-macro stx)\n"
               "  (syntax-case stx ()\n"
               "    ((id)\n"
               "     (let ((val (call-with-input-file " (object->string ext) " read-line)))\n"
               "       (datum->syntax #'id (list 'quote val))))))\n"))
            (s0cas-write-file (path-expand "nh-use.ss" src)
              "(import ./nh-mac)\n(export get-ext)\n(def (get-ext) (read-ext-macro))\n")
            (s0cas-write-file (path-expand "main.ss" src)
              "(import ./p0 ./p1 ./nh-use)\n(export main)\n(def (main . _) (displayln (list p0 p1 (get-ext))))\n")
            (let ((specs '("p0" "p1" "nh-mac" "nh-use" (exe: "main" bin: "s0cas-nh-app"))))
              (s0cas-with-gp gp
                (lambda ()
                  (set-load-path! (cons lib orig-lp))
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (let-values (((st out) (s0cas-run-cmd (path-expand "s0cas-nh-app" bin) [] #f src)))
                    (check st => 0)
                    (check (s0cas-trim-eol out) => "(1 2 EXT-V1)"))

                  ;; Mutate external file ONLY (no .ss changed!), clean lib & bin -> rebuild!
                  ;; p0 & p1 hit Stage-0 CAS; nh-mac & nh-use MUST bypass Stage-0 CAS and observe EXT-V2!
                  (thread-sleep! 1.1)
                  (s0cas-write-file ext "EXT-V2")
                  (s0cas-rm-rf lib)
                  (s0cas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 2)
                  (let-values (((st out) (s0cas-run-cmd (path-expand "s0cas-nh-app" bin) [] #f src)))
                    (check st => 0)
                    (check (s0cas-trim-eol out) => "(1 2 EXT-V2)"))))))
          (set-load-path! orig-lp)
          (s0cas-rm-rf tmp))))))
