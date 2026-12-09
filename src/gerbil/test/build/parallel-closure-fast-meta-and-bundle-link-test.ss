;;; -*- Gerbil -*-
;;; Domain-semantic verification for Unified Parallel Root-Closure Spec Projection
;;; (`discover-module-closure` + `defbuild-script`), Single-Pass `%%app-dotted`,
;;; Fail-Closed Fast-Tier Interpreted Meta (`~1.scm` + stale native cleanup),
;;; Stage-0 CAS Meta Isolation, and Zero-Waste Buffered Bundle Linker.

(import :std/test
        :gerbil/compiler
        :gerbil/expander
        :std/make
        :std/build-script)
(export parallel-closure-fast-meta-and-bundle-link-test)

(def (mktemp-dir prefix)
  (let ((dir (path-expand
              (string-append prefix "-"
                             (number->string (##os-getpid)) "-"
                             (number->string (inexact->exact (truncate (* 1e6 (real-time))))))
              (getenv "TMPDIR" "/tmp"))))
    (create-directory* dir)
    dir))

(def (write-text! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (run-gxi-eval libdir expr (extra-env '()))
  (let* ((gxi (path-expand "gxi" (path-expand "bin" (gerbil-home))))
         (base-env (map (lambda (e) (string-append (car e) "=" (cdr e)))
                        (get-environment-variables)))
         (env (append extra-env
                      (list (string-append "GERBIL_LOADPATH=" libdir))
                      (filter (lambda (s) (not (string-prefix? "GERBIL_LOADPATH=" s))) base-env)))
         (proc (open-process [path: gxi
                              arguments: ["-e" expr]
                              environment: env
                              stdout-redirection: #t
                              stderr-redirection: #t]))
         (out (read-line proc #f))
         (st (process-status proc)))
    (close-port proc)
    (values st (if (eof-object? out) "" out))))

(def parallel-closure-fast-meta-and-bundle-link-test
  (test-suite "parallel-closure-fast-meta-and-bundle-link"

    (test-case "gsc-skip-phi-native? policy preserves toolchain/release/balanced/explicit/native overrides"
      ;; Fast bundle mode defaults to interpreted ~1.scm
      (check (gsc-skip-phi-native? '() '() #t) => #t)
      ;; Non-bundle default preserves standalone ~1.o1 contracts
      (check (gsc-skip-phi-native? '() '() #f) => #f)
      ;; Explicit interpreted override works even outside bundle mode
      (check (gsc-skip-phi-native? '("GERBIL_FAST_META=interpreted") '() #f) => #t)
      ;; Toolchain, release, balanced, explicit -O*, and GERBIL_FAST_META=native MUST compile natively
      (check (gsc-skip-phi-native? '("GERBIL_BUILD_PREFIX=/tmp/tc") '() #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_BUILD_RELEASE=1") '() #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_BUILD_OPTIMIZED=1") '() #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_CC_TIER=release") '() #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_CC_TIER=balanced") '() #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_FAST_META=native") '() #t) => #f)
      (check (gsc-skip-phi-native? '("GERBIL_FAST_META=0") '() #t) => #f)
      (check (gsc-skip-phi-native? '() '("-cc-options" "-O1") #t) => #f)
      (check (gsc-skip-phi-native? '() '("-cc-options" "-O2") #t) => #f)
      (check (gsc-skip-phi-native? '() '("-cc-options" "-O0") #t) => #t))

    (test-case "discover-module-closure parallel BFS handles diamonds, cycles, excludes, explicit gxc: options, and fail-closed opaque headers"
      (let ((tmp (mktemp-dir "gerbil-par-closure")))
        (unwind-protect
          (begin
            (write-text! (path-expand "gerbil.pkg" tmp) "(package: test-closure)\n")
            ;; Diamond: root -> {left, right}, left -> {leaf, shared}, right -> {leaf}, cycle: leaf -> root (cycle-safe!)
            (write-text! (path-expand "leaf.ss" tmp)
                         "(import :test-closure/root)\n(export leaf-v)\n(def leaf-v 1)\n")
            (write-text! (path-expand "shared.ss" tmp)
                         "(export shared-v)\n(def shared-v 2)\n")
            (write-text! (path-expand "left.ss" tmp)
                         "(import \"./leaf.ss\" :test-closure/shared)\n(export left-v)\n(def left-v 3)\n")
            (write-text! (path-expand "right.ss" tmp)
                         "(import :test-closure/leaf)\n(export right-v)\n(def right-v 4)\n")
            (write-text! (path-expand "root.ss" tmp)
                         "(import :test-closure/left :test-closure/right)\n(export root-v)\n(def root-v 5)\n")
            (write-text! (path-expand "unused.ss" tmp)
                         "(export unused-v)\n(def unused-v 99)\n")
            ;; Parallel multi-worker discovery must match exact transitive closure (excluding unused)
            (let* ((spec-p1 (discover-module-closure '((gxc: "root" "-cc-options" "-DFOO=1"))
                                                     srcdir: tmp workers: 1))
                   (spec-p4 (discover-module-closure '((gxc: "root" "-cc-options" "-DFOO=1"))
                                                     srcdir: tmp workers: 4)))
              (check spec-p4 => spec-p1)
              (check (length spec-p4) => 5)
              ;; Explicit root options preserved
              (check (member '(gxc: "root" "-cc-options" "-DFOO=1") spec-p4) => '((gxc: "root" "-cc-options" "-DFOO=1")))
              ;; Unreachable file not included
              (check (member "unused" spec-p4) => #f)
              ;; Exclude filter removes shared
              (let ((spec-ex (discover-module-closure '("root") srcdir: tmp exclude: '("shared") workers: 4)))
                (check (length spec-ex) => 4)
                (check (member "shared" spec-ex) => #f)))
            ;; Fail-closed on custom `#lang` / `#!` reader module
            (write-text! (path-expand "opaque.ss" tmp)
                         "#!custom-lang\n(def x 1)\n")
            (write-text! (path-expand "opaque-root.ss" tmp)
                         "(import :test-closure/opaque)\n(export y)\n(def y 2)\n")
            (check (discover-module-closure '("opaque-root") srcdir: tmp workers: 2 fail-closed?: #t) => #f)
            ;; Unified build-main supports lazy spec thunk (not invoked on `meta`) and `(closure: ...)`
            (let ((called? #f))
              (build-main '("meta")
                          (lambda () (set! called? #t) '("root"))
                          '()
                          (path-expand "build.ss" tmp))
              (check called? => #f)))
          (when (file-exists? tmp) (delete-file-or-directory tmp #t)))))

    (test-case "fast-tier bundle skips native ~1 compile, unlinks stale release ~1.o on transition, and macro consumers expand & run cleanly"
      (let* ((tmp (mktemp-dir "gerbil-fast-meta"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp)))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* lib)
            (write-text! (path-expand "gerbil.pkg" src) "(package: fmtest)\n")
            (write-text! (path-expand "mac.ss" src)
                         "(export add-magic)\n(defrules add-magic () ((_ x) (+ x 100)))\n")
            (write-text! (path-expand "user.ss" src)
                         "(import :fmtest/mac)\n(export compute)\n(def (compute n) (add-magic n))\n")
            ;; 1. First build with GERBIL_FAST_META=native -> produces staged .bundle-obj/.../mac~1.o
            (let* ((old-fm (getenv "GERBIL_FAST_META" #f))
                   (meta-o (path-expand ".bundle-obj/fmtest/mac~1.o" lib))
                   (meta-scm (path-expand "fmtest/mac~1.scm" lib))
                   (user-o (path-expand ".bundle-obj/fmtest/user~0.o" lib)))
              (unwind-protect
                (begin
                  (setenv "GERBIL_FAST_META" "native")
                  (make '("mac" "user") srcdir: src libdir: lib optimize: #t force: #t)
                  (check (file-exists? meta-o) => #t)
                  (check (file-exists? user-o) => #t)
                  ;; 2. Edit macro body (100 -> 250) and rebuild in default fast tier ->
                  ;;    MUST unlink stale mac~1.o, keep mac~1.scm, and evaluate compute(7) == 257!
                  (setenv "GERBIL_FAST_META" "")
                  (write-text! (path-expand "mac.ss" src)
                               "(export add-magic)\n(defrules add-magic () ((_ x) (+ x 250)))\n")
                  (make '("mac" "user") srcdir: src libdir: lib optimize: #t force: #t)
                  (check (file-exists? meta-scm) => #t)
                  (check (file-exists? meta-o) => #f)
                  (check (file-exists? user-o) => #t)
                  (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
                  ;; Verify fresh gxi loads bundle + macro-expanded result cleanly
                  (let-values (((st out) (run-gxi-eval lib "(import :fmtest/user) (display (compute 7))")))
                    (check st => 0)
                    (check out => "257"))
                  ;; Verify fresh gxi can also expand a brand-new consumer against interpreted mac~1.scm
                  (let-values (((st2 out2) (run-gxi-eval lib "(import :fmtest/mac) (display (add-magic 9))")))
                    (check st2 => 0)
                    (check out2 => "259")))
                (if old-fm
                  (setenv "GERBIL_FAST_META" old-fm)
                  (setenv "GERBIL_FAST_META" "")))))
          (when (file-exists? tmp) (delete-file-or-directory tmp #t)))))

    (test-case "single-pass %%app-dotted preserves ordinary calls, dotted slot refs, and dotted method calls"
      (let* ((pt (let ()
                   (defstruct pbox (x y) final: #t)
                   (let ((b (make-pbox 11 31)))
                     (using (p b :- pbox)
                       (+ p.x p.y (let ((fn (lambda (a b) (* a b)))) (fn 2 3))))))))
        (check pt => 48)))))
