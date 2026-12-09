;;; -*- Gerbil -*-
;;; Domain tests for whole-chain MRU direct-hook mode caching (`%%ref` / `%%app`),
;;; exact `##type-id` syntax/context dispatch, zero-throwaway-allocation quoting/keying,
;;; and single-pass `let-values` / `letrec-values` / `lambda` expansion.
(import :std/test
        :gerbil/expander)

(export mru-hook-cache-typeid-dispatch-and-single-pass-bind-test)

(def (eval-in-fresh-mod exprs)
  (let* ((pre (gx#core-import-module ':gerbil/core))
         (pre-ctx (gx#make-prelude-context pre))
         (mctx (gx#make-module-context 'mru-hook-test-mod pre-ctx 'mru-hook-test-mod "mru-hook-test.ss")))
    (parameterize ((gx#current-expander-context mctx)
                   (gx#current-expander-phi 0)
                   (gx#current-expander-marks '()))
      (let ((expanded (gx#core-expand-module-body exprs)))
        (eval (gx#core-compile-top-syntax (car expanded)))))))

(def mru-hook-cache-typeid-dispatch-and-single-pass-bind-test
  (test-suite "MRU direct-hook cache, exact type-id dispatch, and single-pass bind"

    (test-case "MRU hook-mode cache preserves legacy ABI, populates coherently, and invalidates on %%ref/%%app put and epoch bump"
      (let* ((cache (gx#make-expander-lazy-cache))
             (root (gx#make-root-context))
             (pre (gx#make-prelude-context root))
             (smod (gx#make-module-context 'hook-src pre 'hook-src "hook-src.ss"))
             (ref-bind (gx#make-syntax-binding
                        '%%ref '%%ref 0
                        (gx#make-rename-macro-expander '%#ref)))
             (app-bind (gx#make-syntax-binding
                        '%%app '%%app 0
                        (gx#make-rename-macro-expander '%#call)))
             (custom-ref (gx#make-syntax-binding
                          '%%ref '%%ref 0
                          (gx#make-user-expander (lambda (stx) stx) pre 0)))
             (alias-ref (gx#make-alias-binding '%%ref '%%ref 0 'my-ref)))
        ;; Legacy ABI slots 0..14 preserved, extended to 29 slots
        (check (fx>= (vector-length cache) 29) => #t)
        (check (eq? (vector-ref cache 19) 'uncomputed) => #t)
        (check (eq? (vector-ref cache 20) 'uncomputed) => #t)
        (gx#core-context-put! smod '%%ref ref-bind)
        (gx#core-context-put! smod '%%app app-bind)
        (parameterize ((gx#current-expander-lazy-cache cache))
          ;; Promote smod into MRU slot 0 via lookup
          (check (eq? (gx#core-context-resolve-at smod 0 '%%ref) ref-bind) => #t)
          ;; Direct hook lookup populates slot 0 ref-mode and app-mode coherently
          (check (gx#core-resolve-direct-hook-mode/env 'ref 0 smod '()) => 'rename)
          (check (gx#core-resolve-direct-hook-mode/env 'app 0 smod '()) => 'rename)
          (check (vector-ref cache 19) => 'rename)
          (check (vector-ref cache 20) => 'rename)
          ;; Unrelated binding mutation does NOT invalidate ref-mode / app-mode
          (gx#core-context-put! smod 'unrelated (gx#make-runtime-binding 'unrelated 'unrelated 0))
          (check (vector-ref cache 19) => 'rename)
          (check (vector-ref cache 20) => 'rename)
          ;; Mutating %%ref invalidates ref-mode ONLY, leaving app-mode intact
          (gx#core-context-put! smod '%%ref custom-ref)
          (check (vector-ref cache 19) => 'uncomputed)
          (check (vector-ref cache 20) => 'rename)
          (check (gx#core-resolve-direct-hook-mode/env 'ref 0 smod '()) => 'fallback)
          (check (vector-ref cache 19) => 'custom)
          ;; Alias-binding for %%ref is NEVER cached as direct ('dotted / 'rename)
          (gx#core-context-put! smod '%%ref alias-ref)
          (check (vector-ref cache 19) => 'uncomputed)
          (check (gx#core-resolve-direct-hook-mode/env 'ref 0 smod '()) => 'fallback)
          (check (vector-ref cache 19) => 'custom)
          ;; Global epoch bump resets all MRU hook modes
          (gx#core-expander-bump-invalidation-epoch!)
          (gx#core-expander-cache-prepare!)
          (check (vector-ref cache 19) => 'uncomputed)
          (check (vector-ref cache 20) => 'uncomputed))))

    (test-case "MRU hook cache respects local-context shadows and non-empty mark subst tables"
      (let* ((cache (gx#make-expander-lazy-cache))
             (root (gx#make-root-context))
             (pre (gx#make-prelude-context root))
             (smod (gx#make-module-context 'hook-shadow pre 'hook-shadow "hook-shadow.ss"))
             (ref-bind (gx#make-syntax-binding
                        '%%ref '%%ref 0
                        (gx#make-rename-macro-expander '%#ref)))
             (loc (gx#make-local-context smod))
             (custom-ref (gx#make-syntax-binding
                          '%%ref '%%ref 0
                          (gx#make-user-expander (lambda (stx) stx) loc 0))))
        (gx#core-context-put! smod '%%ref ref-bind)
        (parameterize ((gx#current-expander-lazy-cache cache))
          (check (eq? (gx#core-context-resolve-at smod 0 '%%ref) ref-bind) => #t)
          ;; Before local shadow, local-context Bloom proves %%ref absent and hits MRU
          (check (gx#core-resolve-direct-hook-mode/env 'ref 0 loc '()) => 'rename)
          ;; Binding %%ref in local-context forces conservative fallback
          (gx#core-context-put! loc '%%ref custom-ref)
          (check (gx#core-resolve-direct-hook-mode/env 'ref 0 loc '()) => 'fallback)
          ;; Macro mark with empty subst resolves in mark.context and hits MRU
          (let ((m-clean (gx#make-expander-mark #f smod 0 'src)))
            (check (gx#core-resolve-direct-hook-mode/env 'ref 0 loc (list m-clean)) => 'rename))
          ;; Macro mark with non-empty subst forces conservative fallback
          (let* ((subst (make-hash-table-eq))
                 (m-subst (gx#make-expander-mark subst smod 0 'src))
                 (m-inner (gx#make-expander-mark #f smod 0 'src)))
            (hash-put! subst '%%ref '%%ref#1)
            (check (gx#core-resolve-direct-hook-mode/env 'ref 0 loc (list m-inner m-subst)) => 'fallback))
          ;; Non-zero mark phi forces conservative fallback
          (let ((m-phi1 (gx#make-expander-mark #f smod 1 'src)))
            (check (gx#core-resolve-direct-hook-mode/env 'ref 0 loc (list m-phi1)) => 'fallback)))))

    (test-case "Exact ##type-id dispatch preserves syntax predicates, mark cancellation, and syntax-quote sealing"
      (let* ((m1 (gx#make-expander-mark #f #f 0 'm1))
             (m2 (gx#make-expander-mark #f #f 0 'm2))
             (ast-sym (gx#make-AST 'foo 'loc1))
             (wrap1 (gx#stx-apply-mark ast-sym m1))
             (wrap12 (gx#stx-apply-mark wrap1 m2))
             (wrap-cancel (gx#stx-apply-mark wrap1 m1))
             (sq (gx#make-syntax-quote 'bar 'loc2 #f (list m1)))
             (sq-wrapped (gx#stx-apply-mark sq m2))
             (idw (gx#make-identifier-wrap 'baz 'loc3 (list m1)))
             (pair-wrap (gx#stx-apply-mark (gx#make-AST '(a b) 'loc4) m1)))
        (check (gx#identifier? 'foo) => #t)
        (check (gx#identifier? ast-sym) => #t)
        (check (gx#identifier? wrap1) => #t)
        (check (gx#identifier? wrap12) => #t)
        (check (gx#identifier? wrap-cancel) => #t)
        (check (gx#identifier? sq-wrapped) => #t)
        (check (gx#identifier? idw) => #t)
        (check (gx#identifier? pair-wrap) => #f)
        (check (gx#stx-pair? pair-wrap) => #t)
        (check (gx#stx-null? (gx#stx-apply-mark '() m1)) => #t)
        (check (gx#sealed-syntax? sq-wrapped) => #t)
        (check (eq? (gx#sealed-syntax-unwrap sq-wrapped) sq) => #t)
        ;; Mark cancellation restores inner AST
        (check (eq? wrap-cancel ast-sym) => #t)
        ;; Zero-alloc core-quote-syntax/env matches stx-unwrap across all syntax forms
        (let* ((root (gx#make-root-context))
               (q1 (gx#core-quote-syntax/env wrap1 'fallback root '()))
               (q2 (gx#core-quote-syntax/env wrap1 'fallback root (list m1)))
               (q3 (gx#core-quote-syntax/env sq-wrapped 'fallback root (list m2)))
               (q4 (gx#core-quote-syntax/env idw 'fallback root (list m1))))
          (check (gx#stx-e q1) => 'foo)
          (check (gx#stx-source q1) => 'loc1)
          (check (gx#syntax-quote-marks q1) => (list m1))
          ;; Cancel m1 with env mark m1
          (check (gx#syntax-quote-marks q2) => '())
          ;; Sealed syntax-quote returned identically
          (check (eq? q3 sq) => #t)
          ;; identifier-wrap mark cancellation
          (check (gx#syntax-quote-marks q4) => '()))
        ;; Zero-alloc core-identifier-key/env matches symbol, AST, wrap, idw, sq
        (check (gx#core-identifier-key/env ast-sym '()) => 'foo)
        (check (gx#core-identifier-key/env ast-sym (list m1)) => (cons 'foo m1))
        (check (gx#core-identifier-key/env wrap1 '()) => (cons 'foo m1))
        (check (gx#core-identifier-key/env idw '()) => (cons 'baz m1))
        (check (gx#core-identifier-key/env sq '()) => (cons 'bar m1))))

    (test-case "Single-pass let-values, letrec-values, letrec*-values, and lambda preserve scoping and binder shapes"
      ;; let-values evaluates RHS in outer context before binding LHS (including #f ignored binder)
      (check (eval-in-fresh-mod
              '((let ((x 10))
                  (%#let-values (((x) (+ x 5))
                                 ((y #f z) (values x 99 (+ x 1))))
                    (list x y z)))))
             => '(15 10 11))
      ;; Empty let-values and single-binding fast path
      (check (eval-in-fresh-mod
              '((let-values ()
                  (let-values (((a) 42))
                    (let-values (((a) (+ a 8)))
                      a)))))
             => 50)
      ;; letrec-values / letrec*-values bind all LHS before expanding RHS
      (check (eval-in-fresh-mod
              '((letrec-values (((even?) (lambda (n) (if (zero? n) #t (odd? (- n 1)))))
                                ((odd?)  (lambda (n) (if (zero? n) #f (even? (- n 1))))))
                  (list (even? 6) (odd? 6)))))
             => '(#t #f))
      (check (eval-in-fresh-mod
              '((%#letrec*-values (((a) 3)
                                   ((b) (* a 4))
                                   ((c #f) (values (+ a b) 0)))
                  c)))
             => 15)
      ;; lambda with proper, improper rest, single rest symbol, and #f ignored params
      (check (eval-in-fresh-mod
              '((let ((f1 (%#lambda (a #f b . rest) (list a b rest)))
                      (f2 (%#lambda args (length args)))
                      (f3 (%#lambda () 'ok)))
                  (list (f1 1 2 3 4 5) (f2 'a 'b 'c) (f3)))))
             => '((1 3 (4 5)) 3 ok))
      ;; Custom %%ref and %%app shadows still work inside let-values & lambda
      (check (eval-in-fresh-mod
              '((let ((x 10))
                  (let-syntax ((%%ref (syntax-rules ()
                                        ((_ id) (%#call (%#ref +) (%#ref id) 5)))))
                    x))))
             => 15))))
