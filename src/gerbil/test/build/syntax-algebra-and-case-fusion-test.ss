;;; -*- Gerbil -*-
;;; Domain test suite for syntax-wrapper algebra, single-hop AST peel,
;;; fused syntax-case pair/splice dispatch, fast %%app-dotted, fast ~let,
;;; and core-quote-form equivalence.
(import :std/test
        :gerbil/expander)
(export syntax-algebra-and-case-fusion-test)

(def (mk-mark ctx)
  (gx#make-expander-mark #f ctx 0 #f))

(def syntax-algebra-and-case-fusion-test
  (test-suite "syntax-wrapper algebra and fused syntax-case dispatch"

    (test-case "stx-pair-e, stx-pair-car, stx-pair-cdr match syntax-e across AST, wrap, quote, and (#f . #f)"
      (let* ((ctx (gx#make-root-context))
             (m1 (mk-mark ctx))
             (m2 (mk-mark ctx))
             (src1 (vector "outer.ss" 10 1))
             (src2 (vector "inner.ss" 20 2))
             (raw-pair (cons 'a 'b))
             (false-pair (cons #f #f))
             (ast-pair (gx#make-AST raw-pair src2))
             (ast-false (gx#make-AST false-pair src2))
             (wrap-ast-1 (gx#stx-apply-mark ast-pair m1))
             (wrap-ast-2 (gx#stx-apply-mark wrap-ast-1 m2))
             (wrap-false (gx#stx-apply-mark ast-false m1))
             (sq-pair (gx#make-syntax-quote raw-pair src2 ctx (list m1)))
             (wrap-sq (gx#make-syntax-wrap sq-pair src1 m2))
             (idw (gx#make-identifier-wrap 'x src2 (list m1)))
             (ast-sym (gx#make-AST 'x src2))
             (wrap-sym (gx#stx-apply-mark ast-sym m1)))
        ;; Pair forms: stx-pair-e agrees with syntax-e and stx-pair-car/cdr agree with car/cdr
        (for-each
         (lambda (stx)
           (let ((pe (gx#stx-pair-e stx))
                 (se (gx#syntax-e stx))
                 (pc (gx#stx-pair-car stx gx#+stx-not-pair+))
                 (pd (gx#stx-pair-cdr stx gx#+stx-not-pair+)))
             (check (pair? pe) => #t)
             (check (gx#stx-pair? stx) => #t)
             (check (gx#syntax->datum pe) => (gx#syntax->datum se))
             (check (gx#syntax->datum pc) => (gx#syntax->datum (car se)))
             (check (gx#syntax->datum pd) => (gx#syntax->datum (cdr se)))
             (check (not (eq? pc gx#+stx-not-pair+)) => #t)
             (check (not (eq? pd gx#+stx-not-pair+)) => #t)))
         (list raw-pair false-pair ast-pair ast-false wrap-ast-1 wrap-ast-2
               wrap-false sq-pair wrap-sq))
        ;; syntax-quote inside syntax-wrap preserves sealing (outer m2 is NOT applied)
        (let ((pe-sq (gx#stx-pair-e wrap-sq)))
          (check (car pe-sq) => 'a)
          (check (cdr pe-sq) => 'b)
          (check (gx#stx-pair-car wrap-sq) => 'a)
          (check (gx#stx-pair-cdr wrap-sq) => 'b))
        ;; (#f . #f) is never confused with +stx-not-pair+
        (check (gx#stx-e (gx#stx-pair-car wrap-false gx#+stx-not-pair+)) => #f)
        (check (gx#stx-e (gx#stx-pair-cdr wrap-false gx#+stx-not-pair+)) => #f)
        ;; Non-pair forms return #f from stx-pair-e and sentinel from stx-pair-car/cdr
        (for-each
         (lambda (non-pair)
           (check (gx#stx-pair? non-pair) => #f)
           (check (gx#stx-pair-e non-pair) => #f)
           (check (eq? (gx#stx-pair-car non-pair gx#+stx-not-pair+) gx#+stx-not-pair+) => #t)
           (check (eq? (gx#stx-pair-cdr non-pair gx#+stx-not-pair+) gx#+stx-not-pair+) => #t))
         (list '() #f 42 'sym idw ast-sym wrap-sym))))

    (test-case "stx-unwrap single-hop AST peel preserves inner AST source and canonical marks"
      (let* ((ctx (gx#make-root-context))
             (m1 (mk-mark ctx))
             (m2 (mk-mark ctx))
             (src-outer (vector "outer.ss" 1 1))
             (src-inner (vector "inner.ss" 99 7))
             (ast-id (gx#make-AST 'foo src-inner))
             (wrap1 (gx#make-syntax-wrap ast-id src-outer m1))
             (wrap2 (gx#make-syntax-wrap ast-id src-outer (list m2 m1)))
             (u1 (gx#stx-unwrap wrap1))
             (u2 (gx#stx-unwrap wrap2)))
        (check (gx#identifier-wrap? u1) => #t)
        (check (gx#stx-e u1) => 'foo)
        (check (gx#stx-source u1) => src-inner)
        (check (gx#identifier-wrap-marks u1) => (list m1))
        (check (gx#identifier-wrap? u2) => #t)
        (check (gx#stx-e u2) => 'foo)
        (check (gx#stx-source u2) => src-inner)
        (check (gx#identifier-wrap-marks u2) => (list m2 m1))))

    (test-case "mark-peeled syntax-split-splice preserves nested ASTs, quote sealing, cancellation, and rlen"
      (let* ((ctx (gx#make-root-context))
             (m1 (mk-mark ctx))
             (m2 (mk-mark ctx))
             (src1 (vector "a.ss" 1 1))
             (src2 (vector "b.ss" 2 2))
             ;; Proper AST list wrapped in single mark
             (proper (gx#stx-apply-mark (gx#make-AST (list 'a 'b 'c) src1) m1))
             ;; Nested AST tail: (a . AST((b c)))
             (nested (gx#stx-apply-mark
                      (gx#make-AST (cons 'a (gx#make-AST (list 'b 'c) src2)) src1)
                      m1))
             ;; Sealed syntax-quote tail: (a . SQ((b c)))
             (quoted-tail (gx#stx-apply-mark
                           (gx#make-AST
                            (cons 'a (gx#make-syntax-quote (list 'b 'c) src2 ctx (list m2)))
                            src1)
                           m1))
             ;; Cancelling wrap tail: (a . Wrap((b c), m1)) under outer m1
             (cancel-tail (gx#stx-apply-mark
                           (gx#make-AST
                            (cons 'a (gx#stx-apply-mark (list 'b 'c) m1))
                            src1)
                           m1))
             ;; Improper list: (a b . c)
             (improper (gx#stx-apply-mark (gx#make-AST (cons 'a (cons 'b 'c)) src1) m1)))
        (let-values (((hd tl) (gx#syntax-split-splice proper 0)))
          (check (map gx#syntax->datum hd) => '(a b c))
          (check (gx#stx-null? tl) => #t)
          (check (gx#stx-identifier-marks (car hd)) => (list m1)))
        (let-values (((hd tl) (gx#syntax-split-splice proper 1)))
          (check (map gx#syntax->datum hd) => '(a b))
          (check (map gx#syntax->datum tl) => '(c)))
        (let-values (((hd tl) (gx#syntax-split-splice nested 0)))
          (check (map gx#syntax->datum hd) => '(a b c))
          (check (gx#stx-null? tl) => #t)
          (check (gx#stx-identifier-marks (caddr hd)) => (list m1)))
        (let-values (((hd tl) (gx#syntax-split-splice quoted-tail 0)))
          (check (map gx#syntax->datum hd) => '(a b c))
          (check (gx#stx-null? tl) => #t)
          ;; 'a has m1, while 'b and 'c came from sealed syntax-quote (no m1)
          (check (gx#stx-identifier-marks (car hd)) => (list m1))
          (check (cadr hd) => 'b)
          (check (caddr hd) => 'c))
        (let-values (((hd tl) (gx#syntax-split-splice cancel-tail 0)))
          (check (map gx#syntax->datum hd) => '(a b c))
          (check (gx#stx-null? tl) => #t)
          ;; 'a has m1, while 'b and 'c cancelled m1 back to bare symbols
          (check (gx#stx-identifier-marks (car hd)) => (list m1))
          (check (cadr hd) => 'b)
          (check (caddr hd) => 'c))
        (let-values (((hd tl) (gx#syntax-split-splice improper 0)))
          (check (map gx#syntax->datum hd) => '(a b))
          (check (gx#syntax->datum tl) => 'c)
          (check (gx#stx-identifier-marks tl) => (list m1)))
        ;; Vector variant matches values variant
        (let ((v (gx#syntax-split-splice->vector nested 1)))
          (check (map gx#syntax->datum (vector-ref v 0)) => '(a b))
          (check (map gx#syntax->datum (vector-ref v 1)) => '(c)))))

    (test-case "single-mark AST peel resolution preserves mark-subst precedence over lexical mark context"
      (let* ((root (gx#make-root-context))
             (lex-ctx (gx#make-local-context root))
             (use-ctx (gx#make-local-context root))
             (b-lex (gx#make-runtime-binding 'x 'x-lex 0))
             (b-sub (gx#make-runtime-binding 'x 'x-sub 0))
             (m (gx#make-expander-mark #f lex-ctx 0 #f))
             (stx-id (gx#stx-apply-mark (gx#make-AST 'x (vector "m.ss" 1 1)) m)))
        (gx#core-context-put! lex-ctx 'x b-lex)
        (check (eq? (gx#core-resolve-identifier/env stx-id 0 use-ctx '()) b-lex) => #t)
        ;; Add substitution key on mark via core-bind! in use-ctx: subst must win
        (gx#core-bind! (gx#core-identifier-key stx-id) b-sub (lambda (_ old) old) 0 use-ctx)
        (check (eq? (gx#core-resolve-identifier/env stx-id 0 use-ctx '()) b-sub) => #t)))

    (test-case "core-quote-form matches double core-quote-syntax across mark depths 0, 1, and 2"
      (let* ((ctx (gx#make-root-context))
             (m1 (mk-mark ctx))
             (m2 (mk-mark ctx))
             (src (vector "q.ss" 5 3)))
        (for-each
         (lambda (marks)
           (parameterize ((gx#current-expander-context ctx)
                          (gx#current-expander-marks marks))
             (let ((q-fast (gx#core-quote-form '%#if '(a b c) src))
                   (q-ref (gx#core-quote-syntax
                           (cons (gx#core-quote-syntax '%#if) '(a b c))
                           src)))
               (check (gx#syntax-quote? q-fast) => #t)
               (check (gx#stx-source q-fast) => (gx#stx-source q-ref))
               (check (gx#syntax-quote-context q-fast) => (gx#syntax-quote-context q-ref))
               (check (gx#syntax-quote-marks q-fast) => (gx#syntax-quote-marks q-ref))
               (let ((hd-fast (car (gx#syntax-e q-fast)))
                     (hd-ref (car (gx#syntax-e q-ref))))
                 (check (gx#syntax-quote? hd-fast) => #t)
                 (check (gx#stx-e hd-fast) => '%#if)
                 (check (gx#syntax-quote-marks hd-fast) => (gx#syntax-quote-marks hd-ref))
                 (check (cdr (gx#syntax-e q-fast)) => '(a b c))))))
         (list '() (list m1) (list m2 m1)))))

    (test-case "fast %%app-dotted, let, and ~let preserve all forms and hygiene"
      ;; Single-binding, multi-binding, values-binding, named-let, let*, letrec, letrec*
      (check (let (x 10) (+ x 5)) => 15)
      (check (let ((x 3) (y 4)) (+ x y)) => 7)
      (check (let (((values a b) (values 10 20)) (c 5)) (+ a b c)) => 35)
      (check (let ((values a b) (values 6 7)) (* a b)) => 42)
      (check (let lp ((i 0) (acc 0)) (if (< i 5) (lp (+ i 1) (+ acc i)) acc)) => 10)
      (check (let* ((a 2) (b (+ a 3)) ((values c d) (values b (* b 2)))) (+ a b c d)) => 22)
      (check (letrec ((even? (lambda (n) (if (= n 0) #t (odd? (- n 1)))))
                      (odd? (lambda (n) (if (= n 0) #f (even? (- n 1))))))
               (even? 8)) => #t)
      (check (letrec* ((a 3) (b (+ a 4))) (* a b)) => 21)
      ;; Ordinary and dotted calls under using
      (let ()
        (defstruct pair-box (x y) final: #t)
        (let ((b (make-pair-box 13 29)))
          (using (p b :- pair-box)
            (check (+ p.x p.y) => 42)))))))
