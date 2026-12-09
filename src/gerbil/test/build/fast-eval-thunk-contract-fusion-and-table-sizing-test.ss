;;; -*- Gerbil -*-
;;; Domain tests for zero-##eval closed thunk fast-evaluation, single-step
;;; contract `using`/`with-class`/`with-interface`/`with-contract` fusion,
;;; inline nullable checks, zero-`syntax-case` `with-dispatch-arguments`,
;;; and right-sized expander hash-table coherence.
(import :std/test
        :gerbil/expander)
(export fast-eval-thunk-contract-fusion-and-table-sizing-test)

(defstruct box-rec (a b) transparent: #t)
(interface Greeter (greet (x : :string)) => :string)
(defstruct greeter-impl (prefix) transparent: #t)
(defmethod {greet greeter-impl}
  (lambda (self (x : :string))
    (string-append (greeter-impl-prefix self) x)))

;; Typed procedures exercising pure-positional, nullable, optional, keyword, and rest paths
(def (typed-pos (s : :string) (n : :fixnum) (b : :boolean))
  (if b (string-append s ":" (number->string n)) s))

(def (typed-nullable (s :? :string) (n :? :fixnum))
  (list (or s "none") (or n -1)))

(def (typed-opt-ref (a : :fixnum) (b : :fixnum := (fx+ a 10)))
  (fx+ a b))

(def (typed-kw-rest (a : :string) prefix: (p : :string := "[") suffix: (q : :string := "]") . rest)
  (list (string-append p a q) rest))

;; Global cell used to verify closed fast-eval thunks late-read globals
(def __fast-eval-thunk-test-cell 101)
(##global-var-set!
 (##make-global-var '__fast-eval-thunk-test-fn-global)
 (lambda (x) (fx+ x __fast-eval-thunk-test-cell)))

(def fast-eval-thunk-contract-fusion-and-table-sizing-test
  (test-suite "fast-eval closed thunks, contract fusion, and right-sized expander tables"
    (test-case "closed thunk fast-eval freezes lexical context, late-reads globals, and rejects unready lambdas"
      ;; 1. Zero-arg closed thunk with %#call/%#ref/%#quote/%#quote-syntax is accepted
      (let* ((ctx (gx#make-top-context))
             (sq-id (gx#core-quote-syntax 'lexical-token #f ctx '()))
             (ready-thunk
              (gx#core-quote-form/env
               '%#lambda
               (list '()
                     (gx#core-quote-form/env
                      '%#call
                      (list (gx#core-quote-form/env '%#ref (list '##vector) #f ctx '())
                            (gx#core-quote-form/env '%#quote-syntax (list sq-id) #f ctx '())
                            (gx#core-quote-form/env
                             '%#call
                             (list (gx#core-quote-form/env '%#ref (list '__fast-eval-thunk-test-fn-global) #f ctx '())
                                   (gx#core-quote-form/env '%#quote (list 7) #f ctx '()))
                             #f ctx '()))
                      #f ctx '()))
               #f ctx '())))
        (check (gx#core-fast-eval-expr-ready? ready-thunk) => #t)
        (let ((fn (gx#core-fast-eval-expr! ready-thunk)))
          (check (procedure? fn) => #t)
          ;; Invoke under a DIFFERENT current-expander-context to verify frozen quote-syntax
          (let ((other-ctx (gx#make-top-context)))
            (parameterize ((gx#current-expander-context other-ctx))
              (let ((res (fn)))
                (check (gx#syntax-quote-context (vector-ref res 0)) => ctx)
                (check (vector-ref res 1) => 108)))
            ;; Mutate global cell and verify Scheme late-binding is preserved
            (set! __fast-eval-thunk-test-cell 202)
            (try
              (parameterize ((gx#current-expander-context other-ctx))
                (let ((res2 (fn)))
                  (check (gx#syntax-quote-context (vector-ref res2 0)) => ctx)
                  (check (vector-ref res2 1) => 209)))
              (finally
                (set! __fast-eval-thunk-test-cell 101))))))

      ;; 2. Non-zero-arity lambda and unbound rator MUST be rejected by core-fast-eval-expr-ready?
      (let* ((ctx (gx#make-top-context))
             (non-zero
              (gx#core-quote-form/env
               '%#lambda
               (list (list 'x)
                     (gx#core-quote-form/env '%#quote (list 1) #f ctx '()))
               #f ctx '()))
             (unbound-body
              (gx#core-quote-form/env
               '%#lambda
               (list '()
                     (gx#core-quote-form/env
                      '%#call
                      (list (gx#core-quote-form/env '%#ref (list 'definitely-unbound-fast-eval-sym-xyz) #f ctx '()))
                      #f ctx '()))
               #f ctx '())))
        (check (gx#core-fast-eval-expr-ready? non-zero) => #f)
        (check (gx#core-fast-eval-expr-ready? unbound-body) => #f)))

    (test-case "direct using/with-class/with-interface/with-contract, inline nullable, batch fusion, and shadowing"
      ;; Distinct-var multi-spec class batch + internal definitions inside direct %#let-syntax body
      (let ((r (box-rec "hi" 42))
            (s "ok")
            (n 7))
        (check
          (using ((r : box-rec) (s : :string) (n : :fixnum))
            (def combined (string-append r.a ":" s ":" (number->string (fx+ r.b n))))
            combined)
          => "hi:ok:49"))

      ;; Nullable :? inline check accepts #f and valid instances, rejects bad values with ContractViolation
      (check (typed-nullable #f #f) => '("none" -1))
      (check (typed-nullable "abc" 9) => '("abc" 9))
      (check-exception (typed-nullable 123 #f) ContractViolation?)
      (check-exception (typed-nullable #f "bad") ContractViolation?)

      ;; Left-to-right contract violation ordering in multi-spec batch
      (check-exception
        (let ((a 123) (b "bad"))
          (using ((a : :string) (b : :fixnum))
            (list a b)))
        (lambda (e)
          (and (ContractViolation? e)
               (equal? (pgetq contract: (Error-irritants e)) 'string?))))

      ;; Duplicate variable in multi-spec breaks batch cleanly and preserves inner shadowing
      (let ((x (box-rec "outer" 1)))
        (check
          (using ((x : box-rec) (x : :t))
            (box-rec? x))
          => #t))

      ;; Interface using + dotted method dispatch + nullable interface
      (let ((g (greeter-impl "hello ")))
        (check (using (g : Greeter) (g.greet "world")) => "hello world")
        (check (using (g :? Greeter) (and g (g.greet "ok"))) => "hello ok"))
      (let ((g #f))
        (check (using (g :? Greeter) g) => #f))

      ;; Standalone with-class / with-contract
      (let ((v 10))
        (check (with-class (v : :fixnum) (def y (fx+ v 5)) y) => 15)
        (check (with-contract (v :~ fixnum?) (def z (fx* v 2)) z) => 20)
        (check-exception (with-contract (v :~ string?) v) ContractViolation?)))

    (test-case "with-dispatch-arguments positional parallel fast path and optional/keyword/rest general path"
      ;; Pure positional fast path
      (check (typed-pos "a" 3 #t) => "a:3")
      (check (typed-pos "a" 3 #f) => "a")
      (check-exception (typed-pos 99 3 #t) ContractViolation?)

      ;; Optional default referencing earlier formal parameter (sequential scope preserved)
      (check (typed-opt-ref 5) => 20)
      (check (typed-opt-ref 5 2) => 7)

      ;; Keywords + rest tail
      (check (typed-kw-rest "x") => '("[x]" ()))
      (check (typed-kw-rest "x" prefix: "<" suffix: ">" 1 2) => '("<x>" (1 2)))

      ;; Direct arity mismatch rejection on pure-positional dispatch
      (let ((core-ctx (gx#import-module ':gerbil/core)))
        (parameterize ((gx#current-expander-context core-ctx))
          (check-exception
            (gx#core-expand-expression
             (gx#datum->syntax #f '(with-dispatch-arguments ((a b c) (1 2 3 4)) a)))
            SyntaxError?)
          (check-exception
            (gx#core-expand-expression
             (gx#datum->syntax #f '(with-dispatch-arguments ((a b c) (1)) a)))
            SyntaxError?))))

    (test-case "right-sized chain-cmap and source module-context tables preserve exact coherence"
      (parameterize ((gx#current-expander-lazy-cache (gx#make-expander-lazy-cache)))
        (let* ((root (gx#core-context-root))
               (src-mod (gx#make-module-context 'test/right-sized-src root #f "/tmp/right-sized-src.ss"))
               (src-tab (gx#expander-context-table src-mod))
               (src-raw (##unchecked-structure-ref src-tab 1 #f #f))
               (src-vec-len (##vector-length (##unchecked-structure-ref src-raw 1 #f #f))))
          ;; Source module-context own table starts right-sized (hint 127 -> vec-len 512)
          (check (>= src-vec-len 512) => #t)
          (gx#core-context-put! src-mod 'k1 'v1)
          (let ((cache (gx#current-expander-lazy-cache)))
            ;; Populate source whole-chain cache entry
            (check (gx#core-context-resolve-at/cache src-mod 0 'k1 cache) => 'v1)
            (let* ((cmap (##vector-ref cache 10))
                   (entry (hash-ref cmap src-mod #f)))
              (check (vector? entry) => #t)
              (let* ((ctab (##vector-ref entry 1))
                     (ctab-vec-len (##vector-length (##unchecked-structure-ref ctab 1 #f #f))))
                ;; Source whole-chain ctab starts right-sized (hint 1023 -> vec-len 4096)
                (check (>= ctab-vec-len 4096) => #t)))
            ;; Mutate source binding and verify coherent cache update & cross-thread mut-ver refresh
            (gx#core-context-put! src-mod 'k1 'v2)
            (check (gx#core-context-resolve-at/cache src-mod 0 'k1 cache) => 'v2)
            ;; Simulate out-of-band cross-thread mut-ver bump on another cache instance
            (let ((cache2 (gx#make-expander-lazy-cache)))
              (check (gx#core-context-resolve-at/cache src-mod 0 'k1 cache2) => 'v2)
              (gx#core-context-put! src-mod 'k1 'v3)
              (check (gx#core-context-resolve-at/cache src-mod 0 'k1 cache2) => 'v3))))))))
