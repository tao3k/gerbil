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
        "optimize-xform")
(export #t)
(extern namespace: #f symbolic-table-ref __mop-method-epoch &raw-table-count &raw-table-table)

(def (mutable-binding? id)
  (let* ((stk (current-compile-context-stack))
         (active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (sym (identifier-symbol/stk id stk))
         (muts (if active? (##vector-ref stk 7) (current-compile-mutators))))
    (and muts (compile-symtab-get* muts sym))))

;; Only immutable local bindings are immune to cross-module setters / SMP writes.
(def (local-binding-id? id sym)
  (if (syntax-quote? id)
    (let-values (((_ local?) (identifier-symbol+local? id)))
      local?)
    (and (memq sym (compile-local-env-ref)) #t)))

(def (stable-binding? id)
  (let ((stk (current-compile-context-stack)))
    (let-values (((sym local?) (identifier-symbol+local?/stk id stk)))
      (and local?
           (let ((muts (if (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4))
                         (##vector-ref stk 7)
                         (current-compile-mutators))))
             (not (and muts (compile-symtab-get* muts sym))))))))

;; method to collect top level type information; types for top level bindings
(defcompile-method (apply-collect-top-level-type-info)
  (::collect-top-level-type-info ::void)
  ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    collect-top-level-type-define-values%)
  (%#lambda                collect-type-lambda%)
  (%#case-lambda           collect-type-case-lambda%)
  (%#let-values       collect-top-level-type-let-values%)
  (%#letrec-values    collect-top-level-type-letrec-values%)
  (%#letrec*-values   collect-top-level-type-letrec-values%)
  (%#call             collect-top-level-type-call%)
  (%#if               apply-operands)
  (%#set!             apply-body-setq%))

;; method to collect top level user type related declarations
(defcompile-method (apply-collect-top-level-declarations)
  (::collect-top-level-declarations ::void)
  ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#begin-annotation collect-top-level-decl-begin-annotation%))

;; method to extract the type of an expression (class retained for compatibility;
;; `apply-basic-expression-top-level-type` dispatches directly below).
(defcompile-method #f
  (::basic-expression-top-level-type ::false)
  ()
  (%#begin-annotation basic-expression-type-begin-annotation%))

;; method to collect types in the whole module
(defcompile-method (apply-collect-type-info) (::collect-type-info ::void)
  ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    collect-type-define-values%)
  (%#begin-annotation collect-type-begin-annotation%)
  (%#lambda                collect-type-lambda%)
  (%#case-lambda           collect-type-case-lambda%)
  (%#let-values       collect-type-let-values%)
  (%#letrec-values    collect-type-letrec-values%)
  (%#letrec*-values   collect-type-letrec-values%)
  (%#call             apply-operands)
  (%#if               apply-path-type-if%)
  (%#set!             apply-body-setq%))

(defcompile-method (apply-collect-mutable-type-info) (::collect-mutable-type-info ::void)
  ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    apply-define-values%)
  (%#begin-annotation apply-begin-annotation%)
  (%#lambda                collect-type-lambda%)
  (%#case-lambda           collect-type-case-lambda%)
  (%#let-values       collect-type-let-values%)
  (%#letrec-values    collect-type-letrec-values%)
  (%#letrec*-values   collect-type-letrec-values%)
  (%#call             apply-operands)
  (%#if               apply-path-type-if%)
  (%#set!             collect-type-setq%))

(defcompile-method (apply-refine-type-info) (::refine-type-info ::void)
  ()
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#module           apply-module%)
  (%#define-values    refine-type-define-values%)
  (%#begin-annotation apply-begin-annotation%)
  (%#lambda                refine-type-lambda%)
  (%#case-lambda           refine-type-case-lambda%)
  (%#let-values       refine-type-let-values%)
  (%#letrec-values    refine-type-letrec-values%)
  (%#letrec*-values   refine-type-letrec-values%)
  (%#call             apply-operands)
  (%#if               apply-path-type-if%)
  (%#set!             collect-type-setq%))

;; methods to find the type of an expression (classes retained for compatibility;
;; `apply-raw-expression-type`, `apply-basic-expression-type`, and
;; `apply-extract-lambda-signature` dispatch directly without per-call
;; `unwind-protect` / `parameterize` / pass-frame allocation).
(defcompile-method #f (::raw-expression-type ::false)
  ()
  (%#begin            apply-last-begin%)
  (%#begin-annotation basic-expression-type-begin-annotation%)
  (%#lambda                raw-expression-type-lambda%)
  (%#case-lambda           basic-expression-type-case-lambda%)
  (%#let-values       basic-expression-type-let-values%)
  (%#letrec-values    basic-expression-type-let-values%)
  (%#letrec*-values   basic-expression-type-let-values%)
  (%#call             basic-expression-type-call%)
  (%#ref              basic-expression-type-ref%)
  (%#if               basic-expression-type-if%)
  (%#quote            basic-expression-type-quote%))

(defcompile-method #f (::basic-expression-type ::raw-expression-type ::false)
  ()
  (%#lambda                basic-expression-type-lambda%))

;; method to lift sub-lambdas from case/opt/kw lambda definitions
(defcompile-method (apply-lift-top-lambdas) (::lift-top-lambdas ::basic-xform)
  ()
  final:
  (%#define-values  lift-top-lambda-define-values%)
  (%#let-values     lift-top-lambda-let-values%)
  (%#letrec-values  lift-top-lambda-letrec-values%)
  (%#letrec*-values lift-top-lambda-letrec-values%))

;; method to extract the lambda signature from a typed gerbil annotation
(defcompile-method #f (::extract-lambda-signature ::false) ()
  (%#begin            apply-last-begin%)
  (%#begin-annotation extract-lambda-signature-begin-annotation%)
  (%#let-values       basic-expression-type-let-values%)
  (%#letrec-values    basic-expression-type-let-values%)
  (%#letrec*-values   basic-expression-type-let-values%))

(def (apply-basic-expression-top-level-type stx)
  (when __DEBUG-COMPILE
    (displayln "@compile " (syntax->datum stx)))
  (let lp ((cur stx))
    (if (eq? (stx-car-e cur) '%#begin-annotation)
      (ast-case cur ()
        ((_ ann expr)
         (ast-case #'ann ()
           ((annotation . args)
            (identifier? #'annotation)
            (cond
             ((symbolic-table-ref basic-expression-type-annotations-raw (stx-e #'annotation) #f)
              => (lambda (type-e) (type-e cur #'ann)))
             (else (lp #'expr))))
           (_ (lp #'expr)))))
      #f)))

(def (extract-lambda-signature/stk stx stk)
  (declare (not safe))
  (let lp ((cur stx))
    (let ((e (compile-ast-e* cur)))
      (if (##pair? e)
        (let ((tag (compile-ast-head-e (##car e))))
          (cond
           ((##eq? tag '%#begin-annotation)
            (let* ((tail (compile-ast-e* (##cdr e)))
                   (ann (##car tail))
                   (body (##car (compile-ast-e* (##cdr tail))))
                   (ae (compile-ast-e* ann)))
              (if (and (##pair? ae)
                       (##eq? (compile-ast-head-e (##car ae)) '@type.signature))
                (parse-lambda-signature cur (##cdr ae))
                (lp body))))
           ((##eq? tag '%#begin)
            (lp (compile-ast-last (##cdr e))))
           ((or (##eq? tag '%#let-values)
                (##eq? tag '%#letrec-values)
                (##eq? tag '%#letrec*-values))
            (let* ((tail (compile-ast-e* (##cdr e)))
                   (binds (##car tail))
                   (body (##cdr tail))
                   (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                             (##vector-ref stk 2)
                             (current-compile-local-env))))
              (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
                (lp (compile-ast-last body)))))
           (else #f)))
        #f))))

(def (apply-extract-lambda-signature stx)
  (when __DEBUG-COMPILE
    (displayln "@compile " (syntax->datum stx)))
  (extract-lambda-signature/stk stx (current-compile-context-stack)))

(def (compile-single-binding-id hd)
  (declare (not safe))
  (let ((he (compile-ast-e* hd)))
    (and (##pair? he)
         (let ((rest (compile-ast-e* (##cdr he))))
           (and (##null? rest)
                (let ((id (##car he)))
                  (and (or (##symbol? id)
                           (and (##structure? id)
                                (let ((tid (##type-id (##structure-type id))))
                                  (if (or (##eq? tid 'gx#syntax-quote::t)
                                          (##eq? tid 'gerbil#AST::t))
                                    (##symbol? (&AST-e id))
                                    (identifier? id)))))
                       id)))))))

(def (basic-expression-type-eval/stk stx raw? stk)
  (let ((e (compile-ast-e* stx)))
    (if (##pair? e)
      (let* ((tag (compile-ast-head-e (##car e)))
             (tail (##cdr e)))
        (case tag
          ((%#ref)
           (let ((t (compile-ast-e* tail)))
             (optimizer-resolve-type/stk (identifier-symbol/stk (##car t) stk) stk)))
          ((%#quote)
           (let ((t (compile-ast-e* tail)))
             (basic-expression-type-quote/datum stx (compile-ast-e* (##car t)) stk)))
          ((%#call)
           (basic-expression-type-call/eval-parts stx tail raw? stk))
          ((%#if)
           (let* ((t1 (compile-ast-e* tail))
                  (test (##car t1))
                  (t2 (compile-ast-e* (##cdr t1)))
                  (K (##car t2))
                  (E (##car (compile-ast-e* (##cdr t2))))
                  (cur-path (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                              (##vector-ref stk 3)
                              (current-compile-path-type))))
             (let-values (((true-path false-path) (expression-path-types/stk test stk)))
               (greatest-common-type/stk stx
                 (if (eq? true-path cur-path)
                   (basic-expression-type-eval/stk K raw? stk)
                   (with-compile-path-type/stk stk true-path
                     (basic-expression-type-eval/stk K raw? stk)))
                 (if (eq? false-path cur-path)
                   (basic-expression-type-eval/stk E raw? stk)
                   (with-compile-path-type/stk stk false-path
                     (basic-expression-type-eval/stk E raw? stk)))
                 stk))))
          ((%#let-values %#letrec-values %#letrec*-values)
           (let* ((t (compile-ast-e* tail))
                  (binds (##car t))
                  (body (##cdr t))
                  (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                            (##vector-ref stk 2)
                            (current-compile-local-env))))
             (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
               (basic-expression-type-eval/stk (compile-ast-last body) raw? stk))))
          ((%#begin)
           (basic-expression-type-eval/stk (compile-ast-last tail) raw? stk))
          ((%#begin-annotation)
           (let* ((t (compile-ast-e* tail))
                  (ann (##car t))
                  (expr (##car (compile-ast-e* (##cdr t))))
                  (ae (compile-ast-e* ann)))
             (if (##pair? ae)
               (let ((annotation (##car ae)))
                 (if (identifier? annotation)
                   (let ((asym (compile-ast-head-e annotation)))
                     (cond
                      ((and (##symbol? asym)
                            (symbolic-table-ref basic-expression-type-annotations-raw asym #f))
                       => (lambda (type-e) (type-e stx ann)))
                      (else
                       (basic-expression-type-eval/stk expr raw? stk))))
                   (basic-expression-type-eval/stk expr raw? stk)))
               (basic-expression-type-eval/stk expr raw? stk))))
          ((%#lambda)
           (if raw?
             (raw-expression-type-lambda/stk stx tail stk)
             (basic-expression-type-lambda/stk stx tail stk)))
          ((%#case-lambda)
           (basic-expression-type-case-lambda/stk stx tail stk))
          (else #f)))
      #f)))

(def (basic-expression-type-eval stx raw?)
  (basic-expression-type-eval/stk stx raw? (current-compile-context-stack)))

(def (apply-basic-expression-type stx)
  (when __DEBUG-COMPILE
    (displayln "@compile " (syntax->datum stx)))
  (basic-expression-type-eval/stk stx #f (current-compile-context-stack)))

(def (apply-raw-expression-type stx)
  (when __DEBUG-COMPILE
    (displayln "@compile " (syntax->datum stx)))
  (basic-expression-type-eval/stk stx #t (current-compile-context-stack)))

;;; apply-collect-top-level-type-infp
(def (collect-top-level-type-define-values% self stx)
  (ast-case stx ()
    ((_ (id) expr)
     (identifier? #'id)
     (let (sym (identifier-symbol #'id))
       ;; first pass of type collection, so that we can get preliminary type
       ;; signatures for lambda
       ;; the apply-collect-type-info pass is later applied to collect
       ;; exact type signatures.
       (compile-e self #'expr)
       (alet (type (apply-basic-expression-top-level-type #'expr))
         (if (!class-meta? type)
           (begin
             (optimizer-declare-class! sym (!class-meta-class type))
             (optimizer-declare-type! sym (optimizer-resolve-class stx 'class::t)))
           (optimizer-declare-type! sym type)))))
    (_ (void))))

;;; apply-collect-top-level-declarations
(def (collect-top-level-decl-begin-annotation% self stx)
  (ast-case stx (@inline %#quote)
    ((_ (@inline proc) (%#quote rules))
     (let* ((sym (identifier-symbol #'proc))
            (type (optimizer-lookup-type sym)))
       (if (!lambda? type)
         (optimizer-declare-type!
          sym
          (clone-!lambda-with-inline type (eval-in-ssxi-context #'rules)))
         (raise-compile-error "inline rule for non lambda procedure" stx #'proc))))
    ((_ ann body) (void))))

(def (eval-in-ssxi-context expr)
  (parameterize ((current-compile-context-stack #f)
                 (current-expander-context (make-top-context)))
    (eval '(import :gerbil/compiler/ssxi))
    (eval-syntax expr)))

;;; apply-collect-type-info
(def (collect-type-define-values/frame self _stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (tail (compile-ast-e* (##cdr e)))
         (hd (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (id (compile-single-binding-id hd)))
    (if id
      (let ((sym (identifier-symbol/stk id stk)))
        (if (optimizer-lookup-type/stk sym stk) ; already has a type from top
          (compile-e-fast self expr frame)
          (let ((type (basic-expression-type-eval/stk expr #f stk)))
            (when type (optimizer-declare-type!/stk sym type #f stk))
            (compile-e-fast self expr frame))))
      (compile-e-fast self expr frame))))

(def (collect-type-define-values% self stx)
  (collect-type-define-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (collect-type-begin-annotation/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (ann (##car tail))
         (body (##car (compile-ast-e* (##cdr tail))))
         (ae (compile-ast-e* ann)))
    (if (and (##pair? ae)
             (##eq? (compile-ast-head-e (##car ae)) '@type.assert))
      (let ((stk (and frame (##vector-ref frame 4))))
        (let lp ((rest (##cdr ae)))
          (cond
           ((##pair? rest)
            (let* ((assertion (##car rest))
                   (ase (compile-ast-e* assertion)))
              (if (and (##pair? ase)
                       (let ((r1 (compile-ast-e* (##cdr ase))))
                         (and (##pair? r1)
                              (##null? (compile-ast-e* (##cdr r1)))
                              (identifier? (##car ase)))))
                (let ((id (##car ase))
                      (ty (##car (compile-ast-e* (##cdr ase)))))
                  (optimizer-declare-type!/stk
                   (identifier-symbol/stk id stk)
                   (optimizer-resolve-type-expression/stk stx (type-expression->datum ty) stk)
                   #t stk))
                (raise-compile-error "malformed type assertion" stx assertion)))
            (lp (##cdr rest)))
           ((##null? rest) (void))
           (else
            (let ((re (compile-ast-e* rest)))
              (when (##pair? re) (lp re))))))
        (compile-e-fast self body frame))
      (compile-e-fast self body frame))))

(def (collect-type-begin-annotation% self stx)
  (collect-type-begin-annotation/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (collect-type-lambda/frame self stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (tail (compile-ast-e* (##cdr e)))
         (args (##car tail))
         (body (##car (compile-ast-e* (##cdr tail))))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (with-compile-local-env/stk stk (xform-let-locals-push!/stk args cur-le stk)
      (collect-type-lambda-formals-tail/stk stx args stk)
      (compile-e-fast self body frame))))

(def (collect-type-lambda% self stx)
  (collect-type-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (collect-type-case-lambda/frame self stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (clauses (##cdr e))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (let lp ((rest clauses))
      (cond
       ((##pair? rest)
        (let* ((ce (compile-ast-e* (##car rest)))
               (hd (##car ce)))
          (collect-type-lambda-formals-tail/stk stx hd stk))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
    (let lp ((rest clauses))
      (cond
       ((##pair? rest)
        (let* ((ce (compile-ast-e* (##car rest)))
               (hd (##car ce))
               (body (##car (compile-ast-e* (##cdr ce)))))
          (with-compile-local-env/stk stk (xform-let-locals-push!/stk hd cur-le stk)
            (compile-e-fast self body frame)))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))))

(def (collect-type-case-lambda% self stx)
  (collect-type-case-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (collect-type-lambda-formals-tail/stk stx formals stk)
  (let loop ((rest formals))
    (let ((e (compile-ast-e* rest)))
      (cond
       ((##pair? e) (loop (##cdr e)))
       ((##null? e) (void))
       ((identifier? rest)
        (optimizer-declare-type!/stk (identifier-symbol/stk rest stk)
                                     (optimizer-resolve-class/stk stx 'list::t stk)
                                     #t stk))
       (else (void))))))

(def (collect-type-lambda-formals-tail stx formals)
  (collect-type-lambda-formals-tail/stk stx formals (current-compile-context-stack)))

(def (collect-type-let-values/frame self stx e frame (expression-type apply-basic-expression-type))
  (let* ((stk (and frame (##vector-ref frame 4)))
         (tail (compile-ast-e* (##cdr e)))
         (binds (##car tail))
         (body (##car (compile-ast-e* (##cdr tail))))
         (basic? (eq? expression-type apply-basic-expression-type))
         (raw? (and (not basic?) (eq? expression-type apply-raw-expression-type)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (let lp ((rest binds))
      (cond
       ((##pair? rest)
        (let* ((be (compile-ast-e* (##car rest)))
               (hd (##car be))
               (id (compile-single-binding-id hd)))
          (when id
            (let* ((expr (##car (compile-ast-e* (##cdr be))))
                   (sym (identifier-symbol/stk id stk))
                   (type (cond
                          (basic? (basic-expression-type-eval/stk expr #f stk))
                          (raw? (basic-expression-type-eval/stk expr #t stk))
                          (else (expression-type expr)))))
              (when type
                (if (!class-meta? type)
                  (begin
                    (optimizer-declare-class! sym (!class-meta-class type))
                    (optimizer-declare-type!/stk sym (optimizer-resolve-class/stk stx 'class::t stk) #t stk))
                  (optimizer-declare-type!/stk sym type #t stk))))))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
    (let lp ((rest binds))
      (cond
       ((##pair? rest)
        (let ((be (compile-ast-e* (##car rest))))
          (compile-e-fast self (##car (compile-ast-e* (##cdr be))) frame))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
    (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
      (compile-e-fast self body frame))))

(def (collect-type-let-values% self stx (expression-type apply-basic-expression-type))
  (collect-type-let-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame) expression-type))

(def (collect-type-letrec-values/frame self stx e frame (expression-type apply-basic-expression-type))
  (let* ((stk (and frame (##vector-ref frame 4)))
         (active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (tail (compile-ast-e* (##cdr e)))
         (binds (##car tail))
         (body (##car (compile-ast-e* (##cdr tail))))
         (basic? (eq? expression-type apply-basic-expression-type))
         (raw? (and (not basic?) (eq? expression-type apply-raw-expression-type)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env)))
         (muts (if active? (##vector-ref stk 7) (current-compile-mutators))))
    (def (run-collect skip-mutated?)
      (let lp ((rest binds))
        (cond
         ((##pair? rest)
          (let* ((be (compile-ast-e* (##car rest)))
                 (hd (##car be))
                 (id (compile-single-binding-id hd)))
            (when id
              (let ((sym (identifier-symbol/stk id stk)))
                (unless (and skip-mutated? muts (compile-symtab-get* muts sym))
                  (let* ((expr (##car (compile-ast-e* (##cdr be))))
                         (type (cond
                                (basic? (basic-expression-type-eval/stk expr #f stk))
                                (raw? (basic-expression-type-eval/stk expr #t stk))
                                (else (expression-type expr)))))
                    (when type
                      (if (!class-meta? type)
                        (begin
                          (optimizer-declare-class! sym (!class-meta-class type))
                          (optimizer-declare-type!/stk sym (optimizer-resolve-class/stk stx 'class::t stk) #t stk))
                        (optimizer-declare-type!/stk sym type #t stk))))))))
          (lp (##cdr rest)))
         ((##null? rest) (void))
         (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re)))))))
    ;; do the bindings twice:
    ;; 1. get preliminary return types from recursive proc declarations
    ;; 2. apply inference in bindings and body, skipping mutated bindings on
    ;;    the second pass so sibling set! widenings are preserved.
    (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
      (run-collect #f)
      (let lp ((rest binds))
        (cond
         ((##pair? rest)
          (let ((be (compile-ast-e* (##car rest))))
            (compile-e-fast self (##car (compile-ast-e* (##cdr be))) frame))
          (lp (##cdr rest)))
         ((##null? rest) (void))
         (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
      (run-collect #t)
      (compile-e-fast self body frame))))

(def (collect-type-letrec-values% self stx (expression-type apply-basic-expression-type))
  (collect-type-letrec-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame) expression-type))

(def (collect-top-level-type-let-values/frame self stx e frame)
  (collect-type-let-values/frame self stx e frame apply-raw-expression-type))

(def (collect-top-level-type-let-values% self stx)
  (collect-type-let-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame) apply-raw-expression-type))

(def (collect-top-level-type-letrec-values/frame self stx e frame)
  (collect-type-letrec-values/frame self stx e frame apply-raw-expression-type))

(def (collect-top-level-type-letrec-values% self stx)
  (collect-type-letrec-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame) apply-raw-expression-type))

(def (collect-top-level-type-call% self stx)
  (ast-case stx (%#ref %#quote)
    ((_ (%#ref -bind-method) (%#ref type-t) (%#quote method) (%#ref impl) (%#quote rebind?))
     (runtime-identifier=? #'-bind-method 'bind-method!)
     (optimizer-declare-method! (identifier-symbol #'type-t)
                                (stx-e #'method)
                                (identifier-symbol #'impl)
                                (stx-e #'rebind?)))
    ((_ (%#ref -bind-method!) (%#ref type-t) (%#quote method) (%#ref impl))
     (runtime-identifier=? #'-bind-method! 'bind-method!)
     (optimizer-declare-method! (identifier-symbol #'type-t)
                                (stx-e #'method)
                                (identifier-symbol #'impl)
                                #f))

    ((_ expr ...)
     (for-each (cut compile-e self <>) #'(expr ...)))))

(def (collect-type-setq/frame self stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (tail (compile-ast-e* (##cdr e)))
         (id (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (sym (identifier-symbol/stk id stk))
         (bind-type (optimizer-resolve-type/stk sym stk))
         (expr-type (basic-expression-type-eval/stk expr #f stk))
         (reduced-type (or (greatest-common-type/stk stx bind-type expr-type stk)
                           (optimizer-resolve-class/stk stx 't::t stk)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (when reduced-type
      (optimizer-declare-type!/stk sym reduced-type (memq sym cur-le) stk))
    (compile-e-fast self expr frame)))

(def (collect-type-setq% self stx)
  (collect-type-setq/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (apply-path-type-if/frame self _stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (t1 (compile-ast-e* (##cdr e)))
         (test (##car t1))
         (t2 (compile-ast-e* (##cdr t1)))
         (K (##car t2))
         (E (##car (compile-ast-e* (##cdr t2))))
         (cur-path (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                     (##vector-ref stk 3)
                     (current-compile-path-type))))
    (let-values (((true-path false-path) (expression-path-types/stk test stk)))
      (compile-e-fast self test frame)
      (if (eq? true-path cur-path)
        (compile-e-fast self K frame)
        (with-compile-path-type/stk stk true-path
          (compile-e-fast self K frame)))
      (if (eq? false-path cur-path)
        (compile-e-fast self E frame)
        (with-compile-path-type/stk stk false-path
          (compile-e-fast self E frame))))))

(def (apply-path-type-if% self stx)
  (apply-path-type-if/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

;; Facts apply only to stable bindings, including when a branch creates a closure.
(def (expression-path-types/stk test stk)
  (let* ((active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (path (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                 (##vector-ref stk 3)
                 (current-compile-path-type)))
         (e (compile-ast-e* test)))
    (if (##pair? e)
      (let ((tag (compile-ast-head-e (##car e))))
        (cond
         ((##eq? tag '%#ref)
          (let ((obj (##car (compile-ast-e* (##cdr e)))))
            (let-values (((sym local?) (identifier-symbol+local?/stk obj stk)))
              (if (and local?
                       (let ((muts (if active? (##vector-ref stk 7) (current-compile-mutators))))
                         (not (and muts (compile-symtab-get* muts sym)))))
                (let ((type (optimizer-resolve-type/stk sym stk)))
                  (if (!nullable-type? type)
                    (values (cons (cons sym (!nullable-type-base type)) path)
                            (cons (cons sym (optimizer-resolve-class/stk test 'false::t stk)) path))
                    (values path path)))
                (values path path)))))
         ((##eq? tag '%#call)
          (let ((tail (compile-ast-e* (##cdr e))))
            (if (##pair? tail)
              (let ((rest1 (compile-ast-e* (##cdr tail))))
                (if (and (##pair? rest1)
                         (##null? (compile-ast-e* (##cdr rest1))))
                  (let* ((rator (##car tail))
                         (re (compile-ast-e* rator)))
                    (if (and (##pair? re)
                             (##eq? (compile-ast-head-e (##car re)) '%#ref))
                      (let ((pred-id (##car (compile-ast-e* (##cdr re))))
                            (arg1 (##car rest1)))
                        (if (runtime-identifier=?/stk pred-id 'not stk)
                          (let-values (((true-path false-path) (expression-path-types/stk arg1 stk)))
                            (values false-path true-path))
                          (let ((ae (compile-ast-e* arg1)))
                            (if (and (##pair? ae)
                                     (##eq? (compile-ast-head-e (##car ae)) '%#ref))
                              (let ((obj (##car (compile-ast-e* (##cdr ae)))))
                                (let-values (((obj-sym local?) (identifier-symbol+local?/stk obj stk)))
                                  (if (and local?
                                           (let ((muts (if active? (##vector-ref stk 7) (current-compile-mutators))))
                                             (not (and muts (compile-symtab-get* muts obj-sym)))))
                                    (let ((type (optimizer-resolve-type/stk (identifier-symbol/stk pred-id stk) stk)))
                                      (if (or (!predicate? type) (!primitive-predicate? type))
                                        (values (cons (cons obj-sym
                                                            (optimizer-resolve-class/stk test (!type-id type) stk))
                                                      path)
                                                path)
                                        (values path path)))
                                    (values path path))))
                              (values path path)))))
                      (values path path)))
                  (values path path)))
              (values path path))))
         (else (values path path))))
      (values path path))))

(def (expression-path-types test)
  (expression-path-types/stk test (current-compile-context-stack)))

;; apply-refine-type-info
(def (refine-type-define-values/frame self _stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (tail (compile-ast-e* (##cdr e)))
         (hd (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail))))
         (id (compile-single-binding-id hd)))
    (when id
      (let ((sym (identifier-symbol/stk id stk))
            (muts (if active? (##vector-ref stk 7) (current-compile-mutators))))
        (unless (and muts (compile-symtab-get* muts sym))
          (alet (type (basic-expression-type-eval/stk expr #f stk))
            (unless (!class-meta? type)
              (optimizer-declare-type!/stk sym type #f stk))))))
    (compile-e-fast self expr frame)))

(def (refine-type-define-values% self stx)
  (refine-type-define-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (refine-type-let-values/frame self _stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (muts (if active? (##vector-ref stk 7) (current-compile-mutators)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env)))
         (tail (compile-ast-e* (##cdr e)))
         (binds (##car tail))
         (body (##car (compile-ast-e* (##cdr tail)))))
    (let lp ((rest binds))
      (cond
       ((##pair? rest)
        (let* ((be (compile-ast-e* (##car rest)))
               (hd (##car be))
               (id (compile-single-binding-id hd)))
          (when id
            (let ((sym (identifier-symbol/stk id stk)))
              (unless (and muts (compile-symtab-get* muts sym))
                (let* ((expr (##car (compile-ast-e* (##cdr be))))
                       (type (basic-expression-type-eval/stk expr #f stk)))
                  (when (and type (not (!class-meta? type)))
                    (optimizer-declare-type!/stk sym type #t stk)))))))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
    (let lp ((rest binds))
      (cond
       ((##pair? rest)
        (let ((be (compile-ast-e* (##car rest))))
          (compile-e-fast self (##car (compile-ast-e* (##cdr be))) frame))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
    (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
      (compile-e-fast self body frame))))

(def (refine-type-let-values% self stx)
  (refine-type-let-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (refine-type-letrec-values/frame self _stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (active? (and stk (##fx>= (##vector-length stk) 11) (##vector-ref stk 4)))
         (muts (if active? (##vector-ref stk 7) (current-compile-mutators)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env)))
         (tail (compile-ast-e* (##cdr e)))
         (binds (##car tail))
         (body (##car (compile-ast-e* (##cdr tail)))))
    (with-compile-local-env/stk stk (xform-let-locals-binds/stk binds cur-le stk)
      (let lp ((rest binds))
        (cond
         ((##pair? rest)
          (let* ((be (compile-ast-e* (##car rest)))
                 (hd (##car be))
                 (id (compile-single-binding-id hd)))
            (when id
              (let ((sym (identifier-symbol/stk id stk)))
                (unless (and muts (compile-symtab-get* muts sym))
                  (let* ((expr (##car (compile-ast-e* (##cdr be))))
                         (type (basic-expression-type-eval/stk expr #f stk)))
                    (when (and type (not (!class-meta? type)))
                      (optimizer-declare-type!/stk sym type #t stk)))))))
          (lp (##cdr rest)))
         ((##null? rest) (void))
         (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
      (let lp ((rest binds))
        (cond
         ((##pair? rest)
          (let ((be (compile-ast-e* (##car rest))))
            (compile-e-fast self (##car (compile-ast-e* (##cdr be))) frame))
          (lp (##cdr rest)))
         ((##null? rest) (void))
         (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))
      (compile-e-fast self body frame))))

(def (refine-type-letrec-values% self stx)
  (refine-type-letrec-values/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (refine-type-lambda/frame self _stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (tail (compile-ast-e* (##cdr e)))
         (args (##car tail))
         (body (##car (compile-ast-e* (##cdr tail))))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (with-compile-local-env/stk stk (xform-let-locals-push!/stk args cur-le stk)
      (compile-e-fast self body frame))))

(def (refine-type-lambda% self stx)
  (refine-type-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

(def (refine-type-case-lambda/frame self _stx e frame)
  (let* ((stk (and frame (##vector-ref frame 4)))
         (cur-le (if (and stk (##fx>= (##vector-length stk) 5) (##vector-ref stk 4))
                   (##vector-ref stk 2)
                   (current-compile-local-env))))
    (let lp ((rest (##cdr e)))
      (cond
       ((##pair? rest)
        (let* ((ce (compile-ast-e* (##car rest)))
               (hd (##car ce))
               (body (##car (compile-ast-e* (##cdr ce)))))
          (with-compile-local-env/stk stk (xform-let-locals-push!/stk hd cur-le stk)
            (compile-e-fast self body frame)))
        (lp (##cdr rest)))
       ((##null? rest) (void))
       (else (let ((re (compile-ast-e* rest))) (when (##pair? re) (lp re))))))))

(def (refine-type-case-lambda% self stx)
  (refine-type-case-lambda/frame self stx (compile-ast-e* stx) (current-compile-pass-frame)))

;;; apply-basic-expression-type (pure read-only symbolic table for parallel SMP workers)
(def basic-expression-type-annotations (make-hash-table-symbolic))
(def basic-expression-type-annotations-raw
  (compile-unwrap-symtab basic-expression-type-annotations))
(defrules defbasic-expression-type-annotations ()
  ((_ (id type-e) ...)
   (begin
     (hash-put! basic-expression-type-annotations 'id type-e) ...)))

(def (basic-expression-type-begin-annotation% self stx)
  (ast-case stx ()
    ((_ ann expr)
     (ast-case #'ann ()
       ((annotation . args)
        (identifier? #'annotation)
        (cond
         ((symbolic-table-ref basic-expression-type-annotations-raw (stx-e #'annotation) #f)
          => (lambda (type-e) (type-e stx #'ann)))
         (else
          (compile-e self #'expr))))
       (_ (compile-e self #'expr))))))

(def (basic-expression-type-annotation-typedecl stx ann)
  (ast-case ann ()
    ((_ type-id)
     (optimizer-resolve-type-expression stx (type-expression->datum #'type-id)))))

(def (basic-expression-type-annotation-mop.class stx ann)
  (ast-case ann ()
    ((_ type-id super slots ctor-method struct? final? metaclass)
     (let ((type-id (stx-e #'type-id))
           (super (stx-map identifier-symbol #'super))
           (slots (stx-map stx-e #'slots))
           (ctor-method (stx-e #'ctor-method))
           (struct? (stx-e #'struct?))
           (final? (stx-e #'final?))
           (metaclass (and (stx-e #'metaclass) (identifier-symbol #'metaclass))))
       (make-!class-meta
        (make-!class type-id super slots ctor-method struct? final? #f metaclass))))))

(def (basic-expression-type-annotation-mop.system stx ann)
  (ast-case ann ()
    ((_ type-id super)
     (let ((type-id (stx-e #'type-id))
           (super (stx-map identifier-symbol #'super)))
       (make-!class-meta
        (make-!class type-id super [] #f #f #f #t #f))))))

(def (basic-expression-type-annotation-mop.constructor stx ann)
  (ast-case ann ()
    ((_ type-t)
     (make-!constructor (identifier-symbol #'type-t)))))

(def (basic-expression-type-annotation-mop.predicate stx ann)
  (ast-case ann ()
    ((_ type-t)
     (make-!predicate (identifier-symbol #'type-t)))))

(def (basic-expression-type-annotation-mop.accessor stx ann)
  (ast-case ann ()
    ((_ type-t slot checked?)
     (make-!accessor (identifier-symbol #'type-t)
                     (stx-e #'slot)
                     (stx-e #'checked?)))))

(def (basic-expression-type-annotation-mop.mutator stx ann)
  (ast-case ann ()
    ((_ type-t slot checked?)
     (make-!mutator (identifier-symbol #'type-t)
                    (stx-e #'slot)
                    (stx-e #'checked?)))))

(def (basic-expression-type-annotation-mop.checked-proc stx ann)
  (ast-case ann ()
    ((_ arity signature ...)
     (make-!lambda (stx-e #'arity) #f
                   signature: (parse-lambda-signature stx #'(signature ...))))))

(def (basic-expression-type-annotation-interface stx ann)
  (ast-case ann ()
    ((_ type-t methods)
     (make-!interface (identifier-symbol #'type-t)
                      (stx-map stx-e #'methods)))))

(def (basic-expression-type-annotation-predicate stx ann)
  (ast-case ann ()
    ((_ type-t)
     (make-!primitive-predicate (identifier-symbol #'type-t)))))

(def (basic-expression-type-annotation-abort stx ann)
  (ast-case ann ()
    ((_) (make-!abort))))

(defbasic-expression-type-annotations
  (@mop.class       basic-expression-type-annotation-mop.class)
  (@mop.constructor basic-expression-type-annotation-mop.constructor)
  (@mop.predicate   basic-expression-type-annotation-mop.predicate)
  (@mop.accessor    basic-expression-type-annotation-mop.accessor)
  (@mop.mutator             basic-expression-type-annotation-mop.mutator)
  (@mop.checked-mutator     basic-expression-type-annotation-mop.checked-proc)
  (@mop.checked-constructor basic-expression-type-annotation-mop.checked-proc)
  (@mop.system              basic-expression-type-annotation-mop.system)
  (@interface       basic-expression-type-annotation-interface)
  (@type            basic-expression-type-annotation-typedecl)
  (@predicate       basic-expression-type-annotation-predicate)
  (@abort           basic-expression-type-annotation-abort))

(def (lambda-body-call-ref-head body)
  (declare (not safe))
  (let ((be (compile-ast-e* body)))
    (and (##pair? be)
         (##eq? (compile-ast-head-e (##car be)) '%#call)
         (let ((tail (compile-ast-e* (##cdr be))))
           (and (##pair? tail)
                (let ((re (compile-ast-e* (##car tail))))
                  (and (##pair? re)
                       (##eq? (compile-ast-head-e (##car re)) '%#ref)
                       (let ((rt (compile-ast-e* (##cdr re))))
                         (and (##pair? rt)
                              (##null? (compile-ast-e* (##cdr rt)))
                              (##car rt))))))))))

(def (lambda-form-arity-hd hd)
  (declare (not safe))
  (let lp ((cur hd) (n 0))
    (let ((e (compile-ast-e* cur)))
      (cond
       ((##pair? e) (lp (##cdr e) (##fx+ n 1)))
       ((##null? e) n)
       (else [n])))))

(def (lambda-form-infer-signature/stk body stk)
  (def (default-signature)
    (make-!signature return: 't::t
                     origin: (expander-context-id (current-expander-context))))
  (cond
   ((extract-lambda-signature/stk body stk))
   ((basic-expression-type-eval/stk body #f stk)
    => (lambda (return-type)
         (cond
          ((!procedure? return-type)
           (make-!signature return: 'procedure::t
                            origin: (expander-context-id (current-expander-context))))
          ((optimizer-type-expression/stk return-type stk)
           => (lambda (return-type-name)
                (make-!signature return: return-type-name
                                 origin: (expander-context-id (current-expander-context)))))
          (else (default-signature)))))
   (else (default-signature))))

(def (raw-expression-type-lambda/stk stx tail stk)
  (let* ((t (compile-ast-e* tail))
         (hd (##car t))
         (body (##car (compile-ast-e* (##cdr t)))))
    (if (and (lambda-body-call-ref-head body)
             (dispatch-lambda-form? tail))
      (make-!lambda (lambda-form-arity-hd hd) (dispatch-lambda-form-delegate tail))
      (make-!lambda (lambda-form-arity-hd hd) #f
                    signature: (lambda-form-infer-signature/stk body stk)))))

(def (raw-expression-type-lambda% self stx)
  (raw-expression-type-lambda/stk stx (##cdr (compile-ast-e* stx)) (current-compile-context-stack)))

(def (basic-expression-type-lambda/stk stx tail stk)
  (let* ((t (compile-ast-e* tail))
         (hd (##car t))
         (body (##car (compile-ast-e* (##cdr t))))
         (rator-id (lambda-body-call-ref-head body)))
    (cond
     ((not rator-id)
      ;; Body is not `(%#call (%#ref ...) ...)`: provably neither kw-lambda,
      ;; kw-lambda-primary, nor delegate-dispatch.
      (make-!lambda (lambda-form-arity-hd hd) #f
                    signature: (lambda-form-infer-signature/stk body stk)))
     ((runtime-identifier=?/stk rator-id 'apply stk)
      ;; Potential kw-lambda, kw-lambda-primary, or rest-arg delegate dispatch
      (basic-expression-type-lambda% #f stx))
     ((dispatch-lambda-form? tail)
      (make-!lambda (lambda-form-arity-hd hd) (dispatch-lambda-form-delegate tail)))
     (else
      (make-!lambda (lambda-form-arity-hd hd) #f
                    signature: (lambda-form-infer-signature/stk body stk))))))

(def (basic-expression-type-lambda% self stx)
  (begin-annotation @match:prefix
    (ast-case stx (%#call %#ref %#quote)
      ((_ args (%#call (%#ref -apply) (%#ref -keyword-dispatch) (%#quote kwt)
                       (%#ref dispatch) (%#ref -args)))
       ;; kw-lambda
       (and (identifier? #'args)
            (runtime-identifier=? #'-apply 'apply)
            (runtime-identifier=? #'-keyword-dispatch 'keyword-dispatch)
            (free-identifier=? #'args #'-args))
       (let* ((tab (stx-e #'kwt))
              (keys (and tab (filter identity (vector->list tab)))))
         (make-!kw-lambda keys (identifier-symbol #'dispatch))))

      ((_ (kwvar . args)
          (%#call (%#ref -apply) (%#ref main) (%#ref -kwvar)
                  (%#call (%#ref -hash-ref) (%#ref -xkwvar) (%#quote key) (%#ref -absent-value))
                  ...
                  (%#ref -args)))
       ;; kw-lambda dispatch
       (and (identifier? #'kwvar)
            (identifier? #'args)
            (runtime-identifier=? #'-apply 'apply)
            (free-identifier=? #'kwvar #'-kwvar)
            (andmap stx-keyword? #'(key ...))
            (andmap (cut runtime-identifier=? <> 'symbolic-table-ref) #'(-hash-ref ...))
            (andmap (cut runtime-identifier=? <> 'absent-value) #'(-absent-value ...))
            (andmap (cut free-identifier=? <> #'kwvar) #'(-xkwvar ...)))
       (make-!kw-lambda-primary (map stx-e #'(key ...)) (identifier-symbol #'main)))

      ((_ . form)
       ;; delegate dispatch
       (dispatch-lambda-form? #'form)
       (make-!lambda (lambda-form-arity #'form) (dispatch-lambda-form-delegate #'form)))

      ((_ . form)
       ;; generic lambda -- track type for call arity checking and return type inference
       (let (signature (lambda-form-infer-signature #'form))
         (make-!lambda (lambda-form-arity #'form) #f signature: signature))))))

(def (basic-expression-type-case-lambda/stk stx clauses-stx stk)
  (def (clause-e form)
    (let* ((fe (compile-ast-e* form))
           (hd (##car fe))
           (body (##car (compile-ast-e* (##cdr fe))))
           (signature (lambda-form-infer-signature/stk body stk)))
      (make-!lambda (lambda-form-arity-hd hd)
             (and (lambda-body-call-ref-head body)
                  (dispatch-lambda-form? form)
                  (dispatch-lambda-form-delegate form))
             signature: signature)))

  (def (return-type-e clauses)
    (let loop ((rest clauses) (result (make-!abort)))
      (match rest
        ([clause . rest]
         (using (clause :- !lambda)
           (let* ((return
                   (using (signature clause.signature :- !signature)
                     (and signature
                          signature.return
                          (optimizer-resolve-type-expression/stk stx signature.return stk))))
                  (result
                   (greatest-common-type/stk stx result
                     (or return (optimizer-resolve-class/stk stx 't::t stk))
                     stk)))
             (loop rest result))))
        (else result))))

  (let* ((clauses (let lp ((r (compile-ast-e* clauses-stx)) (acc '()))
                    (cond
                     ((##pair? r) (lp (##cdr r) (##cons (clause-e (##car r)) acc)))
                     ((##null? r) (reverse acc))
                     (else (let ((re (compile-ast-e* r)))
                             (if (##pair? re) (lp re acc) (reverse acc)))))))
         (return (return-type-e clauses)))
    (make-!case-lambda
     clauses
     signature: (and return
                     (alet (return-type (optimizer-type-expression/stk return stk))
                       (make-!signature return: return-type))))))

(def (basic-expression-type-case-lambda% self stx)
  (basic-expression-type-case-lambda/stk stx (##cdr (compile-ast-e* stx)) (current-compile-context-stack)))

(def basic-expression-type-special (make-hash-table-symbolic))
(def basic-expression-type-special-raw
  (compile-unwrap-symtab basic-expression-type-special))
(defrules defbasic-expression-type-special ()
  ((_ (id type-e) ...)
   (begin
     (hash-put! basic-expression-type-special 'id type-e) ...)))

;; Linearizable epoch-validated exact-type dispatch for `!procedure` `return-type`
;; and `apply-return-type`: checks `ep1 == ep2` around verifying all 11
;; built-in `!procedure` classes so any concurrent `bind-method!` override or
;; custom subclass cleanly falls back to full MOP dispatch.
(def +return-type-dispatch-cell+ (##vector (cons -1 #f)))

(def (verify-return-type-dispatch!)
  (let* ((ep1 (__mop-method-epoch))
         (ok? (and (eq? (find-method !procedure::t #f 'return-type) !procedure::return-type)
                   (eq? (find-method !lambda::t #f 'return-type) !lambda::return-type)
                   (eq? (find-method !primitive-lambda::t #f 'return-type) !lambda::return-type)
                   (eq? (find-method !case-lambda::t #f 'return-type) !case-lambda::return-type)
                   (eq? (find-method !primitive-case-lambda::t #f 'return-type) !case-lambda::return-type)
                   (eq? (find-method !kw-lambda::t #f 'return-type) !kw-lambda::return-type)
                   (eq? (find-method !kw-lambda-primary::t #f 'return-type) !procedure::return-type)
                   (eq? (find-method !predicate::t #f 'return-type) !procedure::return-type)
                   (eq? (find-method !primitive-predicate::t #f 'return-type) !procedure::return-type)
                   (eq? (find-method !constructor::t #f 'return-type) !procedure::return-type)
                   (eq? (find-method !accessor::t #f 'return-type) !procedure::return-type)
                   (eq? (find-method !mutator::t #f 'return-type) !procedure::return-type)
                   (eq? (find-method !procedure::t #f 'apply-return-type) !procedure::apply-return-type)
                   (eq? (find-method !lambda::t #f 'apply-return-type) !lambda::apply-return-type)
                   (eq? (find-method !primitive-lambda::t #f 'apply-return-type) !lambda::apply-return-type)
                   (eq? (find-method !case-lambda::t #f 'apply-return-type) !case-lambda::apply-return-type)
                   (eq? (find-method !primitive-case-lambda::t #f 'apply-return-type) !case-lambda::apply-return-type)
                   (eq? (find-method !kw-lambda::t #f 'apply-return-type) !kw-lambda::apply-return-type)
                   (eq? (find-method !kw-lambda-primary::t #f 'apply-return-type) !procedure::apply-return-type)
                   (eq? (find-method !predicate::t #f 'apply-return-type) !procedure::apply-return-type)
                   (eq? (find-method !primitive-predicate::t #f 'apply-return-type) !procedure::apply-return-type)
                   (eq? (find-method !constructor::t #f 'apply-return-type) !procedure::apply-return-type)
                   (eq? (find-method !accessor::t #f 'apply-return-type) !procedure::apply-return-type)
                   (eq? (find-method !mutator::t #f 'apply-return-type) !procedure::apply-return-type)))
         (ep2 (__mop-method-epoch)))
    (if (##fx= ep1 ep2)
      (begin
        (__atomic-slot-exchange! +return-type-dispatch-cell+ 0 (cons ep1 ok?) (__memory-order-code release))
        ok?)
      #f)))

(def (return-type-dispatch-fast?)
  (let ((cell (__atomic-slot-load +return-type-dispatch-cell+ 0 (__memory-order-code acquire)))
        (ep (__mop-method-epoch)))
    (if (##fx= (##car cell) ep)
      (##cdr cell)
      (verify-return-type-dispatch!))))

(def (procedure-return-type/direct/stk rator-type ctx stx args stk)
  (if (return-type-dispatch-fast?)
    (let ((t (##structure-type rator-type)))
      (cond
       ((or (##eq? t !lambda::t) (##eq? t !primitive-lambda::t))
        (using (rator-type :- !lambda)
          (if rator-type.dispatch
            (let ((visited (current-return-type-visited)))
              (and (not (memq rator-type visited))
                   (parameterize ((current-return-type-visited (cons rator-type visited)))
                     (alet (dispatch-type (optimizer-lookup-type/stk rator-type.dispatch stk))
                       (and (!procedure? dispatch-type)
                            (procedure-return-type/direct/stk dispatch-type ctx stx args stk))))))
            (and rator-type.signature
                 (optimizer-resolve-type-expression/stk
                  stx
                  (using (sig rator-type.signature :- !signature) sig.return)
                  stk)))))
       ((or (##eq? t !case-lambda::t) (##eq? t !primitive-case-lambda::t))
        (using (rator-type :- !case-lambda)
          (let ((nargs (length args)))
            (let lp ((rest rator-type.clauses))
              (if (##pair? rest)
                (let ((c (##car rest)))
                  (using (c :- !lambda)
                    (let ((ar c.arity))
                      (if (if (##fixnum? ar) (##fx= nargs ar) (##fx>= nargs (##car ar)))
                        (procedure-return-type/direct/stk c ctx stx args stk)
                        (lp (##cdr rest))))))
                (and rator-type.signature
                     (optimizer-resolve-type-expression/stk
                      stx
                      (using (sig rator-type.signature :- !signature) sig.return)
                      stk)))))))
       ((or (##eq? t !primitive-predicate::t)
            (##eq? t !predicate::t)
            (##eq? t !accessor::t)
            (##eq? t !mutator::t)
            (##eq? t !constructor::t)
            (##eq? t !kw-lambda-primary::t)
            (##eq? t !procedure::t))
        (using (rator-type :- !procedure)
          (and rator-type.signature
               (optimizer-resolve-type-expression/stk
                stx
                (using (sig rator-type.signature :- !signature) sig.return)
                stk))))
       ((##eq? t !kw-lambda::t)
        (using (rator-type :- !kw-lambda)
          (match (optimizer-lookup-type/stk rator-type.dispatch stk)
            ((!kw-lambda-primary _ _ keys main)
             (alet (main-type (optimizer-lookup-type/stk main stk))
               (procedure-return-type/direct/stk main-type ctx stx (extract-keyword-args args) stk)))
            ((? !procedure? proc)
             (procedure-return-type/direct/stk proc ctx stx (extract-keyword-args args) stk))
            (else #f))))
       (else
        {rator-type.return-type ctx stx args})))
    {rator-type.return-type ctx stx args}))

(def (procedure-return-type/direct rator-type ctx stx args)
  (procedure-return-type/direct/stk rator-type ctx stx args (current-compile-context-stack)))

(def (procedure-apply-return-type/direct rator-type ctx stx args)
  (if (return-type-dispatch-fast?)
    (let ((t (##structure-type rator-type)))
      (cond
       ((or (##eq? t !lambda::t) (##eq? t !primitive-lambda::t))
        (!lambda::apply-return-type rator-type ctx stx args))
       ((or (##eq? t !case-lambda::t) (##eq? t !primitive-case-lambda::t))
        (!case-lambda::apply-return-type rator-type ctx stx args))
       ((or (##eq? t !primitive-predicate::t)
            (##eq? t !predicate::t)
            (##eq? t !accessor::t)
            (##eq? t !mutator::t)
            (##eq? t !constructor::t)
            (##eq? t !kw-lambda-primary::t)
            (##eq? t !procedure::t))
        (!procedure::apply-return-type rator-type ctx stx args))
       ((##eq? t !kw-lambda::t)
        (!kw-lambda::apply-return-type rator-type ctx stx args))
       (else
        {rator-type.apply-return-type ctx stx args})))
    {rator-type.apply-return-type ctx stx args}))

(def (basic-expression-type-call/eval-parts stx tail raw? stk)
  (let* ((t (compile-ast-e* tail))
         (rator (##car t))
         (args (##cdr t))
         (re (compile-ast-e* rator)))
    (if (and (##pair? re)
             (##eq? (compile-ast-head-e (##car re)) '%#ref))
      (let* ((id (##car (compile-ast-e* (##cdr re))))
             (sym (identifier-symbol/stk id stk)))
        (cond
         ((basic-expression-type-special-lookup sym)
          => (lambda (type-e) (type-e #f stx)))
         (else
          (let ((rator-type (optimizer-resolve-type/stk sym stk)))
            (and rator-type
                 (!procedure? rator-type)
                 (procedure-return-type/direct/stk rator-type #f stx args stk))))))
      (let ((rator-type (basic-expression-type-eval/stk rator raw? stk)))
        (and rator-type
             (!procedure? rator-type)
             (procedure-return-type/direct/stk rator-type #f stx args stk))))))

(def (basic-expression-type-call/eval stx raw? (stk (current-compile-context-stack)))
  (basic-expression-type-call/eval-parts stx (##cdr (compile-ast-e* stx)) raw? stk))

(def (basic-expression-type-call% self stx)
  (basic-expression-type-call/eval stx #f))

(defmethod {return-type !procedure}
  (lambda (self ctx stx args)
    (and self.signature
         (optimizer-resolve-type-expression stx self.signature.return))))

(defmethod {apply-return-type !procedure}
  !procedure::return-type)

(def current-return-type-visited
  (make-parameter []))

(defmethod {return-type !lambda}
  (lambda (self ctx stx args)
    (if self.dispatch
      (let (visited (current-return-type-visited))
        (and (not (memq self visited))
             (parameterize ((current-return-type-visited (cons self visited)))
               (alet (dispatch-type (optimizer-lookup-type self.dispatch))
                 (and (!procedure? dispatch-type)
                      (procedure-return-type/direct dispatch-type ctx stx args))))))
      (!procedure::return-type self ctx stx args))))

(defmethod {apply-return-type !lambda}
  !lambda::return-type)

(defmethod {return-type !case-lambda}
  (lambda (self ctx stx args)
    (cond
     ((find (cut !lambda-arity-match? <> args) self.clauses)
      => (lambda (clause) (procedure-return-type/direct clause ctx stx args)))
     (else
      (!procedure::return-type self ctx stx args)))))

(defmethod {apply-return-type !case-lambda}
  (lambda (self ctx stx args)
    (let* ((candidates
            (filter (cut !lambda-arity-match-apply? <> args)
                    self.clauses))
           (candidate-types
            (map (lambda (candidate)
                   (procedure-apply-return-type/direct candidate ctx stx args))
                 candidates)))
      (if (pair? candidate-types)
        (foldl (lambda (candidate-type ret)
                 (and ret candidate-type
                      (greatest-common-type stx candidate-type ret)))
               (car candidate-types)
               (cdr candidate-types))
        (!procedure::return-type self ctx stx args)))))

(defmethod {return-type !kw-lambda}
  (lambda (self ctx stx args)
    (match (optimizer-lookup-type self.dispatch)
      ((!kw-lambda-primary _ _ keys main)
       (alet (main-type (optimizer-lookup-type main))
         (procedure-return-type/direct main-type ctx stx (extract-keyword-args args))))
      ((? !procedure? proc)
       (procedure-return-type/direct proc ctx stx (extract-keyword-args args)))
      (else #f))))

(defmethod {apply-return-type !kw-lambda}
  (lambda (self ctx stx args)
    (match (optimizer-lookup-type self.dispatch)
      ((!kw-lambda-primary _ _ keys main)
       (alet (main-type (optimizer-lookup-type main))
         (procedure-apply-return-type/direct main-type ctx stx (extract-keyword-args args))))
      ((? !procedure? proc)
       (procedure-apply-return-type/direct proc ctx stx (extract-keyword-args args)))
      (else #f))))

(def (extract-keyword-args args)
  (let loop ((rest args) (result []))
    (ast-case rest (%#quote)
      (((%#quote kw) arg . rest)
       (stx-keyword? #'kw)
       (loop #'rest (cons #'arg result)))
      ((arg . rest)
       (loop #'rest (cons #'arg result)))
      (_ (reverse! result)))))

(def (!lambda-arity-match? self args)
  (with ((!lambda _ _ arity) self)
    (match arity
      ((? fixnum?)
       (fx= (length args) arity))
      ([arity]
       (fx>= (length args) arity)))))

(def (!lambda-arity-match-apply? self args)
  (with ((!lambda _ _ arity) self)
    (match arity
      ((? fixnum?)
       (fx>= arity (length args)))
      ([arity] #t))))

(def (basic-expression-type-special-cast ctx stx)
  (ast-case stx (%#ref)
    ((_ _ (%#ref interface-id) expr)
     (alet (interface-type (optimizer-resolve-type (identifier-symbol #'interface-id)))
       (cond
        ((or (!nullable-type? interface-type)
             (and (!class? interface-type)
                  (memq (!type-id interface-type) '(t::t t interface-descriptor::t))))
         #f)
        ((!interface? interface-type)
         (optimizer-resolve-class stx (!type-id interface-type)))
        (else
         (raise-compile-error "cast to non interface" stx #'interface-id interface-type)))))))

(def (basic-expression-type-let-values% self stx)
  (ast-case stx ()
    ((_ ((hd _) ...) . _)
     (with-compile-local-env (xform-let-locals #'(hd ...))
       (apply-body-last-let-values% self stx)))))

(def (basic-expression-type-special-apply ctx stx)
  (def (type-e rator rator-type args)
    (and (!procedure? rator-type)
         (procedure-apply-return-type/direct rator-type ctx stx args)))
  (ast-case stx (%#ref)
    ((_ _ (%#ref -kw-dispatch) kwt rator . args)
     (free-identifier=? #'-kw-dispatch 'keyword-dispatch)
     (alet (rator-type (apply-basic-expression-type #'rator))
       (type-e #'rator rator-type (cons #'kwt #'args))))
    ((_ _ rator . args)
     (alet (rator-type (apply-basic-expression-type #'rator))
       (type-e #'rator rator-type #'args)))
    (_ #f)))

(defbasic-expression-type-special
  (cast basic-expression-type-special-cast)
  (apply basic-expression-type-special-apply)
  (##apply basic-expression-type-special-apply))

;; Pigeonhole-proven 3-entry direct lookup for `basic-expression-type-special-raw`.
;; Checks exact live count == 3, unchanged backing vector, and live witness slots
;; for `'cast`, `'apply`, and `'##apply`, reading live values from the backing
;; vector and falling back to `symbolic-table-ref` on any mutation to the key set.
(def +basic-expr-special-vec+ (&raw-table-table basic-expression-type-special-raw))
(def +basic-expr-special-cast-slot+ (compile-symtab-find-slot basic-expression-type-special-raw 'cast))
(def +basic-expr-special-apply-slot+ (compile-symtab-find-slot basic-expression-type-special-raw 'apply))
(def +basic-expr-special-gapply-slot+ (compile-symtab-find-slot basic-expression-type-special-raw '##apply))

(def (basic-expression-type-special-lookup sym)
  (declare (not safe))
  (let ((tab basic-expression-type-special-raw)
        (vec +basic-expr-special-vec+))
    (if (and (##fx= (&raw-table-count tab) 3)
             (##eq? (&raw-table-table tab) vec)
             +basic-expr-special-cast-slot+
             +basic-expr-special-apply-slot+
             +basic-expr-special-gapply-slot+
             (##eq? (##vector-ref vec +basic-expr-special-cast-slot+) 'cast)
             (##eq? (##vector-ref vec +basic-expr-special-apply-slot+) 'apply)
             (##eq? (##vector-ref vec +basic-expr-special-gapply-slot+) '##apply))
      (cond
       ((##eq? sym 'cast) (##vector-ref vec (##fx+ +basic-expr-special-cast-slot+ 1)))
       ((##eq? sym 'apply) (##vector-ref vec (##fx+ +basic-expr-special-apply-slot+ 1)))
       ((##eq? sym '##apply) (##vector-ref vec (##fx+ +basic-expr-special-gapply-slot+ 1)))
       (else #f))
      (symbolic-table-ref tab sym #f))))

(def (basic-expression-type-ref% self stx)
  (ast-case stx ()
    ((_ id)
     (optimizer-resolve-type (identifier-symbol #'id)))))

(def (basic-expression-type-if% self stx)
  (ast-case stx ()
    ((_ test K E)
     (let ((cur-path (compile-path-type-ref)))
       (let-values (((true-path false-path) (expression-path-types #'test)))
         (greatest-common-type stx
           (if (eq? true-path cur-path)
             (basic-expression-type-eval #'K #f)
             (with-compile-path-type true-path
               (basic-expression-type-eval #'K #f)))
           (if (eq? false-path cur-path)
             (basic-expression-type-eval #'E #f)
             (with-compile-path-type false-path
               (basic-expression-type-eval #'E #f)))))))))

(def (greatest-common-type/stk stx type-a type-b stk)
  (def (common-e left right)
    (let loop ((rest left))
      (match rest
        ([klass-name . rest]
         (if (memq klass-name right)
           (optimizer-resolve-class/stk stx klass-name stk)
           (loop rest)))
        (else (optimizer-resolve-class/stk stx 't::t stk)))))

  (def (common-tail precedence-list-a precedence-list-b)
    (let* ((rev-precedence-list-a (reverse precedence-list-a))
           (rev-precedence-list-b (reverse precedence-list-b)))
      (let loop ((rest-a rev-precedence-list-a)
                 (rest-b rev-precedence-list-b)
                 (result #f))
        (match rest-a
          ([super-a . rest-a]
           (match rest-b
             ([super-b . rest-b]
              (if (eq? super-a super-b)
                (loop rest-a rest-b super-a)
                (and result (optimizer-resolve-class/stk stx result stk))))
             (else
              (and result (optimizer-resolve-class/stk stx result stk)))))
          (else
           (and result (optimizer-resolve-class/stk stx result stk)))))))

  (cond
   ((or (not type-a) (not type-b))
    (optimizer-resolve-class/stk stx 't::t stk))
   ((!abort? type-a) type-b)
   ((!abort? type-b) type-a)
   ((!type-subtype? type-a type-b)
    type-b)
   ((!type-subtype? type-b type-a)
    type-a)
   ((eq? (!type-id type-a) 'false) (nullable-type type-b))
   ((eq? (!type-id type-b) 'false) (nullable-type type-a))
   ((or (!nullable-type? type-a) (!nullable-type? type-b))
    (nullable-type
     (greatest-common-type/stk stx
       (if (!nullable-type? type-a) (!nullable-type-base type-a) type-a)
       (if (!nullable-type? type-b) (!nullable-type-base type-b) type-b)
       stk)))
   ((and (!class? type-a) (!class? type-b))
    (let* ((precedence-list-a (!class-precedence-list type-a))
           (precedence-list-b (!class-precedence-list type-b)))
      (cond
       ((> (length precedence-list-a) (length precedence-list-b))
        (common-e precedence-list-b precedence-list-a))
       ((< (length precedence-list-a) (length precedence-list-b))
        (common-e precedence-list-a precedence-list-b))
       (else
        (common-tail precedence-list-a precedence-list-b)))))
   ((and (eq? (!type-id type-a) 'procedure) (eq? (!type-id type-b) 'procedure))
    (optimizer-resolve-class/stk stx 'procedure::t stk))
   (else #f)))

(def (greatest-common-type stx type-a type-b)
  (greatest-common-type/stk stx type-a type-b (current-compile-context-stack)))

(def (basic-expression-type-quote/datum stx obj stk)
  (cond
   ((immediate? obj)
    (cond
     ((char? obj)       (optimizer-resolve-class/stk stx 'char::t stk))
     ((true? obj)       (optimizer-resolve-class/stk stx 'true::t stk))
     ((not obj)         (optimizer-resolve-class/stk stx 'false::t stk))
     ((void? obj)       (optimizer-resolve-class/stk stx 'void::t stk))
     ((eof-object? obj) (optimizer-resolve-class/stk stx 'eof::t stk))
     ((fixnum? obj)     (optimizer-resolve-class/stk stx 'fixnum::t stk))
     ((flonum? obj)     (optimizer-resolve-class/stk stx 'flonum::t stk))
     ((null? obj)       (optimizer-resolve-class/stk stx 'null::t stk))
     (else              (optimizer-resolve-class/stk stx 'special::t stk))))
   ((number? obj)
    (cond
     ((flonum? obj)   (optimizer-resolve-class/stk stx 'flonum::t stk))
     ((##bignum? obj) (optimizer-resolve-class/stk stx 'bignum::t stk))
     ((##ratnum? obj) (optimizer-resolve-class/stk stx 'ratnum::t stk))
     ((##cpxnum? obj) (optimizer-resolve-class/stk stx 'cpxnum::t stk))
     (else #f)))
   ((symbol? obj)  (optimizer-resolve-class/stk stx 'symbol::t stk))
   ((keyword? obj) (optimizer-resolve-class/stk stx 'keyword::t stk))
   ((pair? obj)    (optimizer-resolve-class/stk stx 'pair::t stk))
   ((sequence? obj)
    (cond
     ((vector? obj)    (optimizer-resolve-class/stk stx 'vector::t stk))
     ((string? obj)    (optimizer-resolve-class/stk stx 'string::t stk))
     ((u8vector? obj)  (optimizer-resolve-class/stk stx 'u8vector::t stk))
     ((s8vector? obj)  (optimizer-resolve-class/stk stx 's8vector::t stk))
     ((u16vector? obj) (optimizer-resolve-class/stk stx 'u16vector::t stk))
     ((s16vector? obj) (optimizer-resolve-class/stk stx 's16vector::t stk))
     ((u32vector? obj) (optimizer-resolve-class/stk stx 'u32vector::t stk))
     ((s32vector? obj) (optimizer-resolve-class/stk stx 's32vector::t stk))
     ((u64vector? obj) (optimizer-resolve-class/stk stx 'u64vector::t stk))
     ((s64vector? obj) (optimizer-resolve-class/stk stx 's64vector::t stk))
     ((f32vector? obj) (optimizer-resolve-class/stk stx 'f32vector::t stk))
     ((f64vector? obj) (optimizer-resolve-class/stk stx 'f64vector::t stk))
     (else #f)))
   ((box? obj) (optimizer-resolve-class/stk stx 'box::t stk))
   (else #f)))

(def (basic-expression-type-quote/stk stx stk)
  (let* ((e (compile-ast-e stx))
         (val (##car (compile-ast-e (##cdr e)))))
    (basic-expression-type-quote/datum stx (compile-ast-e val) stk)))

(def (basic-expression-type-quote% self stx)
  (basic-expression-type-quote/stk stx (current-compile-context-stack)))

;;; apply-lift-top-lambdas
(def (dispatch-lambda-form? form)
  (ast-case form (%#call %#ref)
    (((arg ...) (%#call (%#ref rator) (%#ref xarg) ...))
     (and (identifier-list? #'(arg ...))
          (fx= (length #'(arg ...)) (length #'(xarg ...)))
          (andmap free-identifier=? #'(arg ...) #'(xarg ...))
          (not (find (cut free-identifier=? <> #'rator) #'(arg ...))))
     #t)
    (((arg ... . rest) (%#call (%#ref -apply) (%#ref rator) (%#ref xarg) ... (%#ref xrest)))
     (and (identifier-list? #'(arg ...))
          (identifier? #'rest)
          (runtime-identifier=? #'-apply 'apply)
          (fx= (length #'(arg ...)) (length  #'(xarg ...)))
          (andmap free-identifier=? #'(arg ...) #'(xarg ...))
          (free-identifier=? #'rest #'xrest)
          (not (find (cut free-identifier=? <> #'rator) #'(arg ... rest))))
     #t)
    ((args (%#call (%#ref -apply) (%#ref rator) (%#ref xargs)))
     (and (identifier? #'args)
          (runtime-identifier=? #'-apply 'apply)
          (free-identifier=? #'args #'xargs)
          (not (free-identifier=? #'rator #'args)))
     #t)
    (_ #f)))

(def (dispatch-lambda-form-delegate form)
  (ast-case form (%#call %#ref)
    (((arg ...) (%#call (%#ref rator) (%#ref xarg) ...))
     (identifier-symbol #'rator))
    (((arg ... . rest) (%#call (%#ref -apply) (%#ref rator) . _))
     (identifier-symbol #'rator))
    ((args (%#call (%#ref -apply) (%#ref rator) _))
     (identifier-symbol #'rator))))

(def (lambda-form-arity form)
  (let* ((fe (compile-ast-e* form))
         (hd (##car fe)))
    (lambda-form-arity-hd hd)))

(def (lambda-form-infer-signature form)
  (let* ((fe (compile-ast-e* form))
         (body (##car (compile-ast-e* (##cdr fe)))))
    (lambda-form-infer-signature/stk body (current-compile-context-stack))))

(def (parse-lambda-signature stx sig-stx)
  (let loop ((rest sig-stx) (result []))
    (match rest
      ([(? stx-keyword? key) arg . rest]
       (case (stx-e key)
         ((return:)
          (loop rest
                 (cons* return: (type-expression->datum arg) result)))
         ((effect:)
          (loop rest
                (cons* effect: (and arg (map stx-e arg)) result)))
         ((arguments:)
          (loop rest
                (cons* arguments: (map-type-expressions type-expression->datum arg) result)))
         ((unchecked:)
          (loop rest
                (cons* unchecked: (identifier-symbol arg) result)))
         (else
          (raise-compile-error "bad lambda signature" stx sig-stx key))))
      ([] (apply make-!signature
            origin: (expander-context-id (current-expander-context))
            result))
      (_ (raise-compile-error "bad lambda signature" stx sig-stx)))))

(def (extract-lambda-signature-begin-annotation% self stx)
  (ast-case stx (@type.signature)
    ((_ (@type.signature signature ...) body)
     (parse-lambda-signature stx #'(signature ...)))
    ((_ ann body)
     (compile-e self #'body))))

(def (lambda-expr? expr)
  (ast-case expr (%#lambda)
    ((%#lambda . form) #t)
    (_ #f)))

(def (case-lambda-expr? expr)
  (ast-case expr (%#case-lambda)
    ((%#case-lambda . clauses) #t)
    (_ #f)))

(def (opt-lambda-expr? expr)
  (ast-case expr (%#let-values)
    ((%#let-values (((xid) lambda-expr)) case-lambda-expr)
     ;; opt-lambda expansion
     (and (identifier? #'xid)
          (lambda-expr? #'lambda-expr)
          (case-lambda-expr? #'case-lambda-expr)))
    (_ #f)))

(def (kw-lambda-expr? expr)
  (ast-case expr (%#let-values %#lambda %#call %#ref %#quote)
    ((%#let-values
      (((id)
        (%#let-values
         (((xid) _))
         (%#lambda (kwt . _) (%#call (%#ref -apply1) (%#ref -xid) (%#ref -kwt) . _)))))
      (%#lambda args (%#call (%#ref -apply2) (%#ref -keyword-dispatch) (%#quote _)
                        (%#ref -id) (%#ref -args))))
     (and (runtime-identifier=? #'-apply1 'apply)
          (runtime-identifier=? #'-apply2 'apply)
          (runtime-identifier=? #'-keyword-dispatch 'keyword-dispatch)
          (free-identifier=? #'id #'-id)
          (free-identifier=? #'xid #'-xid)
          (free-identifier=? #'args #'-args)
          (free-identifier=? #'kwt #'-kwt)))
    (_ #f)))

(def (lift-case-lambda-clauses stx id clauses (gensym? #f))
  (let lp ((rest clauses) (ids []) (impls []) (clauses []))
    (match rest
      ([clause . rest]
       (if (dispatch-lambda-form? clause)
         (lp rest ids impls (cons clause clauses))
         (ast-case clause ()
           ((hd . body)
            (let* ((id (if gensym?
                         (generate-compiler-lifted-id
                          (stx-e id)
                          (string-append "__" (number->string (length clauses))))
                         (make-symbol (stx-e id) "__" (length clauses))))
                   (id (core-quote-syntax id (stx-source stx)))
                   (impl
                    (xform-wrap-source
                     #'(%#lambda hd . body)
                     stx))
                   (clause
                    (ast-case #'hd ()
                      ((arg ...)
                       [#'hd
                        (xform-wrap-source
                         ['%#call ['%#ref id] #'((%#ref arg) ...) ...]
                         stx)])
                      ((arg ... . rest)
                       [#'hd
                        (xform-wrap-source
                         ['%#call ['%#ref 'apply] ['%#ref id]
                                  #'((%#ref arg) ...) ... #'(%#ref rest)]
                         stx)])
                      (args
                       [#'hd
                        (xform-wrap-source
                         ['%#call ['%#ref 'apply] ['%#ref id] #'(%#ref args)]
                         stx)]))))
              (lp rest
                  (cons id ids)
                  (cons impl impls)
                  (cons clause clauses)))))))
      (else
       (values (reverse ids) (reverse impls) (reverse clauses))))))

(def (lift-top-lambda-define-values% self stx)
  (def (case-lambda-clause-def id impl)
    (xform-wrap-source
     ['%#define-values [id] (compile-e self impl)]
     stx))

  (def (opt-lambda-dispatch-name id)
    (let (str (symbol->string id))
      (if (or (string-prefix? "opt-lambda" str)
              (string-prefix? "$%opt-lambda" str))
        "%"
        id)))

  (def (kw-lambda-dispatch-name id name)
    (let (str (symbol->string id))
      (if (or (string-prefix? "kw-lambda" str)
              (string-prefix? "$%kw-lambda" str))
        name
        id)))

  (ast-case stx ()
    ((_ (id) expr)
     (and (identifier? #'id)
          (case-lambda-expr? #'expr))
     (ast-case #'expr ()
       ((_ . clauses)
        (andmap dispatch-lambda-form? #'clauses)
        stx)
       ((_ . clauses)
        (let* (((values ids impls clauses)
                (lift-case-lambda-clauses stx #'id #'clauses))
               (_ (for-each core-bind-runtime! ids))
               (defs (map case-lambda-clause-def ids impls)))
          (verbose "lift case-lambda clauses " (identifier-symbol #'id) " => " (map identifier-symbol ids))
          (xform-wrap-source
           ['%#begin defs ...
                     (xform-wrap-source
                      ['%#define-values [#'id]
                                        (xform-wrap-source
                                         ['%#case-lambda clauses ...]
                                         #'case-lambda-expr)]
                      stx)]
           stx)))))
    ((_ (id) expr)
     (and (identifier? #'id)
          (opt-lambda-expr? #'expr))
     (ast-case #'expr ()
       ((_ (((xid) lambda-expr)) case-lambda-expr)
        (let* ((lambda-id (make-symbol (stx-e #'id) "__" (opt-lambda-dispatch-name (stx-e #'xid))))
               (lambda-id (core-quote-syntax lambda-id (stx-source stx)))
               (_ (core-bind-runtime! lambda-id))
               (new-case-lambda-expr
                (apply-expression-subst #'case-lambda-expr id: #'xid new-id: lambda-id)))
       (verbose "lift opt-lambda dispatch "(identifier-symbol #'id) " => " (identifier-symbol lambda-id))
       (xform-wrap-source
        ['%#begin (xform-wrap-source
                   ['%#define-values [lambda-id] (compile-e self #'lambda-expr)]
                   stx)
                  (lift-top-lambda-define-values%
                   self
                   (xform-wrap-source
                    ['%#define-values [#'id] new-case-lambda-expr]
                    stx))]
        stx)))))
    ((_ (id) expr)
     (and (identifier? #'id)
          (kw-lambda-expr? #'expr))
     (ast-case #'expr ()
       ((_ (((get-kws) (_ (((main) main-impl)) get-kws-impl)))
           kw-dispatch)
        (let* ((get-kws-id
                (make-symbol (stx-e #'id) "__" (kw-lambda-dispatch-name (stx-e #'get-kws) "@")))
               (get-kws-id
                (core-quote-syntax get-kws-id (stx-source stx)))
               (main-id
                (make-symbol (stx-e #'id) "__" (kw-lambda-dispatch-name (stx-e #'main) "%")))
               (main-id
                (core-quote-syntax main-id (stx-source stx)))
               (_ (core-bind-runtime! get-kws-id))
               (_ (core-bind-runtime! main-id))
               (new-kw-dispatch
                (apply-expression-subst #'kw-dispatch id: #'get-kws new-id: get-kws-id))
               (new-get-kws
                (apply-expression-subst #'get-kws-impl id: #'main new-id: main-id)))
          (verbose "lift kw-lambda dispatch " (identifier-symbol #'id)
                   " => " (identifier-symbol get-kws-id)
                   " => " (identifier-symbol main-id))
          (xform-wrap-source
           ['%#begin (lift-top-lambda-define-values%
                      self
                      (xform-wrap-source
                       ['%#define-values [main-id] #'main-impl]
                       stx))
                     (xform-wrap-source
                      ['%#define-values [get-kws-id] new-get-kws]
                      stx)
                     (xform-wrap-source
                      ['%#define-values [#'id] new-kw-dispatch]
                      stx)]
           stx)))))
    ((_ hd expr)
     (xform-wrap-source
      ['%#define-values #'hd (compile-e self #'expr)]
      stx))))

(def (lift-top-lambda-let-values% self stx)
  (def (bind-e id expr (compile? #t))
    [[id] (if compile? (compile-e self expr) expr)])

  (def (compile-bindings bindings)
    (let lp ((rest bindings) (lift1 []) (lift2 []) (bind []))
      (match rest
        ([hd . rest]
         (ast-case hd ()
           (((id) expr)
            (and (identifier? #'id)
                 (case-lambda-expr? #'expr))
            (ast-case #'expr ()
              ((_ . clauses)
               (andmap dispatch-lambda-form? #'clauses)
               (lp rest lift1 lift2 (cons (bind-e #'id #'expr #f) bind)))
              ((_ . clauses)
               (let* (((values ids impls clauses)
                       (lift-case-lambda-clauses stx #'id #'clauses #t))
                      (_ (for-each core-bind-runtime! ids))
                      (xbind (map bind-e ids impls))
                      (expr* (xform-wrap-source
                              ['%#case-lambda clauses ...]
                              #'case-lambda-expr))
                      (bind* (bind-e #'id expr* #f)))
                 (verbose "lift case-lambda clauses " (identifier-symbol #'id) " => " (map identifier-symbol ids))
                 (lp rest lift1 (foldl cons lift2 xbind) (cons bind* bind))))))
           (((id) expr)
            (and (identifier? #'id)
                 (opt-lambda-expr? #'expr))
            (ast-case #'expr ()
              ((_ (((xid) lambda-expr)) case-lambda-expr)
               (let* ((lambda-id (generate-compiler-lifted-id (stx-e #'id)))
                      (lambda-id (core-quote-syntax lambda-id (stx-source stx)))
                      (_ (core-bind-runtime! lambda-id))
                      (new-case-lambda-expr
                       (apply-expression-subst #'case-lambda-expr id: #'xid new-id: lambda-id)))
                 (verbose "lift opt-lambda dispatch "(identifier-symbol #'id) " => " (identifier-symbol lambda-id))
                 (lp (cons (bind-e #'id new-case-lambda-expr #f) rest)
                     (cons (bind-e lambda-id #'lambda-expr) lift1)
                     lift2 bind)))))
           ((hd expr)
            (lp rest lift1 lift2 (cons [#'hd (compile-e self #'expr)] bind)))))
        (else
         (values (reverse lift1)
                 (reverse lift2)
                 (reverse bind))))))

  (def (lift-kw-lambda? bind)
    (ast-case bind ()
      (((id) expr)
       (and (identifier? #'id) (kw-lambda-expr? #'expr)))
      (_ #f)))

  (def (lift-kw-lambda-bindings bindings)
    (let lp ((rest bindings) (lift1 []) (lift2 []) (bind []))
      (match rest
        ([hd . rest]
         (ast-case hd ()
           (((id) expr)
            (and (identifier? #'id)
                 (kw-lambda-expr? #'expr))
            (ast-case #'expr ()
              ((_ (((get-kws) (_ (((main) main-impl)) get-kws-impl)))
                  kw-dispatch)
               (let* ((get-kws-id
                       (generate-compiler-lifted-id (stx-e #'id)))
                      (get-kws-id
                       (core-quote-syntax get-kws-id (stx-source stx)))
                      (main-id
                       (generate-compiler-lifted-id (stx-e #'id)))
                      (main-id
                       (core-quote-syntax main-id (stx-source stx)))
                      (_ (core-bind-runtime! get-kws-id))
                      (_ (core-bind-runtime! main-id))
                      (new-kw-dispatch
                       (apply-expression-subst #'kw-dispatch id: #'get-kws new-id: get-kws-id))
                      (new-get-kws
                       (apply-expression-subst #'get-kws-impl id: #'main new-id: main-id)))
                 (verbose "lift kw-lambda dispatch " (identifier-symbol #'id)
                          " => " (identifier-symbol get-kws-id)
                          " => " (identifier-symbol main-id))
                 (lp rest
                     (cons (bind-e main-id #'main-impl #f) lift1)
                     (cons (bind-e get-kws-id new-get-kws #f) lift2)
                     (cons (bind-e #'id new-kw-dispatch #f) bind))))))
           ((hd expr)
            (lp rest lift1 lift2 (cons [#'hd #'expr] bind)))))
        (else
         (values (reverse lift1)
                 (reverse lift2)
                 (reverse bind))))))

  (ast-case stx ()
    ((_ (bind ...) body)
     (ormap lift-top-lambda-binding? #'(bind ...))
     (parameterize ((current-expander-context (make-local-context)))
       (if (ormap lift-kw-lambda? #'(bind ...))
         (let* (((values lift1 lift2 hd)
                 (lift-kw-lambda-bindings #'(bind ...)))
                (expr
                 (xform-wrap-source
                  ['%#let-values hd #'body]
                  stx))
                (expr
                 (xform-wrap-source
                  ['%#let-values lift2 expr]
                  stx))
                (expr
                 (xform-wrap-source
                  ['%#let-values lift1 expr]
                  stx)))
           (lift-top-lambda-let-values% self expr))
         (let* (((values lift1 lift2 hd)
                 (compile-bindings #'(bind ...)))
                (body (compile-e self #'body))
                (expr
                 (xform-wrap-source
                  ['%#let-values hd body]
                  stx))
                (expr
                 (if (null? lift2)
                   expr
                   (xform-wrap-source
                    ['%#let-values lift2 expr]
                    stx)))
                (expr
                 (if (null? lift1)
                   expr
                   (xform-wrap-source
                    ['%#let-values lift1 expr]
                    stx))))
           expr))))
    (_ (xform-let-values% self stx))))

(def (lift-top-lambda-letrec-values% self stx)
  (def (bind-e id expr (compile? #t))
    [[id] (if compile? (compile-e self expr) expr)])

  (def (compile-bindings rest)
    (let lp ((rest rest) (bind []))
      (match rest
        ([hd . rest]
         (ast-case hd ()
           (((id) expr)
            (and (identifier? #'id)
                 (case-lambda-expr? #'expr))
            (ast-case #'expr ()
              ((_ . clauses)
               (andmap dispatch-lambda-form? #'clauses)
               (lp rest (cons (bind-e #'id #'expr #f) bind)))
              ((_ . clauses)
               (let* (((values ids impls clauses)
                       (lift-case-lambda-clauses stx #'id #'clauses #t))
                      (_ (for-each core-bind-runtime! ids))
                      (xbind (map bind-e ids impls))
                      (expr* (xform-wrap-source
                              ['%#case-lambda clauses ...]
                              #'case-lambda-expr))
                      (bind* (bind-e #'id expr* #f)))
                 (verbose "lift case-lambda clauses " (identifier-symbol #'id) " => " (map identifier-symbol ids))
                 (lp rest (cons bind* (foldl cons bind xbind)))))))
           (((id) expr)
            (and (identifier? #'id)
                 (opt-lambda-expr? #'expr))
            (ast-case #'expr ()
              ((_ (((xid) lambda-expr)) case-lambda-expr)
               (let* ((lambda-id (generate-compiler-lifted-id (stx-e #'id)))
                      (lambda-id (core-quote-syntax lambda-id (stx-source stx)))
                      (_ (core-bind-runtime! lambda-id))
                      (new-case-lambda-expr
                       (apply-expression-subst #'case-lambda-expr id: #'xid new-id: lambda-id)))
                 (verbose "lift opt-lambda dispatch "(identifier-symbol #'id) " => " (identifier-symbol lambda-id))
                 (lp (cons (bind-e #'id new-case-lambda-expr #f) rest)
                     (cons (bind-e lambda-id #'lambda-expr) bind))))))
           (((id) expr)
            (and (identifier? #'id)
                 (kw-lambda-expr? #'expr))
            (ast-case #'expr ()
              ((_ (((get-kws) (_ (((main) main-impl)) get-kws-impl)))
                  kw-dispatch)
               (let* ((get-kws-id
                       (generate-compiler-lifted-id (stx-e #'id)))
                      (get-kws-id
                       (core-quote-syntax get-kws-id (stx-source stx)))
                      (main-id
                       (generate-compiler-lifted-id (stx-e #'id)))
                      (main-id
                       (core-quote-syntax main-id (stx-source stx)))
                      (_ (core-bind-runtime! get-kws-id))
                      (_ (core-bind-runtime! main-id))
                      (new-kw-dispatch
                       (apply-expression-subst #'kw-dispatch id: #'get-kws new-id: get-kws-id))
                      (new-get-kws
                       (apply-expression-subst #'get-kws-impl id: #'main new-id: main-id)))
                 (verbose "lift kw-lambda dispatch " (identifier-symbol #'id)
                          " => " (identifier-symbol get-kws-id)
                          " => " (identifier-symbol main-id))
                 (lp (cons* (bind-e main-id #'main-impl #f)
                            (bind-e get-kws-id new-get-kws #f)
                            (bind-e #'id new-kw-dispatch #f)
                            rest)
                     bind)
                 ))))
           ((hd expr)
            (lp rest (cons [#'hd (compile-e self #'expr)] bind)))))
        (else
         (reverse bind)))))

  (ast-case stx ()
    ((form (bind ...) body)
     (ormap lift-top-lambda-binding? #'(bind ...))
     (parameterize ((current-expander-context (make-local-context)))
       (let ((hd (compile-bindings #'(bind ...)))
             (body (compile-e self #'body)))
         (xform-wrap-source
          [#'form hd body]
          stx))))
    (_ (xform-letrec-values% self stx))))

(def (lift-top-lambda-binding? bind)
  (ast-case bind ()
    (((id) expr)
     (and (identifier? #'id)
          (or (case-lambda-expr? #'expr)
              (opt-lambda-expr? #'expr)
              (kw-lambda-expr? #'expr))))
    (_ #f)))

;; Direct RHS tag guard for Pass 4 `lift-top-lambdas`:
;; `case-lambda-expr?` requires head `%#case-lambda`, while both `opt-lambda-expr?`
;; and `kw-lambda-expr?` require head `%#let-values`. When no single-id binding
;; has an RHS with either tag, lifting is provably impossible and we jump
;; straight to structural-sharing `xform-let*-values/frame` with zero `ast-case`.
(def (lift-top-lambda-rhs-candidate? expr)
  (declare (not safe))
  (let ((ee (compile-ast-e* expr)))
    (and (##pair? ee)
         (let ((tag (compile-ast-head-e (##car ee))))
           (or (##eq? tag '%#case-lambda)
               (##eq? tag '%#let-values))))))

(def (lift-top-lambda-binds-have-candidate? binds)
  (declare (not safe))
  (let lp ((rest binds))
    (cond
     ((##pair? rest)
      (let ((be (compile-ast-e* (##car rest))))
        (if (and (##pair? be)
                 (compile-single-binding-id (##car be))
                 (let ((r1 (compile-ast-e* (##cdr be))))
                   (and (##pair? r1)
                        (lift-top-lambda-rhs-candidate? (##car r1)))))
          #t
          (lp (##cdr rest)))))
     ((##null? rest) #f)
     (else
      (let ((re (compile-ast-e* rest)))
        (and (##pair? re) (lp re)))))))

(def (lift-top-lambda-define-values/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (hd (##car tail))
         (expr (##car (compile-ast-e* (##cdr tail)))))
    (if (and (compile-single-binding-id hd)
             (lift-top-lambda-rhs-candidate? expr))
      (lift-top-lambda-define-values% self stx)
      (let ((expr* (compile-e-fast self expr frame)))
        (if (##eq? expr* expr)
          stx
          (xform-wrap-source ['%#define-values hd expr*] stx))))))

(def (lift-top-lambda-let-values/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (binds (##car tail)))
    (if (lift-top-lambda-binds-have-candidate? binds)
      (lift-top-lambda-let-values% self stx)
      (xform-let-values/frame self stx e frame))))

(def (lift-top-lambda-letrec-values/frame self stx e frame)
  (let* ((tail (compile-ast-e* (##cdr e)))
         (binds (##car tail)))
    (if (lift-top-lambda-binds-have-candidate? binds)
      (lift-top-lambda-letrec-values% self stx)
      (xform-letrec-values/frame self stx e frame))))

;; Register 4-arg `(self stx e frame)` handlers in lock-free CAS registry.
(register-compile-frame-handler! collect-type-define-values% collect-type-define-values/frame)
(register-compile-frame-handler! collect-type-begin-annotation% collect-type-begin-annotation/frame)
(register-compile-frame-handler! collect-type-lambda% collect-type-lambda/frame)
(register-compile-frame-handler! collect-type-case-lambda% collect-type-case-lambda/frame)
(register-compile-frame-handler! collect-type-let-values% collect-type-let-values/frame)
(register-compile-frame-handler! collect-type-letrec-values% collect-type-letrec-values/frame)
(register-compile-frame-handler! collect-top-level-type-let-values% collect-top-level-type-let-values/frame)
(register-compile-frame-handler! collect-top-level-type-letrec-values% collect-top-level-type-letrec-values/frame)
(register-compile-frame-handler! collect-type-setq% collect-type-setq/frame)
(register-compile-frame-handler! apply-path-type-if% apply-path-type-if/frame)
(register-compile-frame-handler! refine-type-define-values% refine-type-define-values/frame)
(register-compile-frame-handler! refine-type-let-values% refine-type-let-values/frame)
(register-compile-frame-handler! refine-type-letrec-values% refine-type-letrec-values/frame)
(register-compile-frame-handler! refine-type-lambda% refine-type-lambda/frame)
(register-compile-frame-handler! refine-type-case-lambda% refine-type-case-lambda/frame)
(register-compile-frame-handler! lift-top-lambda-define-values% lift-top-lambda-define-values/frame)
(register-compile-frame-handler! lift-top-lambda-let-values% lift-top-lambda-let-values/frame)
(register-compile-frame-handler! lift-top-lambda-letrec-values% lift-top-lambda-letrec-values/frame)
