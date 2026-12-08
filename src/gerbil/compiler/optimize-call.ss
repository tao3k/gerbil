;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        (only-in "../runtime/util"
                 __atomic-slot-load __atomic-slot-exchange! __memory-order-code)
        "base"
        "method"
        "compile"
        "optimize-base"
        "optimize-xform"
        "optimize-top")
(export #t)
(extern namespace: #f symbolic-table-ref __mop-method-epoch &raw-table-count &raw-table-table)

;; method to optimize direct procedure calls
(defcompile-method (apply-optimize-call) (::optimize-call ::basic-xform) ()
  final:
  (%#call optimize-call%)
  (%#if   optimize-if%))

;; method to verify the procedure declared return type
(defcompile-method (apply-check-return-type) (::check-return-type ::void) ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#begin-annotation apply-check-return-type-begin-annotation%)
  (%#module           apply-module%)
  (%#define-values    apply-define-values%)
  (%#define-syntax    apply-define-syntax%)
  (%#lambda                apply-body-lambda%)
  (%#case-lambda           apply-body-case-lambda%)
  (%#let-values       apply-body-let-values%)
  (%#letrec-values    apply-body-let-values%)
  (%#letrec*-values   apply-body-let-values%)
  (%#call             apply-operands)
  (%#if               apply-path-type-if%)
  (%#set!             apply-body-setq%))

;;; apply-optimize-call
(def (optimize-call-inline-lambda self stx rator rands)
  (ast-case stx (%#lambda)
    ((_ (%#lambda (arg ...) body) rand ...)
     (and (= (length #'(arg ...)) (length #'(rand ...)))
          (andmap (lambda (id) (not (mutable-binding? id)))
                  #'(arg ...))
          (andmap (lambda (rand)
                    (let ((re (compile-ast-e rand)))
                      (if (and (##pair? re)
                               (let ((rh (##car re)))
                                 (##eq? (if (##symbol? rh) rh (stx-e rh)) '%#ref)))
                        (stable-binding? (##car (compile-ast-e (##cdr re))))
                        #t)))
                  #'(rand ...)))
     (let loop ((rest-arg #'(arg ...))
                (rest-rand #'(rand ...))
                (bind [])
                (subst []))
       (match rest-arg
         ([arg-id . rest-arg]
          (match rest-rand
            ([rand . rest-rand]
             (ast-case rand (%#ref %#quote)
               ((%#quote datum)
                (loop rest-arg rest-rand
                      bind
                      (cons (cons arg-id rand) subst)))
               ((%#ref id)
                (loop rest-arg rest-rand
                      bind
                      (cons (cons arg-id rand) subst)))
               (_
                (loop rest-arg rest-rand
                      (cons [[arg-id] rand] bind)
                      subst))))
            (else
             (raise-compile-error "inline lambda arity mismatch" stx #'(arg ...) #'(rand ...)))))
         (else
          (let* ((body (if (null? subst)
                         #'body
                         (xform-wrap-source
                          (apply-inline-subst #'body subst: subst)
                          stx)))
                 (expr (xform-wrap-source
                        ['%#let-values bind body]
                        stx)))
            (apply-refine-type-info expr)
            (compile-e self expr))))))
    (_ #f)))

(def (optimize-call/frame self stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (tail (compile-ast-e* (##cdr e)))
         (rator (##car tail))
         (rands (##cdr tail))
         (re (compile-ast-e* rator))
         (rtag (and (##pair? re) (compile-ast-head-e (##car re)))))
    (cond
     ((##eq? rtag '%#ref)
      (let* ((rator-id-stx (##car (compile-ast-e* (##cdr re))))
             (rator-id (identifier-symbol/stk rator-id-stx stk))
             (rator-type (optimizer-resolve-type/stk rator-id stk)))
        (cond
         ((special-procedure-optimizer-lookup rator-id)
          => (lambda (optimize)
               (optimize self stx)))
         ((or (not rator-type)
              (!nullable-type? rator-type)
              (eq? (!type-id rator-type) 't))
          (xform-operands/frame self stx e frame))
         ((!procedure? rator-type)
          (verbose "optimize-call " rator-id  " => " rator-type " " (!type-id rator-type))
          (let* ((rands-list (if (or (##pair? rands) (##null? rands)) rands (compile-ast-e* rands)))
                 (optimized (procedure-optimize-call/direct rator-type self stx rands-list))
                 (oe (compile-ast-e* optimized)))
            (if (and (##pair? oe)
                     (##eq? (compile-ast-head-e (##car oe)) '%#call))
              (let* ((otail (compile-ast-e* (##cdr oe)))
                     (orator (and (##pair? otail) (##car otail)))
                     (ore (and orator (compile-ast-e* orator))))
                (if (and (##pair? ore)
                         (##eq? (compile-ast-head-e (##car ore)) '%#ref))
                  (let* ((opt-rator-stx (##car (compile-ast-e* (##cdr ore))))
                         (optimized-rator-id (if (##eq? opt-rator-stx rator-id-stx)
                                               rator-id
                                               (identifier-symbol/stk opt-rator-stx stk)))
                         (opt-rator-type (or (optimizer-lookup-type/stk optimized-rator-id stk)
                                             rator-type)))
                    (if (or
                         ;; may be unsafe or unnecessary to %#call-unchecked
                         (!primitive? opt-rator-type)
                         ;; definitely unsafe, can't #%call-unchecked
                         (memq optimized-rator-id checked-primitives)
                         ;; in the current module, no need for %#call-unchecked
                         ;; because of module block semantics
                         (and (!procedure? opt-rator-type)
                              (let ((orig (!procedure-origin opt-rator-type)))
                                (and orig
                                     (eq? orig
                                          (if (and frame (##fx>= (##vector-length frame) 7))
                                            (##vector-ref frame 6)
                                            (let ((c (current-expander-context)))
                                              (and c (expander-context-id c)))))))))
                      optimized
                      ;; %#call-unchecked to known procedure
                      (let ((oargs (##cdr otail)))
                        (xform-wrap-source
                         (cons* '%#call-unchecked
                                orator
                                (if (or (##pair? oargs) (##null? oargs)) oargs (compile-ast-e* oargs)))
                         stx))))
                  optimized))
              optimized)))
         ((and (!class? rator-type) (eq? (&!type-id rator-type) 'procedure))
          ;; known to be procedure, %#call-unchecked
          (xform-wrap-source
           (cons* '%#call-unchecked
                  rator
                  (compile-e-map/frame self rands frame))
           stx))
         (else
          (raise-compile-error "illegal application; not a procedure" stx rator-type)))))
     ((and (##eq? rtag '%#lambda)
           (optimize-call-inline-lambda self stx rator rands))
      => identity)
     (else
      (let ((rator-type (basic-expression-type-eval/stk rator #f stk)))
        (cond
         ((and rator-type
               (eq? (!type-id rator-type) 'procedure)
               (not (!primitive? rator-type))
               (not (and (!procedure? rator-type)
                         (let ((orig (!procedure-origin rator-type)))
                           (and orig
                                (eq? orig
                                     (if (and frame (##fx>= (##vector-length frame) 7))
                                       (##vector-ref frame 6)
                                       (let ((c (current-expander-context)))
                                         (and c (expander-context-id c))))))))))
          ;; known to be procedure, %#call-unchecked
          (xform-wrap-source
           (cons* '%#call-unchecked
                  (compile-e-fast self rator frame)
                  (compile-e-map/frame self rands frame))
           stx))
         ((or (not rator-type) (!nullable-type? rator-type)
              (memq (!type-id rator-type) '(t procedure)))
          (xform-operands/frame self stx e frame))
         (else
          (raise-compile-error "illegal application; not a procedure" stx rator-type))))))))

(def (optimize-call% self stx)
  (optimize-call/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (optimize-special-cast self stx)
  (ast-case stx (%#ref)
    ((_ _ (%#ref descriptor) object)
     (let* ((descriptor-id (identifier-symbol #'descriptor))
            (descriptor-type (optimizer-resolve-type descriptor-id))
            (object-type (apply-basic-expression-type #'object)))
       (cond
        ((or (not descriptor-type)
             (!nullable-type? descriptor-type)
             (and (!class? descriptor-type)
                  (memq (!type-id descriptor-type) '(t::t t interface-descriptor::t))))
         (xform-call% self stx))
        ((not (!interface? descriptor-type))
         (raise-compile-error "illegal cast; not an interface type" stx descriptor-type))
         ((and object-type
               (!type-subtype? object-type
                 (optimizer-resolve-class stx (!type-id descriptor-type))))
         ;; eliminate the cast
         (compile-e self #'object))
        (else
         (xform-wrap-source
          ['%#call-unchecked
           '(%#ref cast)
           #'(%#ref descriptor)
           (compile-e self #'object)]
          stx)))))
    ((_ _ descriptor object)
     (xform-wrap-source
      ['%#call-unchecked
       '(%#ref cast)
       (compile-e self #'descriptor)
       (compile-e self #'object)]
      stx))
    (_
     (raise-compile-error "illegal cast; arity mismatch" stx))))

(def special-procedure-optimizers
  (let ((ht (make-hash-table-symbolic)))
    (hash-put! ht 'cast optimize-special-cast)
    ht))
(def special-procedure-optimizers-raw
  (compile-unwrap-symtab special-procedure-optimizers))

;; Pigeonhole-proven 1-entry direct lookup for `special-procedure-optimizers-raw`.
;; Checks exact live count == 1, unchanged backing vector, and live witness slot
;; for `'cast`, reading the live value slot and falling back to
;; `symbolic-table-ref` on any mutation to the key set.
(def +special-proc-opt-vec+ (&raw-table-table special-procedure-optimizers-raw))
(def +special-proc-cast-slot+ (compile-symtab-find-slot special-procedure-optimizers-raw 'cast))

(def (special-procedure-optimizer-lookup sym)
  (declare (not safe))
  (let ((tab special-procedure-optimizers-raw)
        (vec +special-proc-opt-vec+))
    (if (and (##fx= (&raw-table-count tab) 1)
             (##eq? (&raw-table-table tab) vec)
             +special-proc-cast-slot+
             (##eq? (##vector-ref vec +special-proc-cast-slot+) 'cast))
      (and (##eq? sym 'cast)
           (##vector-ref vec (##fx+ +special-proc-cast-slot+ 1)))
      (symbolic-table-ref tab sym #f))))

;; Linearizable epoch-validated exact-type dispatch for `!procedure` `optimize-call`
;; and `check-arguments`: checks `ep1 == ep2` around verifying all 11
;; built-in `!procedure` classes so any concurrent `bind-method!` override or
;; custom subclass cleanly falls back to full MOP dispatch.
(def +optimize-call-dispatch-cell+ (##vector (cons -1 #f)))

(def (verify-optimize-call-dispatch!)
  (let* ((ep1 (__mop-method-epoch))
         (ok? (and (eq? (find-method !procedure::t #f 'optimize-call) !procedure::optimize-call)
                   (eq? (find-method !lambda::t #f 'optimize-call) !lambda::optimize-call)
                   (eq? (find-method !primitive-lambda::t #f 'optimize-call) !lambda::optimize-call)
                   (eq? (find-method !case-lambda::t #f 'optimize-call) !case-lambda::optimize-call)
                   (eq? (find-method !primitive-case-lambda::t #f 'optimize-call) !case-lambda::optimize-call)
                   (eq? (find-method !primitive-predicate::t #f 'optimize-call) !primitive-predicate::optimize-call)
                   (eq? (find-method !predicate::t #f 'optimize-call) !predicate::optimize-call)
                   (eq? (find-method !constructor::t #f 'optimize-call) !constructor::optimize-call)
                   (eq? (find-method !accessor::t #f 'optimize-call) !accessor::optimize-call)
                   (eq? (find-method !mutator::t #f 'optimize-call) !mutator::optimize-call)
                   (eq? (find-method !kw-lambda::t #f 'optimize-call) !kw-lambda::optimize-call)
                   (eq? (find-method !kw-lambda-primary::t #f 'optimize-call) !kw-lambda-primary::optimize-call)
                   (eq? (find-method !procedure::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !lambda::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !primitive-lambda::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !case-lambda::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !primitive-case-lambda::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !primitive-predicate::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !predicate::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !constructor::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !accessor::t #f 'check-arguments) !accessor::check-arguments)
                   (eq? (find-method !mutator::t #f 'check-arguments) !mutator::check-arguments)
                   (eq? (find-method !kw-lambda::t #f 'check-arguments) !procedure::check-arguments)
                   (eq? (find-method !kw-lambda-primary::t #f 'check-arguments) !procedure::check-arguments)))
         (ep2 (__mop-method-epoch)))
    (if (##fx= ep1 ep2)
      (begin
        (__atomic-slot-exchange! +optimize-call-dispatch-cell+ 0 (cons ep1 ok?) (__memory-order-code release))
        ok?)
      #f)))

(def (optimize-call-dispatch-fast?)
  (let ((cell (__atomic-slot-load +optimize-call-dispatch-cell+ 0 (__memory-order-code acquire)))
        (ep (__mop-method-epoch)))
    (if (##fx= (##car cell) ep)
      (##cdr cell)
      (verify-optimize-call-dispatch!))))

(def (procedure-optimize-call/direct rator-type ctx stx args)
  (if (optimize-call-dispatch-fast?)
    (let ((t (##structure-type rator-type)))
      (cond
       ((or (##eq? t !lambda::t) (##eq? t !primitive-lambda::t))
        (!lambda::optimize-call rator-type ctx stx args))
       ((or (##eq? t !case-lambda::t) (##eq? t !primitive-case-lambda::t))
        (!case-lambda::optimize-call rator-type ctx stx args))
       ((##eq? t !primitive-predicate::t)
        (!primitive-predicate::optimize-call rator-type ctx stx args))
       ((##eq? t !predicate::t)
        (!predicate::optimize-call rator-type ctx stx args))
       ((##eq? t !accessor::t)
        (!accessor::optimize-call rator-type ctx stx args))
       ((##eq? t !mutator::t)
        (!mutator::optimize-call rator-type ctx stx args))
       ((##eq? t !constructor::t)
        (!constructor::optimize-call rator-type ctx stx args))
       ((##eq? t !kw-lambda::t)
        (!kw-lambda::optimize-call rator-type ctx stx args))
       ((##eq? t !kw-lambda-primary::t)
        (!kw-lambda-primary::optimize-call rator-type ctx stx args))
       ((##eq? t !procedure::t)
        (!procedure::optimize-call rator-type ctx stx args))
       (else
        {rator-type.optimize-call ctx stx args})))
    {rator-type.optimize-call ctx stx args}))

(def (procedure-check-arguments/direct self ctx stx args)
  (if (optimize-call-dispatch-fast?)
    (let ((t (##structure-type self)))
      (cond
       ((or (##eq? t !lambda::t)
            (##eq? t !primitive-lambda::t)
            (##eq? t !case-lambda::t)
            (##eq? t !primitive-case-lambda::t)
            (##eq? t !primitive-predicate::t)
            (##eq? t !predicate::t)
            (##eq? t !constructor::t)
            (##eq? t !kw-lambda::t)
            (##eq? t !kw-lambda-primary::t)
            (##eq? t !procedure::t))
        (!procedure::check-arguments self ctx stx args))
       ((##eq? t !accessor::t)
        (!accessor::check-arguments self ctx stx args))
       ((##eq? t !mutator::t)
        (!mutator::check-arguments self ctx stx args))
       (else
        {self.check-arguments ctx stx args})))
    {self.check-arguments ctx stx args}))

(defmethod {optimize-call !procedure}
  (lambda (self ctx stx args)
    (let* ((frame (current-compile-pass-frame))
           (stk (and frame (##vector-ref frame 4))))
      (if (procedure-check-arguments/direct self ctx stx args)
        (using (signature self.signature :- !signature)
          (cond
           ((and signature signature.unchecked)
            => (lambda (unchecked)
                 (if (symbol-in-local-scope?/stk unchecked stk)
                   (xform-wrap-apply
                    (cons* '%#call ['%#ref unchecked] (compile-e-map/frame ctx args frame))
                    stx ctx)
                   (xform-operands/frame ctx stx (compile-ast-e* stx) frame))))
           (else
            (xform-operands/frame ctx stx (compile-ast-e* stx) frame))))
        (xform-operands/frame ctx stx (compile-ast-e* stx) frame)))))

(defmethod {check-arguments !procedure}
  (lambda (self ctx stx args)
    (alet* ((signature self.signature)
            (argument-types (!signature-arguments signature)))
      (let (argument-types
             (map-type-expressions (lambda (t) (and t (optimizer-resolve-type-expression stx t)))
                  argument-types))
        (let loop ((rest-args args) (rest-types argument-types) (result #t))
          (match rest-args
            ([arg . rest-args]
             (match rest-types
               ([type . rest-types]
                (loop rest-args rest-types
                      (and (check-expression-type! stx arg type)
                           result)))
               ([] (raise-compile-error "signature arity mismatch" stx argument-types))
               (tail-type
                (and (check-expression-type! stx arg tail-type)
                     (andmap (cut check-expression-type! stx <> tail-type) rest-args)
                     result))))
            (else
             (if (pair? rest-types)
               (raise-compile-error "signature arity mismatch" stx argument-types)
               result))))))))

(def (predicate-classify-expr object orig-expr klass)
  (let* ((obj-type (apply-basic-expression-type object))
         (same? (eq? object orig-expr))
         (orig-type #f)
         (orig-computed? same?))
    (def (get-orig-type)
      (unless orig-computed?
        (set! orig-type (apply-basic-expression-type orig-expr))
        (set! orig-computed? #t))
      orig-type)
    (cond
     ((and obj-type (!type-subtype? obj-type klass)) 'instance)
     ((and (not same?)
           (let ((ot (get-orig-type)))
             (and ot (!type-subtype? ot klass))))
      'instance)
     ((incompatible-type-from-expr-type? obj-type klass) 'incompatible)
     ((and (not same?)
           (incompatible-type-from-expr-type? (get-orig-type) klass))
      'incompatible)
     (else #f))))

(defmethod {optimize-call !primitive-predicate}
  (lambda (self ctx stx args)
    (let ((ae (compile-ast-e* args)))
      (if (and (##pair? ae) (##null? (compile-ast-e* (##cdr ae))))
        (let* ((expr (##car ae))
               (frame (current-compile-pass-frame))
               (stk (and frame (##vector-ref frame 4)))
               (klass (optimizer-resolve-class/stk stx self.id stk))
               (object (compile-e-fast ctx expr frame))
               (cls (predicate-classify-expr object expr klass)))
          (cond
           ((eq? cls 'instance)
            (xform-wrap-source
             (if (expression-no-side-effects? object)
               ['%#quote #t]
               ['%#begin object '(%#quote #t)])
             stx))
           ((eq? cls 'incompatible)
            (xform-wrap-source
             (if (expression-no-side-effects? object)
               ['%#quote #f]
               ['%#begin object '(%#quote #f)])
             stx))
           ((##eq? object expr)
            ;; Structural sharing when operand is unchanged.
            stx)
           (else
            ;; Reuse already-optimized `object` to avoid O(2^N) nested re-traversal.
            (let* ((se (compile-ast-e* stx))
                   (rator (##car (compile-ast-e* (##cdr se)))))
              (xform-wrap-source ['%#call rator object] stx)))))
        (raise-compile-error "illegal predicate application; arity mismatch" stx args)))))

(defmethod {optimize-call !predicate}
  (lambda (self ctx stx args)
    (ast-case args ()
      ((expr)
       (let* ((klass (optimizer-resolve-class stx self.id))
              (object (compile-e ctx #'expr))
              (cls (predicate-classify-expr object #'expr klass)))
         (using (klass :- !class)
           (cond
            ((eq? cls 'instance)
             (xform-wrap-source
              (if (expression-no-side-effects? object)
                ['%#quote #t]
                ['%#begin object '(%#quote #t)])
              stx))
            ((eq? cls 'incompatible)
             (xform-wrap-source
              (if (expression-no-side-effects? object)
                ['%#quote #f]
                ['%#begin object '(%#quote #f)])
              stx))
            (klass.final?
             (xform-wrap-source
              ['%#struct-direct-instance? ['%#quote klass.id] object]
              stx))
            (klass.struct?
             (xform-wrap-source
              ['%#struct-instance? ['%#quote klass.id] object]
              stx))
            (else ;; generic class instance check
             (xform-wrap-source
              ['%#call ['%#ref 'class-instance?] ['%#ref self.id] object]
              stx)))))))))

(def (expression-no-side-effects? stx)
  ;; Only return #t when evaluation is provably total (cannot raise) AND side-effect-free.
  ;; Partial pure ops (fxquotient, fx+, car, checked accessors) and constructors with
  ;; custom :init!/metaclass/dynamic keywords MUST NOT be discarded.
  (ast-case stx (%#quote %#quote-syntax %#ref %#lambda %#case-lambda %#call
                 %#struct-instance? %#struct-direct-instance?)
    ((%#quote _) #t)
    ((%#quote-syntax _) #t)
    ((%#ref _) #t)
    ((%#lambda . _) #t)
    ((%#case-lambda . _) #t)
    ((%#struct-instance? _ obj) (expression-no-side-effects? #'obj))
    ((%#struct-direct-instance? _ obj) (expression-no-side-effects? #'obj))
    ((%#call (%#ref rator) rand ...)
     (let* ((sym (identifier-symbol #'rator))
            (rator-type (optimizer-resolve-type sym))
            (args #'(rand ...)))
       (and (andmap expression-no-side-effects? args)
            (cond
             ((or (!predicate? rator-type) (!primitive-predicate? rator-type))
              (fx= (length args) 1))
             ((!constructor? rator-type)
              (alet (klass (optimizer-lookup-class (!type-id rator-type)))
                (and (!class-struct? klass)
                     (not (!class-constructor klass))
                     (not (!class-metaclass klass))
                     (fx= (length args) (length (!class-fields klass))))))
             ((memq sym '(cons ##cons list vector ##vector box ##box values ##values
                          not ##not eq? ##eq? eqv? ##eqv?
                          pair? ##pair? null? ##null? boolean? ##boolean?
                          symbol? ##symbol? keyword? ##keyword? char? ##char?
                          string? ##string? fixnum? ##fixnum? flonum? ##flonum?
                          number? ##number? vector? ##vector? u8vector? ##u8vector?
                          box? ##box? procedure? ##procedure? eof-object? ##eof-object?
                          void? false? true? object? class-type?))
              (case sym
                ((cons ##cons eq? ##eq? eqv? ##eqv?) (fx= (length args) 2))
                ((list vector ##vector values ##values) #t)
                (else (fx= (length args) 1))))
             (else #f)))))
    (_ #f)))

(def (expression-type? stx klass)
  (let (expr-type (apply-basic-expression-type stx))
    (and expr-type (!type-subtype? expr-type klass))))

(def (incompatible-type-from-expr-type? expr-type type)
  (cond
   ((or (not type)
        (eq? (!type-id type) 't)
        (eq? (!type-id type) 'false)
        (not expr-type)
        (eq? 't (!type-id expr-type))
        (!abort? expr-type)
        (!type-subtype? expr-type type)
        (!nullable-type? expr-type)
        (!nullable-type? type)
        (!interface-instance? type)
        (!type-subtype? type expr-type))
    #f)
   (else
    (!type-disjoint? expr-type type))))

(def (incompatible-type? expr type)
  (cond
   ((not type)
    ;; forced contract check
    #f)

   ((eq? (!type-id type) 't)
    #f)					; happy!

   ;; #f needs to be special cased as it is the bottom object
   ((eq? (!type-id type) 'false)
    #f)

   (else
    (incompatible-type-from-expr-type? (apply-basic-expression-type expr) type))))

(def (check-expression-type! stx expr type)
  (cond
   ((not type)
    ;; forced contract check
    #f)

   ((eq? (!type-id type) 't))           ; happy!

   (else
    (let (expr-type (apply-basic-expression-type expr))
      (cond
       ((not expr-type)
        ;; no type information, let the runtime contract check it
        #f)
       ((eq? 't (!type-id expr-type))
        ;; unspecific type, let the runtime contract check it
        #f)

       ((!abort? expr-type)) ; runtime error, type is satisfied because there is no value

       ((!type-subtype? expr-type type)) ; happy!
       ((or (!nullable-type? expr-type) (!nullable-type? type)) #f)

       ;; fuzzy rules for types that might be compatible and should be checked
       ;; at runtime -- we have incomplete type info in general, and runtime
       ;; contract checks, so we should not fail to compile when the type
       ;; is not definitely wrong.
       ((!interface-instance? type)
        ;; let the runtime contract cast it
        #f)

       ((!type-subtype? type expr-type)
        ;; wider type than what we have; let the runtime contract check it
        ;; most notable this catches unspecific object instances, which are
        ;; abundant.
        #f)

       ((!type-disjoint? expr-type type)
        (raise-compile-error "signature type mismatch" stx expr expr-type type))
       ;; Possibly overlapping types still require checked dispatch.
       (else #f))))))

(defmethod {optimize-call !constructor}
  (lambda (self ctx stx args)
    (let* ((klass (optimizer-resolve-class stx self.id))
           (fields (length (!class-fields klass)))
           (args (map (cut compile-e ctx <>) args))
           (inline-make-object
            ['%#begin-annotation ['@type self.id]
                                 ['%#call ['%#ref '##structure]
                                          ['%#ref self.id]
                                          (make-list fields '(%#quote #f))
                                          ...]]))
      (using (klass :- !class)
        (cond
         (klass.constructor
          => (lambda (ctor)
               (let (($obj (generate-compiler-temporary '__obj))
                     (ctor-impl (!class-lookup-method klass ctor)))
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  (if ctor-impl
                                    (xform-wrap-apply
                                     ['%#call ['%#ref ctor-impl] ['%#ref $obj] args ...]
                                     stx ctx)
                                    (let ($ctor (generate-compiler-temporary '__constructor))
                                      ['%#let-values [[[$ctor]
                                                       ['%#call ['%#ref 'find-method] ['%#ref self.id] ['%#ref $obj] ['%#quote ctor]]]]
                                                     ['%#if ['%#ref $ctor]
                                                            ['%#call ['%#ref $ctor] ['%#ref $obj] args ...]
                                                            ['%#call ['%#ref 'error] ['%#quote "missing constructor method implementation"] ['%#quote 'class:] ['%#ref self.id] ['%#quote 'method:] ['%#quote ctor]]]]))
                                  ['%#ref $obj]]]
                  stx))))
         (klass.metaclass
          => (lambda (metaclass)
               (let* (($obj (generate-compiler-temporary '__obj))
                      (metakons
                       (!class-lookup-method (optimizer-resolve-class stx metaclass)
                                             'instance-init!)))
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  (if metakons
                                    (xform-wrap-apply
                                     ['%#call ['%#ref metakons] ['%#ref self.id] ['%#ref $obj] args ...]
                                     stx ctx)
                                    ['%#call ['%#ref 'call-method] ['%#ref self.id] ['%#quote 'instance-init!] ['%#ref $obj] args ...])
                                  ['%#ref $obj]]]
                  stx))))
         (klass.struct?
          (if (fx= (length args) fields)
            (xform-wrap-source
             ['%#begin-annotation ['@type self.id]
                                  ['%#call ['%#ref '##structure]
                                           ['%#ref self.id]
                                           args ...]]
             stx)
            (raise-compile-error "illegal struct constructor application; arity mismatch"
                                 stx self.id klass.fields)))
         (else
          (let ($obj (generate-compiler-temporary '__obj))
            (let lp ((rest args) (initializers []))
              (ast-case rest (%#quote)
                (((%#quote kw) expr . rest)
                 (stx-keyword? #'kw)
                 (let* ((slot (keyword->symbol (stx-e #'kw)))
                        (off  (!class-slot->field-offset klass slot)))
                   (if off
                     (lp #'rest (cons (cons off #'expr) initializers))
                     (raise-compile-error "unknown slot" stx self.id slot))))
                (()
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  (foldl (lambda (i r)
                                           (cons ['%#struct-unchecked-set!
                                                  ['%#ref self.id]
                                                  ['%#quote (car i)]
                                                  ['%#ref $obj]
                                                  (cdr i)]
                                                 r))
                                         [] initializers)
                                  ...
                                  ['%#ref $obj]]]
                  stx))
                (_
                 ;; not canonical static keyword -> value initialization list
                 ;; redirect to class-instance-init!
                 (xform-wrap-source
                  ['%#let-values [[[$obj] inline-make-object]]
                                 ['%#begin
                                  ['%#call ['%#ref 'class-instance-init!]
                                           ['%#ref $obj]
                                           args ...]
                                  ['%#ref $obj]]]
                  stx)))))))))))

(defmethod {check-arguments !accessor}
  (lambda (self ctx stx args)
    (if self.checked?
      (!procedure::check-arguments self ctx stx args)
      #t)))

(defmethod {optimize-call !accessor}
  (lambda (self ctx stx args)
    (let (arguments-ok? (procedure-check-arguments/direct self ctx stx args))
      (ast-case args ()
        ((object)
         (let* ((klass (optimizer-resolve-class stx self.id))
                (field (!class-slot->field-offset klass self.slot))
                (object (compile-e ctx #'object)))
           (using (klass :- !class)
             (cond
              (klass.final?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-ref
                   '%#struct-direct-ref)
                 ['%#ref self.id]
                 ['%#quote field]
                 object]
                stx))
              (klass.struct?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-ref
                   '%#struct-ref)
                 ['%#ref self.id]
                 ['%#quote field]
                 object]
                stx))
              ((!class-slot-find-struct klass self.slot)
               => (lambda (struct-klass)
                    (xform-wrap-source
                     (if (or arguments-ok? (not self.checked?))
                       ['%#struct-unchecked-ref
                        ['%#ref self.id]
                        ['%#quote field]
                        object]
                       (let ($obj (make-symbol (gensym '__obj)))
                         ['%#let-values [[[$obj] object]]
                                        ['%#if ['%#call ['%#ref 'class-instance?]
                                                        ['%#ref self.id]
                                                        ['%#ref $obj]]
                                               ['%#struct-unchecked-ref
                                                ['%#ref self.id]
                                                ['%#quote field]
                                                ['%#ref $obj]]
                                               ['%#call ['%#ref 'class-slot-ref]
                                                        ['%#ref self.id]
                                                        ['%#ref $obj]
                                                        ['%#quote self.slot]]]]))
                     stx)))
              (self.checked?
               (xform-wrap-source
                (let ($obj (generate-compiler-temporary '__obj))
                  ['%#let-values [[[$obj] object]]
                                 ['%#if ['%#struct-direct-instance?
                                         ['%#quote klass.id]
                                         ['%#ref $obj]]
                                        ['%#struct-unchecked-ref
                                         ['%#ref self.id]
                                         ['%#quote field]
                                         ['%#ref $obj]]
                                        (if arguments-ok?
                                          ['%#call ['%#ref 'unchecked-slot-ref]
                                                   ['%#ref $obj]
                                                   ['%#quote (!accessor-slot self)]]
                                          ['%#call
                                           ['%#ref 'class-slot-ref]
                                           ['%#ref self.id]
                                           ['%#ref $obj]
                                           ['%#quote self.slot]])]])
                stx))
              (else
               (xform-wrap-source
                ['%#call ['%#ref 'unchecked-slot-ref]
                         object
                         ['%#quote self.slot]]
                stx))))))))))

(defmethod {check-arguments !mutator}
  (lambda (self ctx stx args)
    (if self.checked?
      (!procedure::check-arguments self ctx stx args)
      #t)))

(defmethod {optimize-call !mutator}
  (lambda (self ctx stx args)
    (let (arguments-ok? (procedure-check-arguments/direct self ctx stx args))
      (ast-case args ()
        ((object value)
         (let* ((klass (optimizer-resolve-class stx self.id))
                (field (!class-slot->field-offset klass self.slot))
                (object (compile-e ctx #'object))
                (value (compile-e ctx #'value)))
           (using (klass :- !class)
             (cond
              (klass.final?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-set!
                   '%#struct-direct-set!)
                 ['%#ref self.id]
                 ['%#quote field]
                 object
                 value]
                stx))
              (klass.struct?
               (xform-wrap-source
                [(if (or arguments-ok? (not self.checked?))
                   '%#struct-unchecked-set!
                   '%#struct-set!)
                 ['%#ref self.id]
                 ['%#quote field]
                 object
                 value]
                stx))
              ((!class-slot-find-struct klass self.slot)
               => (lambda (struct-klass)
                    (xform-wrap-source
                     (if (or arguments-ok? (not self.checked?))
                       ['%#struct-unchecked-set!
                        ['%#ref self.id]
                        ['%#quote field]
                        object
                        value]
                       (let (($obj (make-symbol (gensym '__obj)))
                             ($val (make-symbol (gensym '__val))))
                         ['%#let-values [[[$obj] object]
                                         [[$val] value]]
                                        ['%#if ['%#call ['%#ref 'class-instance?]
                                                        ['%#ref self.id]
                                                        ['%#ref $obj]]
                                               ['%#struct-unchecked-set!
                                                ['%#ref self.id]
                                                ['%#quote field]
                                                ['%#ref $obj]
                                                ['%#ref $val]]
                                               ['%#call ['%#ref 'class-slot-set!]
                                                        ['%#ref self.id]
                                                        ['%#ref $obj]
                                                        ['%#quote self.slot]
                                                        ['%#ref $val]]]]))
                     stx)))
              (self.checked?
               (xform-wrap-source
                ;; Bind `value` once to avoid O(2^N) AST duplication across branches,
                ;; using deterministic compiler temporaries for reproducible output.
                (let (($obj (generate-compiler-temporary '__obj))
                      ($val (generate-compiler-temporary '__val)))
                  ['%#let-values [[[$obj] object]
                                  [[$val] value]]
                                 ['%#if ['%#struct-direct-instance?
                                         ['%#quote klass.id]
                                         ['%#ref $obj]]
                                        ['%#struct-unchecked-set!
                                         ['%#ref self.id]
                                         ['%#quote field]
                                         ['%#ref $obj]
                                         ['%#ref $val]]
                                        (if arguments-ok?
                                          ['%#call ['%#ref 'unchecked-slot-set!]
                                                   ['%#ref $obj]
                                                   ['%#quote self.slot]
                                                   ['%#ref $val]]
                                          ['%#call
                                           ['%#ref 'class-slot-set!]
                                           ['%#ref self.id]
                                           ['%#ref $obj]
                                           ['%#quote self.slot]
                                           ['%#ref $val]])]])
                stx))
              (else
               (xform-wrap-source
                ['%#call ['%#ref 'unchecked-slot-set!]
                         object
                         ['%#quote self.slot]
                         value]
                stx))))))))))

(defmethod {optimize-call !lambda}
  (lambda (self ctx stx args)
    (with ((!lambda _ _ arity dispatch inline) self)
      (unless (!lambda-arity-match? self args)
        (raise-compile-error "Illegal lambda application; arity mismatch"
                             stx arity))
      (cond
       (inline
        (verbose "inline lambda")
        (xform-wrap-apply
          (inline stx)
          stx ctx))
       ((and dispatch (symbol-in-local-scope? dispatch))
        (verbose "dispatch lambda => " dispatch)
        (xform-wrap-apply
         ['%#call ['%#ref dispatch] args ...]
         stx ctx))
       (else
        (!procedure::optimize-call self ctx stx args))))))

(defmethod {optimize-call !case-lambda}
  (lambda (self ctx stx args)
    (cond
     ((find (cut !lambda-arity-match? <> args) self.clauses)
      => (lambda (clause) (procedure-optimize-call/direct clause ctx stx args)))
     (else
      (raise-compile-error "Illegal case-lambda application; arity mismatch"
                           stx (map !lambda-arity self.clauses))))))

(defmethod {optimize-call !kw-lambda}
  (lambda (self ctx stx args)
    (with ((!kw-lambda _ _ table dispatch) self)
      (if (symbol-in-local-scope? dispatch)
        (match (optimizer-lookup-type dispatch)
          ((!kw-lambda-primary _ _ keys main)
           (let ((values pargs kwargs)
                 (!kw-lambda-split-args stx args))
             (verbose "dispatch kw-lambda => " main)
             (if table
               (let (xargs
                     (map (lambda (key)
                            (cond
                             ((agetq key kwargs))
                             (else '(%#ref absent-value))))
                          keys))
                 (for-each
                   (lambda (kw)
                     (unless (memq (car kw) keys)
                       (raise-compile-error "Illegal keyword lambda application; unexpected keyword"
                                            stx keys kw)))
                   kwargs)
                 (xform-wrap-apply
                  ['%#call ['%#ref main] ['%#quote #f] xargs ... pargs ...]
                  stx ctx))
               (let* ((kwt (generate-compiler-temporary '__kwt))
                      (kwvars
                       (map (lambda (_) (generate-compiler-temporary '__kw))
                            kwargs))
                      (kwbind
                       (map (lambda (kw kwvar) [[kwvar] (cdr kw)])
                            kwargs kwvars))
                      (kwset
                       (map (lambda (kw kwvar)
                              ['%#call '(%#ref symbolic-table-set!) ['%#ref kwt]
                                       ['%#quote (car kw)]
                                       ['%#ref kwvar]])
                            kwargs kwvars))
                      (xkwargs
                       (map (lambda (kw kwvar)
                              (cons (car kw) ['%#ref kwvar]))
                            kwargs kwvars))
                      (xargs
                       (map (lambda (key)
                              (cond
                               ((agetq key xkwargs))
                               (else '(%#ref absent-value))))
                            keys)))
                 (xform-wrap-apply
                  ['%#let-values kwbind
                                 ['%#let-values [[[kwt]
                                                  (xform-wrap-source
                                                   ['%#call '(%#ref make-symbolic-table)
                                                            ['%#quote (length kwargs)]
                                                            '(%#quote 0)]
                                                   stx)]]
                                                ['%#begin
                                                 kwset ...
                                                 (xform-wrap-source
                                                  ['%#call ['%#ref main] ['%#ref kwt] xargs ... pargs ...]
                                                  stx)]]]
                  stx ctx)))))
          (else
           (verbose "unknown keyword dispatch lambda " dispatch)
           (xform-call% ctx stx)))
        (xform-call% ctx stx)))))

(def (!kw-lambda-split-args stx args)
  (let lp ((rest args) (pargs []) (kwargs []))
    (ast-case rest (%#quote)
      (((%#quote #!key) key . rest)
       (lp #'rest (cons #'key pargs) kwargs))
      (((%#quote #!key))
       (raise-compile-error "Illegal keyword lambda application; missing #!key argument" stx))
      (((%#quote #!rest) . rest)
       (values (foldl cons #'rest pargs) (reverse kwargs)))
      (((%#quote kw) val . rest)
       (stx-keyword? #'kw)
       (let (kw (stx-e #'kw))
         (if (assq kw kwargs)
           (raise-compile-error "Illegal keyword lambda application; duplicate keyword" stx kw)
           (lp #'rest pargs (cons (cons kw #'val) kwargs)))))
      (((%#quote kw))
       (stx-keyword? #'kw)
       (raise-compile-error "Illegal keyword lambda application; missing keyword value" stx (stx-e #'kw)))
      ((val . rest)
       (lp #'rest (cons #'val pargs) kwargs))
      (_
       (values (reverse pargs) (reverse kwargs))))))

(defmethod {optimize-call !kw-lambda-primary}
  (lambda (self ctx stx args)
    (xform-call% ctx stx)))

(def (apply-check-return-type-begin-annotation/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (ann (##car tail))
         (body (##car (compile-ast-e* (##cdr tail))))
         (ae (compile-ast-e* ann))
         (atag (and (##pair? ae) (compile-ast-head-e (##car ae)))))
    (cond
     ((##eq? atag '@type.return)
      (let* ((declared (##car (compile-ast-e* (##cdr ae))))
             (type (optimizer-resolve-type-expression stx (type-expression->datum declared)))
             (expr-type (basic-expression-type-eval/stk body #f (and frame (##vector-ref frame 4)))))
        (cond
         ((!nullable-type? type)
          ;; Check before adaptation, allowing false overlap and interface casts.
          (unless (and expr-type
                       (!type-subtype? (optimizer-resolve-class stx 'false::t) expr-type))
            (check-expression-type! stx body (!nullable-type-base type))))
         ((memq (!type-id type) '(t void)))
         ;; Preserve typed def/c's existing ordinary return assertions, except
         ;; that nullable evidence cannot prove an ordinary nonnullable result.
         ((and expr-type (!nullable-type? expr-type))
          (check-return-type! stx body type)))
        (compile-e-fast self body frame)))
     ((##eq? atag '@type.signature)
      (let ((sig (compile-ast-e* (##cdr ae))))
        (cond
         ((member return: sig stx-eq?)
          => (lambda (rtail)
               (let ((type (optimizer-resolve-type-expression stx (type-expression->datum (cadr rtail)))))
                 (check-return-type! stx body type)
                 (compile-e-fast self body frame))))
         (else
          (compile-e-fast self body frame)))))
     (else
      (compile-e-fast self body frame)))))

(def (apply-check-return-type-begin-annotation% self stx)
  (apply-check-return-type-begin-annotation/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (check-return-type! stx expr type)
  (cond
   ;; nothing declared as return type
   ((not type))

   ((eq? (!type-id type) 't))           ; happy!

   ((eq? (!type-id type) 'void))        ; uspecified!

   (else
    (let (expr-type (apply-basic-expression-type expr))
      (cond
       ((not expr-type)
        ;; no type information, we can't verify declaration
        (raise-compile-error "cannot verify procedure return type; no type information" stx type))
       ((eq? 't (!type-id expr-type))
        ;; unspecific type, we can't verity declaration
        (raise-compile-error "cannot verify procedure return type; unspecific type" stx type expr-type))


       ((!abort? expr-type)) ; runtime error, type is axiomatically satisfied

       ((!type-subtype? expr-type type)) ; happy!

       (else
        ;; not happy; we can't verify type
        (raise-compile-error "procedure return type does not match signature" stx type expr-type)))))))

(def (optimize-if/frame self stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (t1 (compile-ast-e* (##cdr e)))
         (test (##car t1))
         (t2 (compile-ast-e* (##cdr t1)))
         (K (##car t2))
         (E (##car (compile-ast-e* (##cdr t2))))
         (te (compile-ast-e* test))
         (ttag (and (##pair? te) (compile-ast-head-e (##car te)))))
    (check-contract-violation!
     stx
     (cond
      ((##eq? ttag '%#quote)
       (if (compile-ast-e* (##car (compile-ast-e* (##cdr te))))
         (compile-e-fast self K frame)
         (compile-e-fast self E frame)))
      ((and (##eq? ttag '%#call)
            (let ((ct (compile-ast-e* (##cdr te))))
              (and (##pair? ct)
                   (let ((cr1 (compile-ast-e* (##cdr ct))))
                     (and (##pair? cr1)
                          (##null? (compile-ast-e* (##cdr cr1)))
                          (let ((cre (compile-ast-e* (##car ct))))
                            (and (##pair? cre)
                                 (##eq? (compile-ast-head-e (##car cre)) '%#ref)
                                 (runtime-identifier=?/stk (##car (compile-ast-e* (##cdr cre))) 'not stk)
                                 (##car cr1))))))))
       => (lambda (not-expr)
            (let ((swapped (xform-wrap-source ['%#if not-expr E K] stx)))
              (optimize-if/frame self swapped (compile-ast-e* swapped) frame))))
      (else
       (let ((cur-path (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                         (##vector-ref stk 3)
                         (current-compile-path-type))))
         (let-values (((true-path false-path) (expression-path-types/stk test stk)))
           (let* ((test* (compile-e-fast self test frame))
                  (te* (compile-ast-e* test*)))
             (if (and (##pair? te*)
                      (##eq? (compile-ast-head-e (##car te*)) '%#quote))
               (if (compile-ast-e* (##car (compile-ast-e* (##cdr te*))))
                 (if (eq? true-path cur-path)
                   (compile-e-fast self K frame)
                   (with-compile-path-type/stk stk true-path
                     (compile-e-fast self K frame)))
                 (if (eq? false-path cur-path)
                   (compile-e-fast self E frame)
                   (with-compile-path-type/stk stk false-path
                     (compile-e-fast self E frame))))
               (let ((K* (if (eq? true-path cur-path)
                           (compile-e-fast self K frame)
                           (with-compile-path-type/stk stk true-path
                             (compile-e-fast self K frame))))
                     (E* (if (eq? false-path cur-path)
                           (compile-e-fast self E frame)
                           (with-compile-path-type/stk stk false-path
                             (compile-e-fast self E frame)))))
                 (if (and (##eq? test* test) (##eq? K* K) (##eq? E* E))
                   stx
                   (xform-wrap-source ['%#if test* K* E*] stx))))))))))))

(def (optimize-if% self stx)
  (optimize-if/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (check-contract-violation! stx expr)
  (let ((e (compile-ast-e* expr)))
    (if (and (##pair? e)
             (##eq? (compile-ast-head-e (##car e)) '%#begin-annotation))
      (ast-case expr (%#begin-annotation @contract-violation)
        ((%#begin-annotation (@contract-violation ctx expr value) _)
         (raise-compile-error "contract violation"
                              stx #'ctx #'expr #'value))
        (_ expr))
      expr)))

;; Register 4-arg `(self stx e frame)` handlers in lock-free CAS registry.
(register-compile-frame-handler! optimize-call% optimize-call/frame)
(register-compile-frame-handler! optimize-if% optimize-if/frame)
(register-compile-frame-handler! apply-check-return-type-begin-annotation% apply-check-return-type-begin-annotation/frame)
