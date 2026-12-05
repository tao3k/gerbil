;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; End-to-End Real-Compilation SMP & Adversarial Verification Suite:
;;;   :std/make/compiler-graph (MultiPhaseCompilerGraph over core build, Model 39)
;;;
;;; Verifies ALL 6 Model 39 invariants against REAL `:gerbil/compiler` `compile-module` + `gsc`:
;;;   1. Cold parallel build of a real 5-module Gerbil package (runtime + defsyntax macro + include)
;;;   2. Runtime body-only edit -> 100% Early Cutoff on downstream runtime consumers!
;;;   3. Macro (~1) body edit -> macro consumer MUST recompile & produce new macro-expanded result!
;;;   4. Static `(include ...)` edit -> consumer MUST recompile with new included constant!
;;;   5. Clean rebuild (`rm -rf libdir`) -> 100% zero-copy APFS clonefile CAS hit (0 compiles)!
;;;   6. Compiler flag/ABI switch (`optimize: #t` -> `#f`) -> zero ABI-mismatch CAS poisoning!

(import :std/list/plist
        :std/make/cas
        :std/make/broker
        :std/make/compiler-graph
        :std/misc/ports
        :std/os/pid
        :std/sync/atomic
        :std/test)
(export compiler-graph-cas-test)

(def +cg-seq+ (make-atomic-fxbox 0))

(def (make-temp-dir prefix)
  (let* ((seq (atomic-fxbox-fetch-add! +cg-seq+ 1 (memory-order relaxed)))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-" (number->string seq))
               (getenv "TMPDIR" "/tmp"))))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((ft (file-info-type (file-info path #f))))
      (if (eq? ft 'directory)
        (begin
          (for-each (lambda (f) (rm-rf! (path-expand f path))) (directory-files path))
          (delete-directory path))
        (delete-file path)))))

(def (write-text! path str)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display str p))))

(def compiler-graph-cas-test
  (test-suite ":std/make/compiler-graph (Real Multi-Phase Build + CAS + Cutoff)"

    (test-case "Real multi-module compile, body-only Early Cutoff, ~1 macro invalidation, include invalidation, clean CAS hit & ABI isolation"
      (let* ((tmp (make-temp-dir "gerbil-cg-real"))
             (src (path-expand "src" tmp))
             (lib1 (path-expand "lib1" tmp))
             (lib2 (path-expand "lib2" tmp))
             (lib3 (path-expand "lib3" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg-name (string-append "cgpkg" (number->string (getpid))))
             (specs '("base" "macros" "inc-user" "app-a" "app-b")))
        (unwind-protect
          (begin
            (create-directory* src)
            (write-text! (path-expand "gerbil.pkg" src)
                         (string-append "(package: " pkg-name ")\n"))
            (write-text! (path-expand "const.scm" src)
                         "(def +inc-const+ 10)\n")
            (write-text! (path-expand "base.ss" src)
                         "(export base-val)\n(def (base-val x) (+ x 1))\n")
            (write-text! (path-expand "macros.ss" src)
                         "(export double-add)\n(begin-syntax (def (macro-offset) 100))\n(defsyntax (double-add stx)\n  (syntax-case stx ()\n    ((_ x) (with-syntax ((off (macro-offset))) #'(+ x x off)))))\n")
            (write-text! (path-expand "inc-user.ss" src)
                         "(export inc-result)\n(include \"const.scm\")\n(def (inc-result) +inc-const+)\n")
            (write-text! (path-expand "app-a.ss" src)
                         "(import ./base)\n(export app-a-run)\n(def (app-a-run x) (* 2 (base-val x)))\n")
            (write-text! (path-expand "app-b.ss" src)
                         "(import ./base ./macros ./inc-user)\n(export app-b-run)\n(def (app-b-run x) (+ (base-val x) (double-add x) (inc-result)))\n")

            (let* ((cas (open-cas-store cas-dir))
                   ;; Disable optimize on first test graph? Keep optimize: #f for fast deterministic ~0
                   ;; body-only cutoff (optimizer .ssxi inlines trivial bodies; non-trivial or optimize: #f
                   ;; preserves exact interface boundary!) -> use non-inlinable body in base.ss with optimize: #t!
                   (_ (write-text! (path-expand "base.ss" src)
                                   "(export base-val)\n(def (base-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 1)) acc)))\n"))
                   (cg (make-compiler-graph
                        srcdir: src
                        libdir: lib1
                        specs: specs
                        optimize: #t
                        invoke-gsc?: #t
                        cas: cas)))
              ;; 1. Cold real build of all 5 modules (with real gsc -> .o1 compilation!)
              (let ((res1 (compiler-graph-build! cg))
                    (st1 (compiler-graph-stats cg)))
                (check (length res1) => 5)
                (check (pgetq compiled: st1) => 5)
                (check (pgetq cas-hits: st1) => 0)
                (check (file-exists? (path-expand (string-append pkg-name "/app-b.ssi") lib1)) => #t)
                (check (file-exists? (path-expand (string-append pkg-name "/app-b~0.o1") lib1)) => #t)
                (check (file-exists? (path-expand (string-append pkg-name "/macros~1.o1") lib1)) => #t)
                (check (and (string-contains (read-file-string (path-expand (string-append pkg-name "/app-b~0.scm") lib1)) "100") #t) => #t)
                (check (pgetq active-cpu: (pgetq broker: st1)) => 0))

              ;; 2. Runtime body-only edit in base.ss (+ 1 -> + 2 inside loop):
              ;;    base.ss MUST recompile, but app-a & app-b MUST Early Cutoff (ZERO recompile!)
              (write-text! (path-expand "base.ss" src)
                           "(export base-val)\n(def (base-val x)\n  (let loop ((i 0) (acc x))\n    (if (< i 5) (loop (+ i 1) (+ acc 2)) acc)))\n")
              (compiler-graph-advance-epoch! cg (list (path-expand "base.ss" src)))
              (compiler-graph-build! cg)
              (let ((st2 (compiler-graph-stats cg)))
                ;; Only base.ss recompiled (5 -> 6); app-a & app-b cut off!
                (check (pgetq compiled: st2) => 6)
                (check (fx>= (pgetq memo-cutoffs: st2) 2) => #t))

              ;; 3. Macro (~1) implementation edit in macros.ss (macro-offset 100 -> 200):
              ;;    macros.ssi stays structurally identical, ONLY macros~1.scm changes!
              ;;    macros.ss AND app-b.ss MUST BOTH recompile (inv_NoWrongMacroCutoff),
              ;;    AND app-b~0.scm MUST actually expand with the NEW macro constant 200!
              (write-text! (path-expand "macros.ss" src)
                           "(export double-add)\n(begin-syntax (def (macro-offset) 200))\n(defsyntax (double-add stx)\n  (syntax-case stx ()\n    ((_ x) (with-syntax ((off (macro-offset))) #'(+ x x off)))))\n")
              (compiler-graph-advance-epoch! cg (list (path-expand "macros.ss" src)))
              (compiler-graph-build! cg)
              (let ((st3 (compiler-graph-stats cg)))
                ;; Both macros and app-b recompiled (6 -> 8)! app-a stayed cut off!
                (check (pgetq compiled: st3) => 8)
                (check (and (string-contains (read-file-string (path-expand (string-append pkg-name "/app-b~0.scm") lib1)) "200") #t) => #t))

              ;; 4. Static (include "const.scm") edit (10 -> 42):
              ;;    inc-user.ss MUST recompile with new constant 42 (inv_NoStaleIncludeCasHit)!
              (write-text! (path-expand "const.scm" src)
                           "(def +inc-const+ 42)\n")
              (compiler-graph-advance-epoch! cg (list (path-expand "const.scm" src)))
              (compiler-graph-build! cg)
              (let ((st4 (compiler-graph-stats cg)))
                (check (fx>= (pgetq compiled: st4) 9) => #t)
                (check (and (string-contains (read-file-string (path-expand (string-append pkg-name "/inc-user~0.scm") lib1)) "42") #t) => #t))

              ;; 5. TOTAL CLEAN REBUILD into brand-new empty lib2 with SAME CAS:
              ;;    Must hit CAS 5/5 (0 compiles!) via zero-copy APFS clonefile materialization!
              (let* ((cg-clean (make-compiler-graph
                                srcdir: src
                                libdir: lib2
                                specs: specs
                                optimize: #t
                                invoke-gsc?: #t
                                cas: cas))
                     (res-clean (compiler-graph-build! cg-clean))
                     (st-clean (compiler-graph-stats cg-clean)))
                (check (length res-clean) => 5)
                (check (pgetq compiled: st-clean) => 0)
                (check (pgetq cas-hits: st-clean) => 5)
                (check (andmap ModuleBuildResult-cas-hit? res-clean) => #t)
                (check (file-exists? (path-expand (string-append pkg-name "/app-b.ssi") lib2)) => #t)
                (check (file-exists? (path-expand (string-append pkg-name "/app-b~0.o1") lib2)) => #t)
                (check (file-exists? (path-expand (string-append pkg-name "/macros~1.o1") lib2)) => #t)
                (check (and (string-contains (read-file-string (path-expand (string-append pkg-name "/app-b~0.scm") lib2)) "200") #t) => #t)
                (check (and (string-contains (read-file-string (path-expand (string-append pkg-name "/inc-user~0.scm") lib2)) "42") #t) => #t))

              ;; 6. Compiler flag / ABI switch (optimize: #t -> #f) into lib3:
              ;;    Must NOT return optimize:#t CAS artifacts (inv_NoAbiMismatchCasHit)!
              (let* ((cg-noopt (make-compiler-graph
                                srcdir: src
                                libdir: lib3
                                specs: specs
                                optimize: #f
                                invoke-gsc?: #t
                                cas: cas))
                     (_ (compiler-graph-build! cg-noopt))
                     (st-noopt (compiler-graph-stats cg-noopt)))
                (check (pgetq compiled: st-noopt) => 5)
                (check (pgetq cas-hits: st-noopt) => 0))))
          (rm-rf! tmp))))))
