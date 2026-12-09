;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        "base"
        "method"
        "compile"
        "optimize-base"
        "optimize-xform")
(export #t)
(declare (inlining-limit 200))

;; method to optimize with context annotations
(defcompile-method (apply-optimize-annotated) (::optimize-annotated ::basic-xform)
  ()
  final:
  (%#begin-annotation optimize-annotation%))

;; method to generate the runtime representation of an AST
(defcompile-method (apply-generate-runtime-repr) (::generate-runtime-repr ::generate-runtime)
  ()
  final:
  (%#quote-syntax identity-method))

;; method to process variable refs in match/syntax-case conte4xt
(defcompile-method (apply-push-match-vars vars: vars K: K) ::push-match-vars
  (vars K)
  final:
  (%#lambda                xform-lambda%)
  (%#let-values       push-match-vars-let-values%)
  (%#letrec-values    push-match-vars-stop)
  (%#if               push-match-vars-if%)
  (%#call             push-match-vars-call%)
  (%#begin-annotation push-match-vars-stop))

;; current annotation context stack
(def current-annotation-optimizer
  (make-parameter []))

;;; apply-optimize-annotated
(def (optimize-annotation/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (ann-stx (##car tail))
         (ae (compile-ast-e* ann-stx)))
    (if (##symbol? ae)
      (let ((expr (##car (compile-ast-e* (##cdr tail)))))
        (parameterize ((current-annotation-optimizer
                        (cons ae (current-annotation-optimizer))))
          (case ae
            ((@match)
             (cond
              ((memq '@no-optimize-match (current-annotation-optimizer))
               (compile-e-fast self expr frame))
              (else
               (verbose "Optimizing match expansion")
               (optimize-match expr))))
            ((@syntax-case)
             (cond
              ((memq '@no-optimize-syntax-case (current-annotation-optimizer))
               (compile-e-fast self expr frame))
              (else
               (verbose "Optimizing syntax-case expansion")
               (optimize-syntax-case expr))))
            (else
             (compile-e-fast self expr frame)))))
      (xform-begin-annotation/frame self stx e frame))))

(def (optimize-annotation% self stx)
  (optimize-annotation/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(register-compile-frame-handler! optimize-annotation% optimize-annotation/frame)

;;; optimize-match
(def (optimize-match stx)
  (ast-case stx (%#let-values)
    ((%#let-values (((E) fail)) body)
     (let lp ((body #'body) (negation (cons #'E #'fail)) (clauses []) (konts []))
       (ast-case body (%#let-values
                       %#begin-annotation
                       @match-body)
         ((%#begin-annotation @match-body body)
          (ast-case #'body (%#let-values)
            ((%#let-values (((K) kont)) body)
             (if (null? clauses)
               ;; single arm match; nothing to optimize
               (with ([E . negate] negation)
                 (xform-wrap-source
                  ['%#let-values [[[E] negate]]
                    ['%#let-values [[[#'K] (compile-e #'kont)]]
                      #'body]]
                  stx))
               ;; we got a bunch of clauses, let's optimize
               (optimize-match-body
                stx negation
                (cons (cons #f #'(%#lambda () body))
                      clauses)
                (cons (cons #'K (compile-e #'kont))
                      konts))))
            (_
             (null? clauses)
             (with ([E . negate] negation)
               (xform-wrap-source
                ['%#let-values [[[E] negate]] #'body]
                stx)))))
         ((%#let-values (((clause) clause-body)) body)
          (ast-case #'clause-body (%#let-values
                                   %#lambda
                                   %#begin-annotation
                                   @match-else)
            ((%#lambda () (%#let-values (((K) kont)) clause-match))
             (lp #'body negation
                 (cons (cons #'clause #'(%#lambda () clause-match))
                       clauses)
                 (cons (cons #'K (compile-e #'kont))
                       konts)))
            ((%#begin-annotation @match-else match-else)
             (lp #'body
              (cons #'clause (compile-e #'match-else))
              clauses konts)))))))))

(def (optimize-match-body stx negation clauses konts)
  (def (push-variables clause kont)
    (with (([clause-name . clause-lambda] clause)
           ([K . _] kont))
      (cons clause-name (apply-push-match-vars clause-lambda vars: [] K: K))))

  (def (start-match kont)
    (ast-case kont (%#lambda)
      ((%#lambda () body) #'body)))

  (def (match-body blocks)
    (with ([[#f . start] . rest] blocks)
      (let lp ((rest rest) (body (start-match start)))
        (match rest
          ([block . rest]
           (with ([K . kont] block)
             (lp rest ['%#let-values [[[K] kont]] body])))
          (else body)))))

  (parameterize ((current-expander-context (make-local-context)))
    (let* ((clauses (map push-variables clauses konts))
           (blocks (optimize-match-basic-blocks clauses))
           (blocks (optimize-match-fold-basic-blocks blocks))
           (body (match-body blocks))
           (bind (map (match <> ([K . kont] [[K] kont]))
                      konts))
           (negate (with ([K . kont] negation) [[K] kont])))
      (xform-wrap-source
       ['%#let-values [negate]
         ['%#let-values bind body]]
       stx))))

(def (optimize-match-basic-blocks clauses)
  (let lp ((rest clauses) (blocks []))
    (match rest
      ([clause . rest]
       (lp rest (optimize-match-lift-basic-blocks clause blocks)))
      (else
       (reverse blocks)))))

(def (optimize-match-lift-basic-blocks clause blocks)
  (def (bind->args bind)
    (foldl (lambda (b r) (cons ['%#ref (car b)] r)) [] bind))

  (def (create-block body let-bind bind assert)
    (let* ((id (generate-compiler-temporary '__match))
           (id (core-quote-syntax id))
           (_ (core-bind-runtime! id))
           (block [id body bind assert])
           (continue
            ['%#call ['%#ref id] (bind->args bind) ...])
           (continue
            (if (null? let-bind)
              continue
              (let (locals (map (match <> ([id . expr] [[id] expr]))
                                let-bind))
                ['%#let-values locals continue]))))
      (values continue block)))

  (def (basic-block body bind assert)
    (ast-case body (%#if %#let-values %#ref)
      ((%#if test K E)
       (let ((values k-continue k-block)
             (create-block #'K [] bind (cons (cons #'test #t) assert)))
         (ast-case #'E (%#call)
           ((%#call . _)
            (values ['%#if #'test k-continue #'E]
                    [k-block]))
           (_
            (let ((values e-continue e-block)
                  (create-block #'E [] bind (cons (cons #'test #f) assert)))
              (values ['%#if #'test k-continue e-continue]
                      [k-block e-block]))))))

      ;; pattern var bind -- macroblock
      ((%#let-values (((_) (%#ref _)) ...) _)
       (values body []))

      ;; binding block
      ((%#let-values (((id) expr) ...) body)
       (let* ((let-bind (map cons #'(id ...) #'(expr ...)))
              ((values continue block)
               (create-block #'body let-bind
                 (foldl cons bind let-bind)
                 assert)))
         (values continue [block])))

      ;; macroblock
      (_ (values body []))))

  (def (fold-blocks rest blocks)
    (match rest
      ([[name body bind assert] . rest]
       (let ((values body body-blocks)
             (basic-block body bind assert))
         (fold-blocks (foldl cons rest body-blocks)
           (cons [name continue: ['%#lambda (reverse (map car bind)) body] assert bind]
                 blocks))))
      ([] blocks)))

  (with ([name . body] clause)
    (ast-case body (%#lambda)
      ((%#lambda () body)
       (let ((values body body-blocks)
             (basic-block #'body [] []))
         (fold-blocks body-blocks
           (cons [name restart: ['%#lambda [] body] []]
                 blocks)))))))

(def (optimize-match-fold-basic-blocks blocks)
  (let ((block-table (make-hash-table-eq))
        (konts-rtab (make-hash-table-eq))
        (konts-ref-owner (make-hash-table-eq)))
    (def (record-finalized-block! block)
      (let (local-rtab (make-hash-table-eq))
        (apply-collect-runtime-refs (caddr block) table: local-rtab)
        (hash-for-each
          (lambda (sym cnt)
            (hash-update! konts-rtab sym (cut fx+ <> cnt) 0)
            (hash-put! konts-ref-owner sym block))
          local-rtab)))

    (for-each
      (lambda (block)
        (let (name (car block))
          (when name
            (hash-put! block-table (identifier-symbol name) block))))
      blocks)

    (let lp ((rest blocks) (done []))
      (match rest
        ([block . rest]
         (match block
           ([name restart: kont assert]
            (let* ((sym (and name (identifier-symbol name)))
                   (_ (when sym (hash-remove! block-table sym)))
                   (rc (if sym (hash-ref konts-rtab sym 0) 1)))
              (if (fxzero? rc)
                (lp rest done)
                (let ((assert
                       (if (and sym (fx= rc 1))
                         (optimize-match-assert-restart (hash-get konts-ref-owner sym) name)
                         assert)))
                  (ast-case kont (%#lambda)
                    ((%#lambda () body)
                     (let* ((body (optimize-match-block #'body assert [] block-table))
                            (block [name restart: ['%#lambda [] body] assert]))
                       (record-finalized-block! block)
                       (lp rest (cons block done)))))))))
           ([name continue: kont assert bind]
            (let* ((sym (identifier-symbol name))
                   (_ (hash-remove! block-table sym))
                   (rc (hash-ref konts-rtab sym 0)))
              (if (fxzero? rc)
                (lp rest done)
                (ast-case kont (%#lambda)
                  ((%#lambda (id ...) body)
                   (let* ((body (optimize-match-block #'body assert bind block-table))
                          (block [name continue: ['%#lambda #'(id ...) body] assert bind]))
                     (record-finalized-block! block)
                     (lp rest (cons block done))))))))))
        (else
         (foldl (lambda (block r)
                  (with ([name _ kont . _] block)
                    (cons (cons name kont) r)))
                [] done))))))

(def (ast-repr-equal? a b)
  (def (ref-call? stx)
    (ast-case stx (%#call %#ref)
      ((%#call (%#ref _) . _) #t)
      (_ #f)))

  (def (nonempty-simple-let? stx)
    (ast-case stx (%#let-values)
      ((%#let-values (((_) _) . _) _) #t)
      (_ #f)))

  (def (direct-tag stx)
    (and (stx-pair? stx)
         (let (h (stx-e (stx-car stx)))
           (case h
             ((%#if %#ref %#quote %#quote-syntax %#lambda) h)
             ((%#call) (and (ref-call? stx) '%#call))
             ((%#let-values) (and (nonempty-simple-let? stx) '%#let-values))
             (else #f)))))

  (def (call-may-lower-to-let? stx)
    (ast-case stx (%#call %#ref)
      ((%#call (%#ref rator) . _)
       (string-prefix? "##" (symbol->string (generate-runtime-binding-id #'rator))))
      (_ #t)))

  (def (list-equal? xs ys)
    (let lp ((xs xs) (ys ys))
      (cond
       ((and (null? xs) (null? ys)) #t)
       ((or (null? xs) (null? ys)) #f)
       ((equal-e? (car xs) (car ys) #f)
        (lp (cdr xs) (cdr ys)))
       (else #f))))

  (def (equal-e? a b bool-ctx?)
    (if (eq? a b)
      #t
      (let ((ta (direct-tag a))
            (tb (direct-tag b)))
        (cond
         ((and ta tb (not (eq? ta tb)))
          (if (or (and (eq? ta '%#call) (eq? tb '%#let-values) (call-may-lower-to-let? a))
                  (and (eq? tb '%#call) (eq? ta '%#let-values) (call-may-lower-to-let? b)))
            (with-compile-boolean-context/stk (current-compile-context-stack) bool-ctx?
              (equal? (apply-generate-runtime-repr a)
                      (apply-generate-runtime-repr b)))
            #f))
         ((and (eq? ta '%#ref) (eq? tb '%#ref))
          (ast-case a ()
            ((_ id1)
             (ast-case b ()
               ((_ id2)
                (eq? (generate-runtime-binding-id #'id1)
                     (generate-runtime-binding-id #'id2)))))))
         ((and (eq? ta '%#quote-syntax) (eq? tb '%#quote-syntax))
          (equal? a b))
         ((and (eq? ta '%#if) (eq? tb '%#if) (not bool-ctx?))
          (ast-case a ()
            ((_ t1 k1 e1)
             (ast-case b ()
               ((_ t2 k2 e2)
                (and (equal-e? #'t1 #'t2 #t)
                     (equal-e? #'k1 #'k2 #f)
                     (equal-e? #'e1 #'e2 #f)))))))
         ((and (eq? ta '%#call) (eq? tb '%#call))
          (ast-case a ()
            ((_ (_ r1) arg1 ...)
             (ast-case b ()
               ((_ (_ r2) arg2 ...)
                (and (eq? (generate-runtime-binding-id #'r1)
                          (generate-runtime-binding-id #'r2))
                     (list-equal? #'(arg1 ...) #'(arg2 ...))))))))
         (else
          (with-compile-boolean-context/stk (current-compile-context-stack) bool-ctx?
            (equal? (apply-generate-runtime-repr a)
                    (apply-generate-runtime-repr b))))))))

  (equal-e? a b #f))

(def (optimize-match-block body assert bind blocks)
  (defrules with-assert ()
    ((_ assert expr)
     (do-assert assert (lambda () expr))))

  (defrules with-bind ()
    ((_ bind expr)
     (do-bind bind (lambda () expr))))

  (defrules with-splice ()
    ((_ expr)
     (do-splice! (lambda () expr))))

  (def +absent+ (gensym 'absent))
  (def env-assert-ht (make-hash-table))
  (def env-bind-ht (make-hash-table))
  (def env-type-map (make-hash-table-eq))
  (def env-count-map (make-hash-table-eq))
  (def env-eqf-map (make-hash-table-eq))
  (def in-splice? #f)

  (def (make-eqf-neg-table sym)
    (case sym
      ((eq?) (make-hash-table-eq))
      ((eqv?) (make-hash-table-eqv))
      ((equal?) (make-hash-table))
      ((free-identifier=? stx-eq?) (make-hash-table-eq))
      (else (make-hash-table))))

  (def (undo-all! trail)
    (let lp ((rest trail))
      (match rest
        ([u . rest]
         (u)
         (lp rest))
        (else (void)))))

  (def (push-assert-sexpr! sexpr val trail)
    (let ((prev (hash-ref env-assert-ht sexpr +absent+)))
      (hash-put! env-assert-ht sexpr val)
      (cons (lambda ()
              (if (eq? prev +absent+)
                (hash-remove! env-assert-ht sexpr)
                (hash-put! env-assert-ht sexpr prev)))
            trail)))

  (def (push-type-entry! id t val trail)
    (let* ((key (identifier-symbol id))
           (prev (hash-ref env-type-map key [])))
      (hash-put! env-type-map key (cons [id t val] prev))
      (cons (lambda ()
              (if (null? prev)
                (hash-remove! env-type-map key)
                (hash-put! env-type-map key prev)))
            trail)))

  (def (push-count-entry! id sym count val trail)
    (let* ((key (identifier-symbol id))
           (prev (hash-ref env-count-map key [])))
      (hash-put! env-count-map key (cons [id sym count val] prev))
      (cons (lambda ()
              (if (null? prev)
                (hash-remove! env-count-map key)
                (hash-put! env-count-map key prev)))
            trail)))

  (def (find-eqf-slot entries id sym)
    (let lp ((rest entries))
      (match rest
        ([slot . rest]
         (if (and (eq? (vector-ref slot 1) sym)
                  (free-identifier=? (vector-ref slot 0) id))
           slot
           (lp rest)))
        (else #f))))

  (def (push-eqf-entry! id sym datum val trail)
    (let* ((key (identifier-symbol id))
           (entries (hash-ref env-eqf-map key []))
           (existing (find-eqf-slot entries id sym))
           (trail
            (if existing
              trail
              (let ((slot (vector id sym (box +absent+) (make-eqf-neg-table sym))))
                (hash-put! env-eqf-map key (cons slot entries))
                (set! existing slot)
                (cons (lambda ()
                        (if (null? entries)
                          (hash-remove! env-eqf-map key)
                          (hash-put! env-eqf-map key entries)))
                      trail)))))
      (if val
        (let* ((pos-box (vector-ref existing 2))
               (prev-pos (unbox pos-box)))
          (set-box! pos-box datum)
          (cons (lambda () (set-box! pos-box prev-pos)) trail))
        (let ((neg (vector-ref existing 3)))
          (case sym
            ((free-identifier=? stx-eq?)
             (let* ((dkey (stx-e datum))
                    (prev-bucket (hash-ref neg dkey [])))
               (hash-put! neg dkey (cons datum prev-bucket))
               (cons (lambda ()
                       (if (null? prev-bucket)
                         (hash-remove! neg dkey)
                         (hash-put! neg dkey prev-bucket)))
                     trail)))
            (else
             (if (hash-key? neg datum)
               trail
               (begin
                 (hash-put! neg datum #t)
                 (cons (lambda () (hash-remove! neg datum)) trail)))))))))

  (def (simple-quote-datum? d)
    (or (interned-symbol? d)
        (fixnum? d)
        (boolean? d)
        (char? d)
        (null? d)
        (string? d)))

  (def (fast-expr-key expr)
    (ast-case expr (%#call %#ref %#quote)
      ((%#ref id)
       (cons '%fref (generate-runtime-binding-id #'id)))
      ((%#call (%#ref rator) (%#ref arg))
       (vector '%fc1
               (generate-runtime-binding-id #'rator)
               (generate-runtime-binding-id #'arg)))
      ((%#call (%#ref rator) (%#ref arg) (%#quote datum))
       (let ((d (stx-e #'datum)))
         (if (simple-quote-datum? d)
           (vector '%fc2q
                   (generate-runtime-binding-id #'rator)
                   (generate-runtime-binding-id #'arg)
                   d)
           (apply-generate-runtime-repr expr))))
      ((%#call (%#ref rator) (%#quote datum) (%#ref arg))
       (let ((d (stx-e #'datum)))
         (if (simple-quote-datum? d)
           (vector '%fc2ql
                   (generate-runtime-binding-id #'rator)
                   d
                   (generate-runtime-binding-id #'arg))
           (apply-generate-runtime-repr expr))))
      (_ (apply-generate-runtime-repr expr))))

  (def (do-assert assert K)
    ;; Process assertions oldest-first; clear accumulated facts at any impure test
    ;; so impure match predicates never persist stale assertions across basic blocks.
    (if (pair? assert)
      (let ((ordered (reverse assert)))
        (let lp ((rest ordered) (trail []))
          (match rest
            ([a . rest]
             (with ([expr . val] a)
               (if (match-expr-pure? expr)
                 (let* ((sexpr (fast-expr-key expr))
                        (trail (push-assert-sexpr! sexpr val trail))
                        (trail (fold-assert-type! expr val trail)))
                   (lp rest trail))
                 (with-impure-barrier (lambda () (lp rest []))))))
            (else
             (let ((val (K)))
               (undo-all! trail)
               val)))))
      (K)))

  (def (pure-match-op? id)
    (let ((sym (identifier-symbol id)))
      (or (memq sym '(pair? ##pair? null? ##null? list? vector? ##vector?
                      box? ##box? u8vector? ##u8vector?
                      boolean? ##boolean? char? ##char? symbol? ##symbol?
                      keyword? ##keyword? string? ##string?
                      fixnum? ##fixnum? number? ##number?
                      false? true? eof-object? ##eof-object? void?
                      car ##car cdr ##cdr unbox ##unbox
                      vector-ref ##vector-ref vector-length ##vector-length
                      u8vector-ref ##u8vector-ref u8vector-length ##u8vector-length
                      string-ref ##string-ref string-length ##string-length
                      values-count ##values-ref ##values?
                      ##fx= fx= ##fx< fx< ##fx<= fx<= ##fx> fx> ##fx>= fx>=
                      ##fxzero? fxzero? =
                      ##eq? eq? ##eqv? eqv? ##equal? equal?
                      string=? ##string=? char=? ##char=? not ##not
                      gx#identifier? gx#syntax-e gx#stx-unwrap gx#syntax->list
                      gx#syntax-split-splice gx#syntax-quote?
                      gx#stx-pair? gx#stx-pair/null? gx#stx-null? gx#stx-list?
                      gx#stx-pair-e gx#stx-pair-car gx#stx-pair-cdr
                      gx#stx-vector? gx#stx-box? gx#stx-datum?
                      gx#stx-boolean? gx#stx-keyword? gx#stx-char?
                      gx#stx-number? gx#stx-fixnum? gx#stx-string?
                      gx#stx-symbol? gx#stx-false?
                      gx#stx-car gx#stx-cdr gx#stx-e gx#stx-length
                      gx#free-identifier=? gx#bound-identifier=?
                      gx#stx-eq? gx#stx-eqv? gx#stx-equal?
                      struct-instance? class-instance? direct-instance?
                      direct-struct-instance? direct-class-instance?
                      unchecked-slot-ref unchecked-field-ref
                      slot-ref ##structure-ref ##structure-type
                      ##structure-instance-of? ##structure-direct-instance-of?
                      object-type class-of))
          (and (predicate-type id) #t)
          (let ((t (optimizer-resolve-type sym)))
            (and (!procedure? t)
                 (let ((sig (!procedure-signature t)))
                   (and (!signature? sig)
                        (equal? (!signature-effect sig) '(pure)))))))))

  (def (match-expr-pure? expr)
    (ast-case expr (%#ref %#quote %#quote-syntax %#lambda %#case-lambda
                    %#call %#call-unchecked
                    %#struct-instance? %#struct-direct-instance?
                    %#struct-ref %#struct-direct-ref %#struct-unchecked-ref)
      ((%#ref _) #t)
      ((%#quote _) #t)
      ((%#quote-syntax _) #t)
      ((%#lambda _ _) #t)
      ((%#case-lambda . _) #t)
      ((%#struct-instance? _ obj) (match-expr-pure? #'obj))
      ((%#struct-direct-instance? _ obj) (match-expr-pure? #'obj))
      ((%#struct-ref _ _ obj) (match-expr-pure? #'obj))
      ((%#struct-direct-ref _ _ obj) (match-expr-pure? #'obj))
      ((%#struct-unchecked-ref _ _ obj) (match-expr-pure? #'obj))
      ((%#call (%#lambda (_) body) arg)
       (and (match-expr-pure? #'arg)
            (match-expr-pure? #'body)))
      ((%#call (%#ref op) arg ...)
       (and (pure-match-op? #'op)
            (andmap match-expr-pure? #'(arg ...))))
      ((%#call-unchecked (%#ref op) arg ...)
       (and (pure-match-op? #'op)
            (andmap match-expr-pure? #'(arg ...))))
      (_ #f)))

  ;; Subset of pure ops guaranteed not to raise type/bounds errors on arbitrary values.
  ;; Required before folding `(if test K K)` -> `K`.
  (def (total-match-op? id)
    (let ((sym (identifier-symbol id)))
      (or (memq sym '(pair? ##pair? null? ##null? list? vector? ##vector?
                      box? ##box? u8vector? ##u8vector?
                      boolean? ##boolean? char? ##char? symbol? ##symbol?
                      keyword? ##keyword? string? ##string?
                      fixnum? ##fixnum? number? ##number? procedure? ##procedure?
                      false? true? eof-object? ##eof-object? void?
                      ##values? ##eq? eq? ##eqv? eqv? ##equal? equal?
                      not ##not
                      gx#identifier? gx#syntax-quote?
                      gx#stx-pair? gx#stx-pair/null? gx#stx-null? gx#stx-list?
                      gx#stx-pair-e gx#stx-pair-car gx#stx-pair-cdr
                      gx#stx-vector? gx#stx-box? gx#stx-datum?
                      gx#stx-boolean? gx#stx-keyword? gx#stx-char?
                      gx#stx-number? gx#stx-fixnum? gx#stx-string?
                      gx#stx-symbol? gx#stx-false?
                      gx#stx-eq? gx#stx-eqv? gx#stx-equal?
                      struct-instance? class-instance? direct-instance?
                      direct-struct-instance? direct-class-instance?
                      ##structure-instance-of? ##structure-direct-instance-of?))
          (and (predicate-type id) #t))))

  (def (match-expr-total? expr)
    (ast-case expr (%#ref %#quote %#quote-syntax %#lambda %#case-lambda
                    %#call %#call-unchecked
                    %#struct-instance? %#struct-direct-instance?)
      ((%#ref _) #t)
      ((%#quote _) #t)
      ((%#quote-syntax _) #t)
      ((%#lambda _ _) #t)
      ((%#case-lambda . _) #t)
      ((%#struct-instance? _ obj) (match-expr-total? #'obj))
      ((%#struct-direct-instance? _ obj) (match-expr-total? #'obj))
      ((%#call (%#lambda (_) body) arg)
       (and (match-expr-total? #'arg)
            (match-expr-total? #'body)))
      ((%#call (%#ref op) arg ...)
       (and (total-match-op? #'op)
            (andmap match-expr-total? #'(arg ...))))
      ((%#call-unchecked (%#ref op) arg ...)
       (and (total-match-op? #'op)
            (andmap match-expr-total? #'(arg ...))))
      (_ #f)))

  (def (with-impure-barrier K)
    ;; Clear all 5 match-fact maps together (including env-type-map) so an
    ;; impure predicate never leaks stale facts and never triggers optimize-f
    ;; inlining of subsequent clauses without matching env-bind-ht CSE entries.
    (let ((saved-assert (hash->list env-assert-ht))
          (saved-bind   (hash->list env-bind-ht))
          (saved-type   (hash->list env-type-map))
          (saved-count  (hash->list env-count-map))
          (saved-eqf    (hash->list env-eqf-map)))
      (hash-clear! env-assert-ht)
      (hash-clear! env-bind-ht)
      (hash-clear! env-type-map)
      (hash-clear! env-count-map)
      (hash-clear! env-eqf-map)
      (let ((res (K)))
        (hash-clear! env-assert-ht)
        (hash-clear! env-bind-ht)
        (hash-clear! env-type-map)
        (hash-clear! env-count-map)
        (hash-clear! env-eqf-map)
        (for-each (lambda (p) (hash-put! env-assert-ht (car p) (cdr p))) saved-assert)
        (for-each (lambda (p) (hash-put! env-bind-ht (car p) (cdr p))) saved-bind)
        (for-each (lambda (p) (hash-put! env-type-map (car p) (cdr p))) saved-type)
        (for-each (lambda (p) (hash-put! env-count-map (car p) (cdr p))) saved-count)
        (for-each (lambda (p) (hash-put! env-eqf-map (car p) (cdr p))) saved-eqf)
        res)))

  (def (do-assert-with-sexpr expr sexpr val K)
    (if (match-expr-pure? expr)
      (let* ((trail (push-assert-sexpr! sexpr val []))
             (trail (fold-assert-type! expr val trail))
             (res (K)))
        (undo-all! trail)
        res)
      (with-impure-barrier K)))

  (def (predicate-type id)
    (let (sym (identifier-symbol id))
      (case sym
        ((pair? ##pair?) 'pair)
        ((null? ##null?) 'null)
        ((vector? ##vector?) 'vector)
        ((box? ##box?) 'box)
        ((gx#identifier?) 'identifier)
        ((gx#stx-pair?) 'stx-pair)
        ((gx#stx-null?) 'stx-null)
        ((gx#stx-vector?) 'stx-vector)
        ((gx#stx-box?) 'stx-box)
        ((gx#stx-datum?) 'stx-datum)
        (else
         (match (optimizer-resolve-type sym)
           ((!predicate t)
            (optimizer-resolve-class `(predicate-type ,id) t))
           (else #f))))))

  (def (fold-assert-type! expr val trail)
    (ast-case expr (%#call %#ref %#quote %#quote-syntax %#lambda)
      ((%#call (%#ref pred) (%#ref id))
       (cond
        ((predicate-type #'pred)
         => (lambda (t) (push-type-entry! #'id t val trail)))
        (else trail)))

      ((%#call (%#ref primop) target (%#quote datum))
       (case (identifier-symbol #'primop)
         ((##fx= fx=)
          (ast-case #'target (%#call %#ref)
            ((%#call (%#ref count) (%#ref id))
             (cond
              ((countf-symbol #'count)
               => (lambda (sym)
                    (let ((d (stx-e #'datum)))
                      (if (fixnum? d)
                        (push-count-entry! #'id sym d val trail)
                        trail))))
              (else trail)))
            (_ trail)))

         ((##eq? eq? ##eqv? eqv? ##equal? equal?
                 gx#free-identifier=? gx#stx-eq?)
          => (lambda (sym)
               (let (sym (eqf-symbol sym))
                 (ast-case #'target (%#ref)
                   ((%#ref id)
                    (push-eqf-entry! #'id sym (stx-e #'datum) val trail))
                   (_ trail)))))

         (else trail)))

      ((%#call (%#ref primop) (%#quote datum) target)
       (fold-assert-type! #'(%#call (%#ref primop) target (%#quote datum)) val trail))

      ((%#call (%#ref primop) (%#ref id) (%#quote-syntax qstx))
       (case (identifier-symbol #'primop)
         ((gx#free-identifier=? gx#stx-eq?)
          => (lambda (sym)
               (let (sym (eqf-symbol sym))
                 (push-eqf-entry! #'id sym #'qstx val trail))))
         (else trail)))

      ((%#call (%#ref primop) (%#quote-syntax qstx) (%#ref id))
       (fold-assert-type! #'(%#call (%#ref primop) (%#ref id) (%#quote-syntax qstx)) val trail))

      ((%#call (%#lambda (id) body) (%#ref xid))
       (fold-assert-type! (apply-expression-subst #'body id: #'id new-id: #'xid) val trail))

      (_ trail)))

  (def (countf-symbol id)
    (case (identifier-symbol id)
      ((##vector-length vector-length)
       'vector-length)
      ((values-count)
       'values-count)
      (else #f)))

  (def (eqf-symbol sym)
    (case sym
      ((##eq? eq?) 'eq?)
      ((##eqv? eqv?) 'eqv?)
      ((##equal? equal?) 'equal?)
      ((gx#free-identifier=?) 'free-identifier=?)
      ((gx#stx-eq?) 'stx-eq?)
      (else #f)))

  (def (eqf-symbol? sym)
    (case sym
      ((eq? eqv? equal? free-identifier=? stx-eq?)
       #t)
      (else #f)))

  (def (push-bind-entry! sexpr id trail)
    (let ((prev (hash-ref env-bind-ht sexpr +absent+)))
      (hash-put! env-bind-ht sexpr id)
      (cons (lambda ()
              (if (eq? prev +absent+)
                (hash-remove! env-bind-ht sexpr)
                (hash-put! env-bind-ht sexpr prev)))
            trail)))

  (def (do-bind bind K)
    (if (pair? bind)
      (let lp ((rest (reverse bind)) (trail []))
        (match rest
          ([b . rest]
           (with ([id . expr] b)
             (if (match-expr-pure? expr)
               (let ((sexpr (fast-expr-key expr)))
                 (lp rest (push-bind-entry! sexpr id trail)))
               (with-impure-barrier (lambda () (lp rest []))))))
          (else
           (let ((val (K)))
             (undo-all! trail)
             val))))
      (K)))

  (def (do-splice! K)
    (let (unwind in-splice?)
      (set! in-splice? #t)
      (let (val (K))
        (set! in-splice? unwind)
        val)))

  (def (optimize-e expr)
    (ast-case expr (%#if %#let-values %#letrec-values %#lambda %#call %#ref)
      ((%#if test K E)
       (let* ((test-sexpr (fast-expr-key #'test))
              (a (assert-e-with-sexpr #'test test-sexpr)))
         (case a
           ((#t)
            (optimize-e #'K))
           ((#f)
            (optimize-e #'E))
           (else
            (let ((total? (match-expr-total? #'test))
                  (K (do-assert-with-sexpr #'test test-sexpr #t (cut optimize-e #'K)))
                  (E (do-assert-with-sexpr #'test test-sexpr #f (cut optimize-f #'E))))
              (if (and total? (ast-repr-equal? K E))
                K
                ['%#if #'test K E]))))))

      ((%#call (%#ref rator) (%#ref id) ...)
       (cond
        ((lookup-block #'rator)
         => (lambda (block)
              (if (nonlinear-block? block)
                expr
                (optimize-e (inline-block block #'(id ...))))))
        (else
         expr)))

      ((%#let-values (((id) (%#ref xid)) ...) body)
       (let (body (optimize-e #'body))
         ['%#let-values #'(((id) (%#ref xid)) ...) body]))

      ((%#let-values (((id) expr) ...) body)
       (bind-e (map cons #'(id ...) #'(expr ...))
               #'body))

      ((%#letrec-values (((K) (%#lambda (id ...) expr)) bind ...) body)
       (with-splice
        (let (expr (optimize-e #'expr))
          ['%#letrec-values [[[#'K] ['%#lambda #'(id ...) expr]] #'(bind ...) ...] #'body])))

      (_ expr)))

  (def (optimize-t expr test (continue optimize-e))
    (with-assert [(cons test #t)]
      (continue expr)))

  (def (optimize-f expr (test #f))
    (with-assert (if test [(cons test #f)] [])
      (ast-case expr (%#call %#ref %#if %#let-values %#letrec-values %#lambda)
        ((%#call (%#ref rator) (%#ref id) ...)
         (cond
          ((lookup-block #'rator)
           => (lambda (block)
                (if (nonlinear-block? block)
                  expr
                  (let (inline (inline-block block #'(id ...)))
                    (ast-case inline (%#if)
                      ((%#if test K E)
                       ;; only inline conditionals if we can fuse the match tree
                       (case (assert-e #'test)
                         ((#t)
                          (if in-splice?
                            (optimize-f #'K)
                            (optimize-e #'K)))
                         ((#f)
                          (optimize-f #'E))
                         (else expr)))

                      (_ (optimize-f inline)))))))
          (else expr)))

        ((%#if test K E)
         (let* ((test-sexpr (fast-expr-key #'test))
                (a (assert-e-with-sexpr #'test test-sexpr)))
           (case a
             ((#t)
              (if in-splice?
                (optimize-f #'K)
                (optimize-e #'K)))
             ((#f)
              (optimize-f #'E))
             (else
              (let ((total? (match-expr-total? #'test))
                    (K (do-assert-with-sexpr #'test test-sexpr #t (cut optimize-f #'K)))
                    (E (do-assert-with-sexpr #'test test-sexpr #f (cut optimize-f #'E))))
                (if (and total? (ast-repr-equal? K E))
                  K
                  ['%#if #'test K E]))))))

        ((%#let-values (((id) (%#ref xid)) ...) body)
         (let (body (optimize-f #'body))
           ['%#let-values #'(((id) (%#ref xid)) ...) body]))

        ((%#let-values (((id) expr) ...) body)
         (bind-e (map cons #'(id ...) #'(expr ...))
                 #'body optimize-f))

        ((%#letrec-values (((K) (%#lambda (id ...) expr)) bind ...) body)
         (with-splice
          (let (expr (optimize-f #'expr))
            ['%#letrec-values [[[#'K] ['%#lambda #'(id ...) expr]] #'(bind ...) ...] #'body])))

        (_ expr))))

  (def (assert-e expr)
    (assert-e-with-sexpr expr (fast-expr-key expr)))

  (def (assert-e-with-sexpr expr sexpr)
    (let (hit (hash-ref env-assert-ht sexpr +absent+))
      (if (not (eq? hit +absent+))
        hit
        (let assert ((expr expr))
          (ast-case expr (%#call %#ref %#quote %#quote-syntax %#lambda)
            ((%#call (%#ref pred) (%#ref id))
             (cond
              ((predicate-type #'pred)
               => (lambda (t)
                    (assert-type #'id t)))
              (else #!void)))

            ((%#call (%#ref primop) target (%#quote datum))
             (case (identifier-symbol #'primop)
               ((##fx= fx=)
                (ast-case #'target (%#call %#ref)
                  ((%#call (%#ref count) (%#ref id))
                   (cond
                    ((countf-symbol #'count)
                     => (lambda (sym)
                          (let ((d (stx-e #'datum)))
                            (if (fixnum? d)
                              (assert-count #'id sym d)
                              #!void))))
                    (else #!void)))
                  (_ #!void)))

               ((##eq? eq? ##eqv? eqv? ##equal? equal?
                       gx#free-identifier=? gx#stx-eq?)
                => (lambda (sym)
                     (ast-case #'target (%#ref)
                       ((%#ref id)
                        (assert-eqf #'id (eqf-symbol sym) (stx-e #'datum)))
                       (_ #!void))))

               (else #!void)))

            ((%#call (%#ref primop) (%#quote datum) target)
             (assert #'(%#call (%#ref primop) target (%#quote datum))))

            ((%#call (%#ref primop) (%#ref id) (%#quote-syntax qstx))
             (case (identifier-symbol #'primop)
               ((gx#free-identifier=? gx#stx-eq?)
                => (lambda (sym)
                     (assert-eqf #'id (eqf-symbol sym) #'qstx)))
               (else #!void)))

            ((%#call (%#ref primop) (%#quote-syntax qstx) (%#ref id))
             (assert #'(%#call (%#ref primop) (%#ref id) (%#quote-syntax qstx))))

            ((%#call (%#lambda (id) body) (%#ref xid))
             (assert (apply-expression-subst #'body id: #'id new-id: #'xid)))

            (_ #!void))))))

  (def (assert-type id t)
    (let lp ((rest (hash-ref env-type-map (identifier-symbol id) [])))
      (match rest
        ([[xid xt val] . rest]
         (if (free-identifier=? id xid)
           (cond
            ((eq? t xt) val)
            (val
             (cond
              ((and (!class? t) (!class? xt))
               (cond
                ((!class-subclass? xt t) #t)
                ((!type-disjoint? xt t) #f)
                (else (lp rest))))
              ;; Preserve disjoint shape tests, but do not confuse ordinary
              ;; pair/vector tests with their possibly overlapping syntax tests.
              ((and (memq t '(pair null vector box))
                    (memq xt '(pair null vector box))) #f)
              ((and (memq t '(identifier stx-pair stx-null stx-vector stx-box))
                    (memq xt '(identifier stx-pair stx-null stx-vector stx-box))) #f)
              (else (lp rest))))
            (else
             ;; it's a negative type assertion; we cannot satisfy it
             ;; if it's an assertion for a supertype of ours
             (if (and (!class? t)
                      (!class? xt)
                      (!class-subclass? t xt))
                 #f
                 (lp rest))))
           (lp rest)))
        (else #!void))))

  (def (assert-count id sym count)
    (let lp ((rest (hash-ref env-count-map (identifier-symbol id) [])))
      (match rest
        ([[xid xsym xcount val] . rest]
         (if (and (eq? sym xsym) (free-identifier=? id xid))
           (cond
            (val (fx= count xcount))
            ((fx= count xcount) #f)
            (else (lp rest)))
           (lp rest)))
        (else #!void))))

  (def (assert-eqf id sym datum)
    (def (eqf sym)
      (case sym
        ((eq?) eq?)
        ((eqv?) eqv?)
        ((equal?) equal?)
        ((free-identifier=?) free-identifier=?)
        ((stx-eq?) stx-eq?)
        (else
         (raise-compile-error "Unexpected eqf symbol" body sym))))

    (let ((slot (find-eqf-slot (hash-ref env-eqf-map (identifier-symbol id) []) id sym)))
      (if (not slot)
        #!void
        (let ((pos (unbox (vector-ref slot 2))))
          (if (not (eq? pos +absent+))
            ((eqf sym) datum pos)
            (let ((neg (vector-ref slot 3)))
              (case sym
                ((free-identifier=? stx-eq?)
                 (let ((bucket (hash-get neg (stx-e datum))))
                   (if (and bucket (let ((=? (eqf sym)))
                                     (find (cut =? datum <>) bucket)))
                     #f
                     #!void)))
                (else
                 (if (hash-key? neg datum) #f #!void)))))))))

  (def (bind-e bind body (continue optimize-e))
    (let lp ((rest bind) (subst []) (locals []) (trail []) (saw-impure? #f))
      (match rest
        ([b . rest]
         (with ([id . expr] b)
           (if (and (not saw-impure?) (match-expr-pure? expr))
             (let* ((sexpr (fast-expr-key expr))
                    (hit (hash-ref env-bind-ht sexpr +absent+)))
               (if (not (eq? hit +absent+))
                 (lp rest (cons (cons id hit) subst) locals trail #f)
                 (lp rest subst (cons [[id] expr] locals)
                     (push-bind-entry! sexpr id trail) #f)))
             (lp rest subst (cons [[id] expr] locals) trail #t))))
        (else
         (let* ((body (if (null? subst) body (apply-expression-subst* body subst: subst)))
                (body (let ((res (if saw-impure?
                                   (with-impure-barrier (lambda () (continue body)))
                                   (continue body))))
                        (undo-all! trail)
                        res)))
           (if (null? locals)
             body
             ['%#let-values locals body]))))))

  (def (lookup-block id)
    (if (hash-table? blocks)
      (let (block (hash-get blocks (identifier-symbol id)))
        (and block (free-identifier=? (car block) id) block))
      (find (lambda (block) (free-identifier=? (car block) id)) blocks)))

  (def (inline-block block args)
    (let (kont (caddr block))
      (ast-case kont (%#lambda)
        ((%#lambda (id ...) body)
         (if (null? #'(id ...))
           #'body
           (let (subst (map cons #'(id ...) args))
             (apply-expression-subst* #'body subst: subst)))))))

  (def (nonlinear-block? block)
    (def (nonlinear-expr? expr)
      (ast-case expr (%#let-values %#letrec-values %#ref %#if)
        ((%#letrec-values . _) #t)
        ((%#let-values (((_) (%#ref _)) ...) body)
         (ast-case #'body (%#call)
           ((%#call . _) #f)
           (_ #t)))
        ((%#let-values _ body)
         (nonlinear-expr? #'body))
        ((%#if test K E)
         (or (nonlinear-expr? #'K)
             (nonlinear-expr? #'E)))
        (_ #f)))

    (let (kont (caddr block))
      (ast-case kont (%#lambda)
        ((%#lambda (id ...) body)
         (nonlinear-expr? #'body)))))

  (with-assert assert
    (with-bind bind
      (if (memq '@match:prefix (current-annotation-optimizer))
        (with-splice
         (optimize-e body))
        (optimize-e body)))))

(def (optimize-match-prune-blocks blocks konts)
  (def rtab (make-hash-table-eq))

  (for-each
    (lambda (block)
      (apply-collect-runtime-refs (caddr block) table: rtab))
    konts)

  (let lp ((rest blocks) (r []))
    (match rest
      ([block . rest]
       (match block
         ([name type kont . _]
          (if (hash-get rtab (identifier-symbol name))
            (begin
              (apply-collect-runtime-refs kont table: rtab)
              (lp rest (cons block r)))
            (lp rest r)))))
      (else
       (reverse r)))))

(def (optimize-match-fuse-restart-blocks blocks konts)
  (match blocks
    ([[name restart: kont _] . rest]
     (def rtab (make-hash-table-eq))

     (for-each
       (lambda (block)
         (apply-collect-runtime-refs (caddr block) table: rtab))
       konts)

     (if (fx= (hash-ref rtab (identifier-symbol name)) 1)
       (let* ((rblock
               (find (lambda (block) (apply-find-var-refs (caddr block) ids: [name]))
                     konts))
              (assert
               (optimize-match-assert-restart rblock name)))
         (cons [name restart: kont assert] rest))
       blocks))

    (else blocks)))

(def (optimize-match-assert-restart block name)
  (def (assert-restart expr assert)
    (ast-case expr (%#if %#call %#ref %#let-values %#letrec-values %#lambda)
      ((%#if test K E)
       (or (assert-restart #'K (cons (cons #'test #t) assert))
           (assert-restart #'E (cons (cons #'test #f) assert))))

      ((%#call (%#ref rator) . _)
       (and (free-identifier=? #'rator name)
            assert))

      ((%#let-values (((_) expr) ...) body)
       (assert-restart #'body
                       (if (andmap (lambda (e)
                                     (ast-case e (%#ref %#quote %#quote-syntax %#lambda)
                                       ((%#ref _) #t)
                                       ((%#quote _) #t)
                                       ((%#quote-syntax _) #t)
                                       ((%#lambda _ _) #t)
                                       (_ #f)))
                                   #'(expr ...))
                         assert
                         [])))

      ((%#let-values _ body)
       (assert-restart #'body []))

      ((%#letrec-values (((K) (%#lambda (id ...) expr)) bind ...) body)
       (assert-restart #'expr assert))

      (_ #f)))

  (match block
    ([_ _ kont assert . maybe-bind]
     (ast-case kont (%#lambda)
       ((%#lambda (id ...) body)
        (assert-restart #'body assert))))))

;;; optimize-syntax-case
(def (optimize-syntax-case stx)
  (ast-case stx (%#let-values)
    ((%#let-values (((E) fail)) body)
     (let lp ((body #'body) (clauses []))
       (ast-case body (%#let-values %#call %#ref)
         ((%#let-values (((clause) clause-lambda)) body)
          (lp #'body (cons (cons #'clause (compile-e #'clause-lambda)) clauses)))
         ((%#call (%#ref start) expr)
          (case (length clauses)
            ((0)
             (xform-wrap-source
              ['%#let-values [[[#'E] #'fail]]
               (compile-e body)]
              stx))
            ((1)
             (with ([[clause . clause-lambda]] clauses)
               (xform-wrap-source
                ['%#let-values [[[#'E] #'fail]]
                  ['%#let-values [[[clause] clause-lambda]]
                    (compile-e body)]]
                stx)))
            (else
             (optimize-syntax-case-body stx (compile-e #'expr) (cons #'E #'fail) clauses)))))))))

(def (optimize-syntax-case-body stx expr negation clauses)
  (def (normalize clauses)
    (with ([[id . kont] . rest] clauses)
      [[#f . kont] . rest]))

  (parameterize ((current-expander-context (make-local-context)))
    (let* ((id (generate-compiler-temporary '__stx))
           (id (core-quote-syntax id))
           (_ (core-bind-runtime! id))
           ((values clauses konts)
            (optimize-syntax-case-clauses clauses (car negation)))
           (clauses (map (cut optimize-syntax-case-closure <> <> id)
                         clauses
                         [(map car (cdr clauses)) ... (car negation)]))
           (clauses (normalize clauses))
           (negation (optimize-syntax-case-closure negation #f id))
           (body (optimize-match-body stx negation clauses konts)))
      (xform-wrap-source
       ['%#let-values [[[id] expr]] body]
       stx))))

(def (optimize-syntax-case-clauses clauses negation-id)
  ;; don't forget the fender, it is inside the continuation -- that's
  ;; the point where we lift arguments for dispatch

  (def (xform-e expr kont-id kont-box negation-id)
    (ast-case expr (%#if %#let-values %#letrec-values %#ref %#lambda %#call)
      ((%#if test K E)
       (let (K (xform-e #'K kont-id kont-box negation-id))
         ['%#if #'test K #'E]))

      ((%#let-values (((tgt tl) (%#call (%#ref split-splice) . args))) body)
       (runtime-identifier=? #'split-splice 'gx#syntax-split-splice)
       (let* ((id (generate-compiler-temporary '__splice))
              (id (core-quote-syntax id))
              (_ (core-bind-runtime! id))
              (body (xform-e #'body kont-id kont-box negation-id)))
         ['%#let-values [[[id] #'(%#call (%#ref gx#syntax-split-splice->vector) . args)]]
           ['%#let-values [[[#'tgt] ['%#call '(%#ref ##vector-ref) ['%#ref id] '(%#quote 0)]]
                           [[#'tl] ['%#call '(%#ref ##vector-ref) ['%#ref id] '(%#quote 1)]]]
              body]]))

      ((%#let-values bind body)
       (let (body (xform-e #'body kont-id kont-box negation-id))
         ['%#let-values #'bind body]))

      ((%#letrec-values (((id) lambda-expr)) body)
       (let (lambda-expr (xform-loop-e #'lambda-expr kont-id kont-box negation-id))
         ['%#letrec-values [[[#'id] lambda-expr]] #'body]))

      ((%#call (%#lambda (id ...) body) arg ...)
       (ast-case #'body (%#if %#call %#ref)
         ((%#if fender K (%#call (%#ref E) (%#ref xarg)))
          (free-identifier=? #'E negation-id)
          (let (kont #'(%#lambda (id ...) K))
            (set! (box kont-box) kont)
            (let* ((kont-args
                    (map (lambda (id) ['%#ref id]) #'(id ...)))
                   (body
                    ['%#if #'fender
                           ['%#call ['%#ref kont-id] kont-args ...]
                           #'(%#call (%#ref E) (%#ref xarg))]))
              (if (null? #'(id ...))
                body
                ['%#let-values (map (lambda (id arg) [[id] arg]) #'(id ...) #'(arg ...))
                               body]))))
         (_
          (let (kont #'(%#lambda (id ...) body))
            (set! (box kont-box) kont)
            ['%#call ['%#ref kont-id] #'(arg ...) ...]))))))

  (def (xform-loop-e expr kont-id kont-box negation-id)
    (ast-case expr (%#lambda %#if)
      ((%#lambda (id ...) (%#if test K E))
       (let (E (xform-e #'E kont-id kont-box negation-id))
         ['%#lambda #'(id ...) ['%#if #'test #'K E]]))))

  (def (clause-e clause-lambda kont-id rest)
    (def kont-box (box #f))

    (let (negation-id
          (match rest
            ([[clause-id . clause] . _] clause-id)
            (else negation-id)))
      (ast-case clause-lambda (%#lambda)
        ((%#lambda (id) body)
         (let (body (xform-e #'body kont-id kont-box negation-id))
           (values ['%#lambda #'(id) body]
                   (unbox kont-box)))))))

  (let lp ((rest clauses) (clauses []) (konts []))
    (match rest
      ([clause . rest]
       (with ([clause-id . clause-lambda] clause)
         (let* ((id (generate-compiler-temporary '__kont))
                (id (core-quote-syntax id))
                (_ (core-bind-runtime! id))
                ((values clause-lambda kont)
                 (clause-e clause-lambda id rest)))
           (lp rest
               (cons [clause-id . clause-lambda] clauses)
               (cons [id . kont] konts)))))
      (else
       (values (reverse clauses) (reverse konts))))))

(def (optimize-syntax-case-closure clause negation target)
  (def (closure-e expr)
    (ast-case expr (%#if %#let-values %#letrec-values %#ref %#lambda %#call)
      ((%#if test K E)
       ['%#if #'test (closure-e #'K) (closure-e #'E)])
      ((%#let-values bind body)
       ['%#let-values #'bind (closure-e #'body)])
      ((%#letrec-values (((id) lambda-expr)) body)
       ['%#letrec-values [[[#'id] (closure-e #'lambda-expr)]] #'body])
      ((%#lambda (id ...) body)
       ['%#lambda #'(id ...) (closure-e #'body)])
      ((%#call (%#ref rator) _)
       (free-identifier=? #'rator negation)
       ['%#call #'(%#ref rator)])
      ((%#call (%#ref rator) arg ...)
       expr)))

  (with ([id . kont] clause)
    (ast-case kont (%#lambda)
      ((%#lambda (obj) body)
       (let* ((body (apply-expression-subst #'body id: #'obj new-id: target))
              (body (if negation (closure-e body) body)))
         ;; we need to redeclare the type of the lambda, as it has lost the argument
         (optimizer-declare-type! (identifier-symbol id) (make-!lambda 0 #f) #t)
         (cons id ['%#lambda [] body]))))))

;;; apply-push-match-vars
(def (push-match-vars-let-values% self stx)
  (ast-case stx ()
    ((_ bind body)
     (let lp ((rest #'bind) (rebind []) (vars (@ self vars)))
       (match rest
         ([bind . rest]
          (ast-case bind (%#ref)
            (((id) (%#ref new-id))
             (lp rest rebind (cons bind vars)))
            (_ (lp rest (cons bind rebind) vars))))
         (else
          (let (sibling (struct-copy self))
            (set! (@ sibling vars) vars)
            (parameterize ((current-compile-method sibling))
              (if (null? rebind)
                (compile-e sibling #'body)
                (xform-wrap-source
                 ['%#let-values (reverse rebind) (compile-e sibling #'body)]
                 stx))))))))))

(def (push-match-vars-if% self stx)
  (ast-case stx ()
    ((_ test k e)
     (if (apply-find-var-refs #'test ids: (map caar (@ self vars)))
       (push-match-vars-stop self stx)
       (xform-wrap-source
        ['%#if #'test
               (compile-e self #'k)
               (compile-e self #'e)]
        stx)))))

(def (push-match-vars-call% self stx)
  (ast-case stx (%#ref)
    ((_ (%#ref rator) . _)
     (if (and (free-identifier=? #'rator (@ self K)) (pair? (@ self vars)))
       (xform-wrap-source
        ['%#let-values (reverse (@ self vars)) stx]
        stx)
       stx))))

(def (push-match-vars-stop self stx)
  (if (null? (@ self vars)) stx
      (xform-wrap-source
       ['%#let-values (reverse (@ self vars)) stx]
       stx)))
