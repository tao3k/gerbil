;;; -*- Gerbil -*-
;;; Domain tests for 128-slot direct-mapped whole-chain & hook cache,
;;; direct %#quote datum bypass, single-unwrap expression head fusion,
;;; and single-step core sugar macro collapse.
(import :std/test
        :gerbil/expander)
(export direct-mapped-hook-cache-quote-bypass-and-sugar-collapse-test)

(def direct-mapped-hook-cache-quote-bypass-and-sugar-collapse-test
  (test-suite "direct-mapped hook cache, quote bypass, and single-step sugar collapse"
    (test-case "256-slot direct-mapped cache: zero-write hits, bucket collision preservation, and evicted source-put coherence"
      (let* ((cache (gx#make-expander-lazy-cache))
             (root (gx#core-context-root))
             ;; Construct two distinct contexts whose symbol IDs collide on the same
             ;; 256-slot bucket `(fxand (##symbol-hash id) 255)`.
             (sym1 'dm-src-mod-0)
             (b1 (fxand (##symbol-hash sym1) 255))
             (sym2 (let lp ((i 1))
                     (let ((s (string->symbol (string-append "dm-colliding-pre-" (number->string i)))))
                       (if (fx= (fxand (##symbol-hash s) 255) b1)
                         s
                         (lp (fx1+ i))))))
             (pre-parent (gx#make-prelude-context root))
             (_ (set! (gx#&expander-context-id pre-parent) sym2))
             (src-mod (gx#make-module-context sym1 pre-parent 'dm-src-mod-0 "/tmp/dm-src-mod-0.ss"))
             (top (gx#make-top-context root)))
        (check (vector-length cache) => 31)
        (check (vector? (vector-ref cache 29)) => #t)
        (check (vector-length (vector-ref cache 29)) => 256)
        (gx#core-context-put! src-mod 'k1 (gx#make-local-binding 'k1 'k1 0))
        (parameterize ((gx#current-expander-lazy-cache cache))
          ;; Promote src-mod into dm-vec[b1] and chain-cmap
          (check (gx#binding-id (gx#core-context-resolve-at src-mod 0 'k1)) => 'k1)
          (let* ((dm (vector-ref cache 29))
                 (e1 (vector-ref dm b1)))
            (check (vector? e1) => #t)
            (check (eq? (vector-ref e1 0) src-mod) => #t)
            ;; Direct-mapped hit returns exact binding and preserves entry identity
            (check (gx#binding-id (gx#core-context-resolve-at src-mod 0 'k1)) => 'k1)
            (check (eq? (vector-ref dm b1) e1) => #t)
            ;; Compute direct %#quote mode on src-mod
            (check (gx#core-resolve-direct-hook-mode/env 'quote 0 src-mod '()) => 'direct)
            (check (vector-ref e1 5) => 'direct)
            ;; Now access colliding context pre-parent -> evicts src-mod from dm-vec[b1],
            ;; but src-mod entry MUST remain preserved in chain-cmap (slot 10)!
            (check (gx#binding-id (gx#core-context-resolve-at pre-parent 0 '%#quote)) => '%#quote)
            (check (eq? (vector-ref (vector-ref dm b1) 0) pre-parent) => #t)
            (check (eq? (gc-table-ref (vector-ref cache 10) src-mod #f) e1) => #t)
            ;; Mutate src-mod WHILE evicted from dm-vec[b1]: chain-cmap fallback must keep
            ;; src-mod entry coherent and selectively invalidate %#quote mode!
            (gx#core-context-put! src-mod 'k1 (gx#make-local-binding 'k1-v2 'k1 0))
            (check (vector-ref e1 5) => 'direct)
            (gx#core-context-put! src-mod '%#quote (gx#make-local-binding 'custom-q '%#quote 0))
            (check (vector-ref e1 5) => 'uncomputed)
            ;; Re-accessing src-mod sees updated k1-v2 AND custom %#quote -> 'fallback
            (check (gx#binding-id (gx#core-context-resolve-at src-mod 0 'k1)) => 'k1-v2)
            (check (gx#core-resolve-direct-hook-mode/env 'quote 0 src-mod '()) => 'fallback)
            (check (vector-ref e1 5) => 'custom)
            ;; Unbind %#quote in src-mod -> falls back to root canonical %#quote again!
            (gx#core-context-put! src-mod '%#quote #f)
            (check (gx#core-resolve-direct-hook-mode/env 'quote 0 src-mod '()) => 'direct)
            ;; Mutable top-context NEVER enters dm-vec or chain-cmap
            (check (gx#binding-id (gx#core-context-resolve-at top 0 '%#quote)) => '%#quote)
            (check (gc-table-ref (vector-ref cache 10) top #f) => #f)
            ;; Epoch bump clears BOTH dm-vec and chain-cmap
            (gx#core-expander-bump-invalidation-epoch!)
            (gx#core-expander-cache-prepare!)
            (check (vector-ref dm b1) => #f)
            (check (gc-table-ref (vector-ref cache 10) src-mod #f) => #f)))))

    (test-case "direct %#quote datum bypass respects local shadow, custom macro, vector datums, and marks"
      (let* ((cache (gx#make-expander-lazy-cache))
             (root (gx#core-context-root))
             (pre (gx#make-prelude-context root))
             (src-mod (gx#make-module-context 'dm-quote-test pre 'dm-quote-test "/tmp/dm-quote-test.ss"))
             (loc (gx#make-local-context src-mod)))
        (parameterize ((gx#current-expander-lazy-cache cache)
                       (gx#current-expander-context src-mod)
                       (gx#current-expander-marks '())
                       (gx#current-expander-phi 0))
          ;; Warm direct-mapped entry for src-mod
          (gx#core-context-resolve-at src-mod 0 '%#quote)
          ;; Direct datum expansion for int, bool #f, string, keyword, vector with AST element
          (check (gx#syntax->datum (gx#core-expand-expression 42)) => '(%#quote 42))
          (check (gx#syntax->datum (gx#core-expand-expression #f)) => '(%#quote #f))
          (check (gx#syntax->datum (gx#core-expand-expression "hello")) => '(%#quote "hello"))
          (check (gx#syntax->datum (gx#core-expand-expression foo:)) => '(%#quote foo:))
          (let ((vec-stx (vector (make-AST 1 #f) (make-AST 'a #f))))
            (check (gx#syntax->datum (gx#core-expand-expression vec-stx)) => '(%#quote #(1 a))))
          ;; Local shadow of %#quote MUST disable direct bypass
          (gx#core-context-put! loc '%#quote
            (gx#make-syntax-binding '%#quote '%#quote 0
              (gx#make-macro-expander
               (lambda (stx)
                 (gx#core-quote-form/env '%#quote ['shadowed] #f root '())))))
          (parameterize ((gx#current-expander-context loc))
            (check (gx#core-resolve-direct-hook-mode/env 'quote 0 loc '()) => 'fallback)
            (check (gx#syntax->datum (gx#core-expand-expression 99)) => '(%#quote shadowed))))))

    (test-case "single-step core sugar collapse preserves semantics, scoping, errors, and $e hygiene"
      ;; let / let* / letrec / letrec* / named let / values
      (check (let ((a 10) (b 20)) (+ a b)) => 30)
      (check (let (x 7) (* x 6)) => 42)
      (check (let (((values a b) (values 3 4)) (c 5)) (+ a b c)) => 12)
      (check (let ((values a b) (values 8 9)) (+ a b)) => 17)
      (check (let () (def x 11) (+ x 1)) => 12)
      (check (let* ((a 1) (b (+ a 2)) (c (+ b 3))) (+ a b c)) => 10)
      (check (let* (a 5) (def b (+ a 1)) (+ a b)) => 11)
      (check (let* () (def z 99) z) => 99)
      (check (let* (((values x y) (values 2 3)) (z (+ x y))) (* x y z)) => 30)
      (check (let lp ((n 5) (acc 1)) (if (= n 0) acc (lp (- n 1) (* acc n)))) => 120)
      (check (letrec ((even? (lambda (n) (if (= n 0) #t (odd? (- n 1)))))
                      (odd?  (lambda (n) (if (= n 0) #f (even? (- n 1))))))
               (even? 10)) => #t)
      (check (letrec* ((a 2) (b (+ a 3)) (f (lambda () (+ a b)))) (f)) => 7)
      ;; and / or / when / unless / cond
      (check (and) => #t)
      (check (and 42) => 42)
      (check (and 1 2 3) => 3)
      (check (and 1 #f (error "must not run")) => #f)
      (check (or) => #f)
      (check (or 42) => 42)
      (check (or #f #f 99 (error "must not run")) => 99)
      ;; $e hygiene check for single-step or & cond
      (let (($e 123))
        (check (or #f $e) => 123)
        (check (or #f #f $e) => 123)
        (check (cond (#f 1) ($e) (else 0)) => 123)
        (check (cond (#f 1) ($e => (lambda (v) (+ v $e))) (else 0)) => 246))
      ;; Single-evaluation check for or & cond (test) / (test => K)
      (let ((calls 0))
        (check (or (begin (set! calls (+ calls 1)) #f)
                   (begin (set! calls (+ calls 1)) 77)
                   (begin (set! calls (+ calls 1)) 88)) => 77)
        (check calls => 2))
      (let ((calls 0))
        (check (cond ((begin (set! calls (+ calls 1)) #f) => values)
                     ((begin (set! calls (+ calls 1)) 10) => (lambda (v) (* v 3)))
                     (else 0)) => 30)
        (check calls => 2))
      ;; cond branch local scope + else + when/unless
      (check (cond (#f 1) (#t (def k 8) (+ k 2)) (else 0)) => 10)
      (check (cond (else (def k 4) (* k 5))) => 20)
      (check (when #t 1 2 3) => 3)
      (check (void? (when #f (error "must not run"))) => #t)
      (check (unless #f 4 5 6) => 6)
      (check (void? (unless #t (error "must not run"))) => #t)
      ;; Malformed sugar forms MUST still raise syntax-error
      (let ((ctx (gx#import-module ':gerbil/core)))
        (parameterize ((gx#current-expander-context ctx)
                       (gx#current-expander-marks '())
                       (gx#current-expander-phi 0))
          (check-exception (gx#core-expand-expression '(let ((a 1)))) SyntaxError?)
          (check-exception (gx#core-expand-expression '(let ((#f 1)) 2)) SyntaxError?)
          (check-exception (gx#core-expand-expression '(let* ((a 1)))) SyntaxError?)
          (check-exception (gx#core-expand-expression '(cond (else 1) (#t 2))) SyntaxError?)
          (check-exception (gx#core-expand-expression '(cond (else))) SyntaxError?))))))
