;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Domain-Semantic Regression Tests for:
;;;   1. Power-of-2 Bitmask Hash Tables & Compact Zero-PRNG Local Symbolic Tables
;;;   2. Flattened Depth-1 Multi-Mark `syntax-wrap` Hygiene Algebra
;;;   3. 4-Slot Epoch-Guarded Lazy Resolution MRU Cache Coherence
;;;   4. Compiled Stage-0 Worker & Pre-Warmed POSIX CoW Fork-Zygote Pool

(import :std/test
        :std/make
        :std/make/build/stage0-pool
        :std/os/zygote
        :gerbil/expander)
(export stage0-cow-zygote-and-expander-algebra-test)

(def (write-file! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (count-s0z-dirs)
  (length (filter (lambda (n) (string-prefix? "gerbil-s0z-" n))
                  (with-catch (lambda (_) '()) (lambda () (directory-files "/tmp"))))))

(def stage0-cow-zygote-and-expander-algebra-test
  (test-suite "stage0 CoW fork-zygote, flattened syntax-wrap, bitmask hash tables, and 4-slot MRU"

    (test-case "power-of-2 bitmask symbolic/string/eq tables and compact zero-PRNG local table"
      (let ((lt (make-local-symbolic-hash-table))
            (ut (make-symbolic-hash-table/unseeded 2))
            (st (make-hash-table-string))
            (et (make-hash-table-eq)))
        (check (hash-table? lt) => #t)
        (check (hash-table? ut) => #t)
        ;; Insert 200 distinct symbols (triggering multiple power-of-2 rehashes),
        ;; delete half (creating tombstones), re-insert, and verify exact lookup.
        (let ((syms (map (lambda (i) (string->symbol (string-append "sym-" (number->string i))))
                         (iota 200))))
          (for-each (lambda (s i)
                      (hash-put! lt s i)
                      (hash-put! ut s (* i 3))
                      (hash-put! st (symbol->string s) (* i 5))
                      (hash-put! et s (* i 7)))
                    syms (iota 200))
          (check (hash-length lt) => 200)
          (check (hash-length ut) => 200)
          (check (hash-length st) => 200)
          (for-each (lambda (s i)
                      (when (even? i)
                        (hash-remove! lt s)
                        (hash-remove! st (symbol->string s))))
                    syms (iota 200))
          (check (hash-length lt) => 100)
          (check (hash-length st) => 100)
          (for-each (lambda (s i)
                      (check (hash-get lt s) => (if (even? i) #f i))
                      (check (hash-get ut s) => (* i 3))
                      (check (hash-get st (symbol->string s)) => (if (even? i) #f (* i 5)))
                      (check (hash-get et s) => (* i 7)))
                    syms (iota 200))
          ;; Resurrect deleted tombstone slots
          (for-each (lambda (s i)
                      (when (even? i)
                        (hash-put! lt s (+ i 1000))))
                    syms (iota 200))
          (check (hash-length lt) => 200)
          (check (hash-get lt (car syms)) => 1000)
          (check (hash-get lt (cadr syms)) => 1))))

    (test-case "flattened depth-1 multi-mark syntax-wrap algebra and involutive cancellation"
      (let* ((m1 (gx#make-expander-mark #f #f 0 #f))
             (m2 (gx#make-expander-mark #f #f 0 #f))
             (m3 (gx#make-expander-mark #f #f 0 #f))
             (m4 (gx#make-expander-mark #f #f 0 #f))
             (base '(alpha (beta gamma) delta))
             ;; Sequentially apply 4 marks: must remain flat (depth 1: &AST-e is base!)
             (w4 (gx#stx-apply-mark
                  (gx#stx-apply-mark
                   (gx#stx-apply-mark
                    (gx#stx-apply-mark base m1)
                    m2)
                   m3)
                  m4)))
        (check (gx#syntax-wrap? w4) => #t)
        ;; Depth-1 invariant: inner payload is directly `base`, NEVER a nested syntax-wrap!
        (check (gx#syntax-wrap? (gx#&AST-e w4)) => #f)
        (check (eq? (gx#&AST-e w4) base) => #t)
        ;; Involutive cancellation peels outermost marks in exact reverse order
        (let* ((w3 (gx#stx-apply-mark w4 m4))
               (w2 (gx#stx-apply-mark w3 m3))
               (w1 (gx#stx-apply-mark w2 m2))
               (w0 (gx#stx-apply-mark w1 m1)))
          (check (gx#syntax-wrap? w3) => #t)
          (check (gx#syntax-wrap? (gx#&AST-e w3)) => #f)
          (check (gx#syntax-wrap? w2) => #t)
          (check (gx#syntax-wrap? w1) => #t)
          (check (eq? w0 base) => #t))
        ;; Push marks down via syntax-e and stx-pair-car: children also stay depth-1!
        (let* ((pair-e (gx#syntax-e w4))
               (hd (car pair-e))
               (tl (cdr pair-e))
               (hd2 (gx#stx-pair-car w4)))
          (check (gx#syntax-wrap? hd) => #t)
          (check (gx#syntax-wrap? (gx#&AST-e hd)) => #f)
          (check (gx#stx-e hd) => 'alpha)
          (check (gx#stx-e hd2) => 'alpha)
          (check (gx#syntax-wrap? tl) => #t)
          (check (gx#syntax-wrap? (gx#&AST-e tl)) => #f)
          ;; Unwrapped identifier preserves exact outermost-first mark order [m4 m3 m2 m1]
          (let ((id-wrap (gx#stx-unwrap hd)))
            (check (gx#identifier-wrap? id-wrap) => #t)
            (check (gx#&AST-e id-wrap) => 'alpha)
            (check (gx#&identifier-wrap-marks id-wrap) => [m4 m3 m2 m1])))
        ;; stx-wrap (innermost-first) vs stx-rewrap (outermost-first) & cancellation
        (let* ((wp (gx#stx-wrap 'foo [m1 m2 m3]))
               (wr (gx#stx-rewrap 'foo [m3 m2 m1]))
               (wc (gx#stx-wrap 'foo [m1 m2 m2 m1])))
          (check (eq? wc 'foo) => #t)
          (check (gx#&identifier-wrap-marks (gx#stx-unwrap wp)) => [m3 m2 m1])
          (check (gx#&identifier-wrap-marks (gx#stx-unwrap wr)) => [m3 m2 m1]))
        ;; Sealed syntax-quote ignores all marks
        (let ((sq (gx#make-syntax-quote '(sealed-head tail) #f #f [])))
          (check (eq? (gx#stx-apply-mark sq m1) sq) => #t)
          (check (eq? (gx#stx-wrap sq [m1 m2 m3]) sq) => #t)
          (check (eq? (gx#stx-rewrap sq [m3 m2 m1]) sq) => #t))))

    (test-case "4-slot lazy MRU cache coherence across epoch invalidation"
      (let* ((cache (gx#make-expander-lazy-cache)))
        (check (vector-length cache) => 31)
        (let ((ep0 (gx#core-expander-invalidation-epoch)))
          (check (vector-ref cache 0) => ep0)
          ;; Populate slots 2..9 artificially and verify epoch bump clears ALL 4 slots
          (vector-set! cache 2 'ctx0) (vector-set! cache 3 't0)
          (vector-set! cache 4 'ctx1) (vector-set! cache 5 't1)
          (vector-set! cache 6 'ctx2) (vector-set! cache 7 't2)
          (vector-set! cache 8 'ctx3) (vector-set! cache 9 't3)
          ;; Force a real epoch bump via invalidation on a nonexistent path? No, use
          ;; `core-expander-bump-invalidation-epoch!` under module registry mutex via
          ;; a real temp module invalidation or direct check.
          (let* ((tmp (create-temporary-directory))
                 (mpath (path-expand "ep-mod.ss" tmp)))
            (unwind-protect
              (begin
                (write-file! mpath "(export x) (def x 42)\n")
                (let ((m (gx#import-module mpath #f #f)))
                  (check (gx#module-context? m) => #t))
                (gx#core-invalidate-module! mpath)
                (let* ((ep1 (gx#core-expander-invalidation-epoch))
                       (dummy-ctx (gx#make-local-context))
                       (dummy-lazy (vector 'frozen 0 '())))
                  (check (> ep1 ep0) => #t)
                  (gx#core-context-resolve-lazy/cached dummy-ctx dummy-lazy 'nonexistent-sym cache)
                  (check (vector-ref cache 0) => ep1)
                  ;; Slot 0 holds dummy-ctx; slots 1, 2, 3 (indices 4..9) MUST all be cleared (#f)!
                  (check (vector-ref cache 4) => #f)
                  (check (vector-ref cache 5) => #f)
                  (check (vector-ref cache 6) => #f)
                  (check (vector-ref cache 7) => #f)
                  (check (vector-ref cache 8) => #f)
                  (check (vector-ref cache 9) => #f)))
              (with-catch void (lambda () (delete-file-or-directory tmp #t))))))))

    (test-case "pre-warmed POSIX CoW fork-zygote Stage-0 build, zero active shadowing, and fallback"
      (let* ((tmp (create-temporary-directory))
             (ext-src (path-expand "ext-src" tmp))
             (ext-lib (path-expand "ext-lib" tmp))
             (app-src (path-expand "app-src" tmp))
             (app-lib (path-expand "app-lib" tmp))
             (saved-lp (load-path))
             (saved-no-z (getenv "GERBIL_STAGE0_NO_ZYGOTE" #f)))
        (unwind-protect
          (begin
            (create-directory* ext-src)
            (create-directory* ext-lib)
            (create-directory* app-src)
            (create-directory* app-lib)
            ;; 1. Build an immutable external dependency library in ext-lib
            (write-file! (path-expand "gerbil.pkg" ext-src) "(package: extlib)\n")
            (write-file! (path-expand "helper.ss" ext-src)
              (string-append
               "(export ext-mul ext-add-macro)\n"
               "(def (ext-mul a b) (* a b))\n"
               "(defrules ext-add-macro () ((_ a b) (+ a b)))\n"))
            (make '("helper")
                  srcdir: ext-src
                  libdir: ext-lib
                  optimize: #t
                  parallelize: #t)
            ;; 2. Build a 6-module active package importing :extlib/helper (triggers Stage-0 pool!)
            (write-file! (path-expand "gerbil.pkg" app-src) "(package: zapp)\n")
            (write-file! (path-expand "base.ss" app-src)
              "(import :extlib/helper)\n(export base-val)\n(def (base-val) (ext-add-macro (ext-mul 3 4) 1))\n")
            (write-file! (path-expand "alpha.ss" app-src)
              "(import :extlib/helper :zapp/base)\n(export v-alpha)\n(def (v-alpha) (+ (base-val) 1))\n")
            (write-file! (path-expand "beta.ss" app-src)
              "(import :extlib/helper :zapp/base)\n(export v-beta)\n(def (v-beta) (+ (base-val) 2))\n")
            (write-file! (path-expand "gamma.ss" app-src)
              "(import :extlib/helper :zapp/alpha :zapp/beta)\n(export v-gamma)\n(def (v-gamma) (+ (v-alpha) (v-beta)))\n")
            (write-file! (path-expand "delta.ss" app-src)
              "(import :extlib/helper :zapp/gamma)\n(export v-delta)\n(def (v-delta) (ext-mul (v-gamma) 2))\n")
            (write-file! (path-expand "top.ss" app-src)
              "(import :extlib/helper :zapp/delta)\n(export answer)\n(def (answer) (ext-add-macro (v-delta) 5))\n")

            (set-load-path! (cons app-lib (cons ext-lib saved-lp)))
            (setenv "GERBIL_STAGE0_NO_ZYGOTE")
            (make '("base" "alpha" "beta" "gamma" "delta" "top")
                  srcdir: app-src
                  libdir: app-lib
                  optimize: #t
                  parallelize: #t)
            ;; Verify CoW Zygote actually forked Stage-0 workers on supported POSIX hosts
            (when (zygote-supported?)
              (check (> (stage0-zygote-fork-count) 0) => #t))
            (check (count-s0z-dirs) => 0)
            ;; Verify built artifact computes exact expected result in fresh gxi
            (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
                   (out1 (call-with-input-process
                           [path: gxi
                            arguments: ["-e" "(import :zapp/top) (display (answer))"]
                            environment: (cons (string-append "GERBIL_LOADPATH=" app-lib ":" ext-lib)
                                               (map (lambda (kv) (string-append (car kv) "=" (cdr kv)))
                                                    (filter (lambda (kv) (not (equal? (car kv) "GERBIL_LOADPATH")))
                                                            (get-environment-variables))))]
                           read-line)))
              ;; base=13, alpha=14, beta=15, gamma=29, delta=58, answer=63
              (check out1 => "63"))

            ;; 3. Edit active module `base.ss` (13 -> 23) and rebuild with Zygote enabled:
            ;;    proves `inv_ZeroActiveModuleShadowingInZygote`!
            (thread-sleep! 0.05)
            (write-file! (path-expand "base.ss" app-src)
              "(import :extlib/helper)\n(export base-val)\n(def (base-val) (ext-add-macro (ext-mul 3 4) 11))\n")
            (make '("base" "alpha" "beta" "gamma" "delta" "top")
                  srcdir: app-src
                  libdir: app-lib
                  force: #t
                  optimize: #t
                  parallelize: #t)
            (when (zygote-supported?)
              (check (> (stage0-zygote-fork-count) 0) => #t))
            (check (count-s0z-dirs) => 0)
            (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
                   (out2 (call-with-input-process
                           [path: gxi
                            arguments: ["-e" "(import :zapp/top) (display (answer))"]
                            environment: (cons (string-append "GERBIL_LOADPATH=" app-lib ":" ext-lib)
                                               (map (lambda (kv) (string-append (car kv) "=" (cdr kv)))
                                                    (filter (lambda (kv) (not (equal? (car kv) "GERBIL_LOADPATH")))
                                                            (get-environment-variables))))]
                           read-line)))
              ;; base=23, alpha=24, beta=25, gamma=49, delta=98, answer=103
              (check out2 => "103"))

            ;; 4. Verify GERBIL_STAGE0_NO_ZYGOTE=1 cleanly falls back to compiled direct workers
            (setenv "GERBIL_STAGE0_NO_ZYGOTE" "1")
            (make '("base" "alpha" "beta" "gamma" "delta" "top")
                  srcdir: app-src
                  libdir: app-lib
                  force: #t
                  optimize: #t
                  parallelize: #t)
            (check (stage0-zygote-fork-count) => 0)
            (check (count-s0z-dirs) => 0))
          (begin
            (set-load-path! saved-lp)
            (if saved-no-z
              (setenv "GERBIL_STAGE0_NO_ZYGOTE" saved-no-z)
              (setenv "GERBIL_STAGE0_NO_ZYGOTE"))
            (with-catch void (lambda () (delete-file-or-directory tmp #t)))))))))
