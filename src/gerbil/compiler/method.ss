;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler compilation methods
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core/expander"
        "../expander"
        "base")
(export #t)

;;; Overview of compilation methods
;;; ------------------------------
;;; A pass is an object. Its slots hold the traversal state and its methods are
;;; keyed by the head of each expanded form. For example, when compile-e visits
;;; (%#if test yes no), it calls the receiver's %#if method with the receiver
;;; and the entire syntax object.
;;;
;;; The handler decides which children to visit. A query may inspect only the
;;; last form of a sequence. A collector usually visits every child for its
;;; effects. A transform returns a replacement syntax object with the original
;;; source location. Choose the inherited defaults below to match that result
;;; convention.
;;;
;;; To follow a pass, start at its defcompile-method table. Look up omitted
;;; forms in the superclasses, then follow compile-e calls in the selected
;;; handler. A recursive call with an explicit receiver can change the facts in
;;; scope for just one subtree.
;;;
;;; For example, compare the handlers for the same form in compile.ss
;;;
;;;   (%#if test (%#quote 1) (%#quote 2))
;;;
;;; apply-count-values calls count-values-if%. It skips the test and returns
;;; 1 because both branches produce one value. apply-generate-runtime calls
;;; generate-runtime-if% and emits code for the test and both branches.
;;; A query that skips the test makes no claim about its effects.
;;;
;;; For the order of the passes, start with compile-top-module in driver.ss.
;;; optimize! and check-source in optimize.ss coordinate verification and
;;; rewriting. The generators in compile.ss consume the resulting tree.

;;; current compilation method instance
(def current-compile-method
  (make-parameter #f))

;; context propagation
(defrule (with-context stx expr)
  (cond
   ((stx-source stx)
    => (lambda (source)
         (parameterize ((current-compile-context
                         (cons `(@ ,source) (or (current-compile-context) []))))
           expr)))
   (else expr)))

;;; compilation method application
;; Use the dynamically installed pass for the one-argument form. Both entries
;; push the current source location while the handler runs so nested diagnostics
;; retain their context.
(def* compile-e
  ((stx)
   (when __DEBUG-COMPILE
     (displayln "@compile " (syntax->datum stx)))
   (let (self (current-compile-method))
     (cond
      ((method-ref self (stx-car-e stx))
       => (lambda (method) (declare (not safe)) (with-context stx (method self stx))))
      (else
       (error "missing method" self (stx-car-e stx) (syntax->datum stx))))))
  ((self stx)
   (when __DEBUG-COMPILE
     (displayln "@compile " (syntax->datum stx)))
   (cond
    ((method-ref self (stx-car-e stx))
     => (lambda (method) (declare (not safe)) (with-context stx (method self stx))))
    (else
     (error "missing method" self (stx-car-e stx) (syntax->datum stx))))))

(def (stx-car-e stx)
  (stx-e (car (:- (stx-e stx) :pair))))

;;; compilation method definitions
;; Expand after defclass so forwarded keywords see inherited slot contracts too.
(defsyntax (defcompile-method-apply stx)
  (def (method-formals args klass)
    (syntax-case args ()
      ((key arg . rest)
       (and (stx-keyword? #'key) (identifier? #'arg))
       (let (contract (!class-slot-contract klass (keyword->symbol (stx-e #'key))))
         (cons* #'key
                (syntax-case contract (: :?)
                  ((: type)  #'(arg : type))
                  ((:? type) #'(arg :? type))
                  (_ #'arg))
                (method-formals #'rest klass))))
      ((arg . rest) (cons #'arg (method-formals #'rest klass)))
      (() [])))

  (syntax-case stx ()
    ((_ (apply-method arg ...) klass bind-methods!)
     (with-syntax (((formal ...) (method-formals #'(arg ...) (syntax-local-value #'klass))))
       #'(def (apply-method stx formal ...)
           (force bind-methods!)
           (let (self (klass arg ...))
             (parameterize ((current-compile-method self))
               (compile-e self stx))))))))

;; Define a pass class and an optional entry procedure. The first use installs
;; inherited methods before local overrides and seals the resulting dispatch
;; table. A #f entry leaves instantiation to another pass.
(defsyntax (defcompile-method stx)
  (def (bind-methods-id klass)
    (stx-identifier klass klass "-bind-methods!"))

  (def (expand entry klass slots options methods)
    (with-syntax* (((name super ...) (if (identifier? klass) [klass] klass))
                   (slots slots)
                   ((option ...) options)
                   (((method implementation) ...) methods)
                   (bind! (bind-methods-id #'name))
                   ((super-bind! ...) (map bind-methods-id #'(super ...)))
                   (descriptor (stx-identifier #'name #'name "::t"))
                   (apply-definition
                    (if entry
                      (with-syntax ((entry entry))
                        #'(defcompile-method-apply entry name bind!))
                      #'(begin))))
      #'(begin
          (defclass (name super ...) slots option ...)
          (def bind!
            (delay-atomic
              (begin
                (force super-bind!) ...
                (bind-method! descriptor 'method implementation) ...
                (seal-class! descriptor))))
          apply-definition)))

  (syntax-case stx ()
    ((_ #f klass slots . methods)
     (expand #f #'klass #'slots [] #'methods))
    ((_ (name arg ...) klass slots . methods)
     (syntax-case #'methods ()
       ((final: . rest) (expand #'(name arg ...) #'klass #'slots #'(final: #t) #'rest))
       (_ (expand #'(name arg ...) #'klass #'slots [] #'methods))))))

;;; some primitive method mixins
;; Collectors can ignore a whole subtree by returning void here.
(def (void-method self stx)
  #!void)

;; Queries use #f to report no match or no available evidence.
(def (false-method self stx)
  #f)

;; A search can stop at this form without looking at its children.
(def (true-method self stx)
  #t)

;; Preserve the exact syntax object, including its marks and source.
(def (identity-method self stx)
  stx)

;; Ignore expression forms by default. Override the terminals that contribute to
;; the collection.
(defcompile-method #f ::void-expression ()
  (%#begin-annotation        void-method)
  (%#lambda                       void-method)
  (%#case-lambda                  void-method)
  (%#let-values              void-method)
  (%#letrec-values           void-method)
  (%#letrec*-values          void-method)
  (%#quote                   void-method)
  (%#quote-syntax            void-method)
  (%#call                    void-method)
  (%#call-unchecked          void-method)
  (%#if                      void-method)
  (%#ref                     void-method)
  (%#set!                    void-method)
  (%#struct-instance?        void-method)
  (%#struct-direct-instance? void-method)
  (%#struct-ref              void-method)
  (%#struct-set!             void-method)
  (%#struct-direct-ref       void-method)
  (%#struct-direct-set!      void-method)
  (%#struct-unchecked-ref    void-method)
  (%#struct-unchecked-set!   void-method))

;; Ignore module directives and definitions, including their bodies.
(defcompile-method #f ::void-special-form ()
  (%#begin          void-method)
  (%#begin-syntax   void-method)
  (%#begin-foreign  void-method)
  (%#module         void-method)
  (%#import         void-method)
  (%#export         void-method)
  (%#provide        void-method)
  (%#extern         void-method)
  (%#define-values  void-method)
  (%#define-syntax  void-method)
  (%#define-alias   void-method)
  (%#define-runtime void-method)
  (%#declare        void-method))

;; Combine both sets of no-op handlers for a selective visitor.
(defcompile-method #f (::void ::void-special-form ::void-expression) ())

;; Traverse expression bodies for side effects, skipping literals and references.
(defcompile-method #f (::walk-expression ::void-expression) ()
  (%#begin                   apply-begin%)
  (%#begin-annotation        apply-begin-annotation%)
  (%#lambda                  apply-body-lambda%)
  (%#case-lambda             apply-body-case-lambda%)
  (%#let-values              apply-body-let-values%)
  (%#letrec-values           apply-body-let-values%)
  (%#letrec*-values          apply-body-let-values%)
  (%#call                    apply-operands)
  (%#call-unchecked          apply-operands)
  (%#if                      apply-operands)
  (%#set!                    apply-body-setq%)
  (%#struct-instance?        apply-operands)
  (%#struct-direct-instance? apply-operands)
  (%#struct-ref              apply-operands)
  (%#struct-set!             apply-operands)
  (%#struct-direct-ref       apply-operands)
  (%#struct-direct-set!      apply-operands)
  (%#struct-unchecked-ref    apply-operands)
  (%#struct-unchecked-set!   apply-operands))

;; Give expression queries a negative default for unhandled terminals.
(defcompile-method #f ::false-expression ()
  (%#begin-annotation        false-method)
  (%#lambda                       false-method)
  (%#case-lambda                  false-method)
  (%#let-values              false-method)
  (%#letrec-values           false-method)
  (%#letrec*-values          false-method)
  (%#quote                   false-method)
  (%#quote-syntax            false-method)
  (%#call                    false-method)
  (%#call-unchecked          false-method)
  (%#if                      false-method)
  (%#ref                     false-method)
  (%#set!                    false-method)
  (%#struct-instance?        false-method)
  (%#struct-direct-instance? false-method)
  (%#struct-ref              false-method)
  (%#struct-set!             false-method)
  (%#struct-direct-ref       false-method)
  (%#struct-direct-set!      false-method)
  (%#struct-unchecked-ref    false-method)
  (%#struct-unchecked-set!   false-method))

;; Give module-level queries the same negative default.
(defcompile-method #f ::false-special-form ()
  (%#begin          false-method)
  (%#begin-syntax   false-method)
  (%#begin-foreign  false-method)
  (%#module         false-method)
  (%#import         false-method)
  (%#export         false-method)
  (%#provide        false-method)
  (%#extern         false-method)
  (%#define-values  false-method)
  (%#define-syntax  false-method)
  (%#define-alias   false-method)
  (%#define-runtime false-method)
  (%#declare        false-method))

;; Start a query at any form and opt into descent one terminal at a time.
(defcompile-method #f (::false ::false-special-form ::false-expression) ())

;; Leave expression subtrees intact unless the pass overrides their head.
(defcompile-method #f ::identity-expression ()
  (%#begin-annotation        identity-method)
  (%#lambda                       identity-method)
  (%#case-lambda                  identity-method)
  (%#let-values              identity-method)
  (%#letrec-values           identity-method)
  (%#letrec*-values          identity-method)
  (%#quote                   identity-method)
  (%#quote-syntax            identity-method)
  (%#call                    identity-method)
  (%#call-unchecked          identity-method)
  (%#if                      identity-method)
  (%#ref                     identity-method)
  (%#set!                    identity-method)
  (%#struct-instance?        identity-method)
  (%#struct-direct-instance? identity-method)
  (%#struct-ref              identity-method)
  (%#struct-set!             identity-method)
  (%#struct-direct-ref       identity-method)
  (%#struct-direct-set!      identity-method)
  (%#struct-unchecked-ref    identity-method)
  (%#struct-unchecked-set!   identity-method))

;; Preserve declarations and phase boundaries as indivisible forms.
(defcompile-method #f ::identity-special-form ()
  (%#begin          identity-method)
  (%#begin-syntax   identity-method)
  (%#begin-foreign  identity-method)
  (%#module         identity-method)
  (%#import         identity-method)
  (%#export         identity-method)
  (%#provide        identity-method)
  (%#extern         identity-method)
  (%#define-values  identity-method)
  (%#define-syntax  identity-method)
  (%#define-alias   identity-method)
  (%#define-runtime identity-method)
  (%#declare        identity-method))

;; An identity pass also preserves nested modules without visiting them.
(defcompile-method #f (::identity ::identity-special-form ::identity-expression) ())

;; Inspect module binding heads without descending into their initializers.
(defcompile-method (apply-module-proof-definitions visit: visit)
  (::module-proof-definitions ::void)
  ((visit : (Fn (:t :t) :t)))
  (%#begin         apply-begin%)
  (%#module        apply-module%)
  (%#begin-syntax  apply-begin-syntax%)
  (%#begin-annotation apply-begin-annotation%)
  (%#define-values visit-proof-define-values%)
  (%#set!          visit-proof-setq%))

;; Pass the full binding pattern and its producer together. The consumer decides
;; how to treat multiple names.
(def (visit-proof-define-values% (self :- ::module-proof-definitions) stx)
  (ast-case stx ()
    ((_ hd rhs) (self.visit #'hd #'rhs))))

;; Present an assignment as another possible producer for a single binding,
;; using the same head shape as a definition.
(def (visit-proof-setq% (self :- ::module-proof-definitions) stx)
  (ast-case stx ()
    ((_ id rhs) (self.visit [#'id] #'rhs))))

(def (visit-proof-bindings visit hd rhs)
  (stx-for-each
   (lambda (id)
     (when (identifier? id)
       (visit (identifier-symbol id) rhs)))
   hd))

;; The full walk also follows initializers and finds local bindings.
(defcompile-method (apply-collect-proof-bindings visit: visit)
  (::collect-proof-bindings ::walk-expression ::module-proof-definitions)
  ()
  (%#define-syntax   apply-define-syntax%)
  (%#define-values   collect-proof-define-values%)
  (%#set!            collect-proof-setq%)
  (%#let-values      collect-proof-let-values%)
  (%#letrec-values   collect-proof-let-values%)
  (%#letrec*-values  collect-proof-let-values%))

;; Report the definition, then find further bindings inside its initializer.
(def (collect-proof-define-values% self stx)
  (visit-proof-define-values% self stx)
  (apply-define-values% self stx))

;; Report the new value and visit the expression that computes it.
(def (collect-proof-setq% self stx)
  (visit-proof-setq% self stx)
  (apply-body-setq% self stx))

;; Report all local producers before descending so the consumer sees an entire
;; recursive group together.
(def (collect-proof-let-values% (self :- ::collect-proof-bindings) stx)
  (ast-case stx ()
    ((_ ((hd rhs) ...) body)
     (begin
       (for-each self.visit #'(hd ...) #'(rhs ...))
       (apply-body-let-values% self stx)))))

;;; Source to Source transforms
;; Rebuild compound expressions recursively. Binding forms extend the local
;; environment and leaves keep their original syntax.
(defcompile-method #f ::basic-xform-expression ()
  (%#begin-annotation        xform-begin-annotation%)
  (%#lambda                       xform-lambda%)
  (%#case-lambda                  xform-case-lambda%)
  (%#let-values              xform-let-values%)
  (%#letrec-values           xform-letrec-values%)
  (%#letrec*-values          xform-letrec-values%)
  (%#quote                   identity-method)
  (%#quote-syntax            identity-method)
  (%#call                    xform-operands)
  (%#call-unchecked          xform-operands)
  (%#if                      xform-operands)
  (%#ref                     identity-method)
  (%#set!                    xform-setq%)
  (%#struct-instance?        xform-operands)
  (%#struct-direct-instance? xform-operands)
  (%#struct-ref              xform-operands)
  (%#struct-set!             xform-operands)
  (%#struct-direct-ref       xform-operands)
  (%#struct-direct-set!      xform-operands)
  (%#struct-unchecked-ref    xform-operands)
  (%#struct-unchecked-set!   xform-operands))

;; Extend expression rewriting to modules and definitions. Other directives pass
;; through unchanged.
(defcompile-method #f (::basic-xform ::basic-xform-expression ::identity) ()
  (%#begin          xform-begin%)
  (%#begin-syntax   xform-begin-syntax%)
  (%#module         xform-module%)
  (%#define-values  xform-define-values%)
  (%#define-syntax  xform-define-syntax%))


;;; Common definitions for compile methods
;;; applicative methods: the method is applied to the AST to extract a value,
;;; possibly by side effect.
;; Visit the sequence in source order so later forms see earlier updates.
(def (apply-begin% self stx)
  (ast-case stx ()
    ((_ . body)
     (for-each (cut compile-e self <>) (stx-e #'body)))))

;; Only the last form supplies the value of a sequence.
(def (apply-last-begin% self stx)
  (ast-case stx ()
    ((_ . body)
     (compile-e self (last #'body)))))

;; Resolve the enclosed forms one phase above the enclosing body.
(def (apply-begin-syntax% self stx)
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (apply-begin% self stx)))

;; Visit the expanded code stored in the nested module's own context.
(def (apply-module% self stx)
  (ast-case stx ()
    ((_ id . body)
     (let* ((ctx (compile-syntax-local-e #'id))
            (ctx-stx (module-context-code ctx)))
       (parameterize ((current-expander-context ctx))
         (compile-e self ctx-stx))))))

;; Delegate to the annotated expression without interpreting the metadata.
(def (apply-begin-annotation% self stx)
  (ast-case stx ()
    ((_ ann expr)
     (compile-e self #'expr))))

;; Visit the initializer once, regardless of how many names it binds.
(def (apply-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (compile-e self #'expr))))

;; A syntax binding is visible here, but its initializer runs one phase up.
(def (apply-define-syntax% self stx)
  (ast-case stx ()
    ((_ id expr)
     (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
       (compile-e self #'expr)))))

;; Visit the body with the current receiver, skipping the formal list.
(def (apply-body-lambda% self stx)
  (ast-case stx ()
    ((_ hd body)
     (compile-e self #'body))))

;; Visit each arm separately, in dispatch order.
(def (apply-body-case-lambda% self stx)
  (ast-case stx ()
    ((_ (hd body) ...)
     (for-each (cut compile-e self <>) #'(body ...)))))

;; Visit every initializer and then the body, ignoring the binding patterns.
(def (apply-body-let-values% self stx)
  (ast-case stx ()
    ((_ ((hd expr) ...) body)
     (for-each (cut compile-e self <>) #'(expr ... body)))))

;; A result query can skip the initializers and inspect the final body form.
(def (apply-body-last-let-values% self stx)
  (ast-case stx ()
    ((_ bind . body)
     (compile-e self (last #'body)))))

;; Inspect the assigned value. A pass that needs the target must override this
;; handler.
(def (apply-body-setq% self stx)
  (ast-case stx ()
    ((_ id expr)
     (compile-e self #'expr))))

;; Treat every field after the head as an expression, including a call's
;; operator.
(def (apply-operands self stx)
  (ast-case stx ()
    ((_ rands ...)
     (for-each (cut compile-e self <>) #'(rands ...)))))

;; source to source transforms
(def (xform-wrap-source stx src-stx)
  (stx-wrap-source stx (stx-source src-stx)))

(def (xform-wrap-apply stx src-stx ctx)
  (compile-e ctx (xform-wrap-source stx src-stx)))

;; Rewrite the forms in order and keep the enclosing sequence's source.
(def (xform-begin% self stx)
  (ast-case stx ()
    ((_ . forms)
     (let (forms (map (cut compile-e self <>) #'forms))
       (xform-wrap-source
        ['%#begin forms ...]
        stx)))))

;; Rewrite transformer code under the phase used to resolve its identifiers.
(def (xform-begin-syntax% self stx)
  (ast-case stx ()
    ((_ . forms)
     (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
       (let (forms (map (cut compile-e self <>) #'forms))
         (xform-wrap-source
          ['%#begin-syntax forms ...]
          stx))))))

;; Update the nested context as well as the returned syntax. Later passes can
;; enter the module through either representation.
(def (xform-module% self stx)
  (ast-case stx ()
    ((_ id . body)
     (let* ((ctx (compile-syntax-local-e #'id))
            (code (module-context-code ctx))
            (code
             (parameterize ((current-expander-context ctx))
               (compile-e self code))))
       (set! (module-context-code ctx)
         code)
       (xform-wrap-source
        ['%#module #'id code]
        stx)))))

;; Preserve the binding pattern while transforming its initializer.
(def (xform-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (let (expr (compile-e self #'expr))
       (xform-wrap-source
        ['%#define-values #'hd expr]
        stx)))))

;; Keep the syntax name at its original phase and rewrite its transformer one
;; phase higher.
(def (xform-define-syntax% self stx)
  (ast-case stx ()
    ((_ id expr)
     (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
       (let (expr (compile-e self #'expr))
         (xform-wrap-source
          ['%#define-syntax #'id expr]
          stx))))))

;; Retain the annotation verbatim around the rewritten child.
(def (xform-begin-annotation% self stx)
  (ast-case stx ()
    ((_ ann expr)
     (let (expr (compile-e self #'expr))
       (xform-wrap-source
        ['%#begin-annotation #'ann expr]
        stx)))))

;; Make all formal bindings local for the duration of this body.
(def (xform-lambda% self stx)
  (ast-case stx ()
    ((_ hd . body)
     (parameterize ((current-compile-local-env (xform-let-locals #'hd)))
       (let (body (map (cut compile-e self <>) #'body))
         (xform-wrap-source
          ['%#lambda #'hd body ...]
          stx))))))

;; Each arity has its own formals. Restore the outer environment between arms.
(def (xform-case-lambda% self stx)
  (def (clause-e clause)
    (ast-case clause ()
      ((hd . body)
       (parameterize ((current-compile-local-env (xform-let-locals #'hd)))
         (let (body (map (cut compile-e self <>) #'body))
           [#'hd body ...])))))

  (ast-case stx ()
    ((_ . clauses)
     (let (clauses (map clause-e #'clauses))
       (xform-wrap-source
        ['%#case-lambda clauses ...]
        stx)))))

;; Parallel initializers all see the outer environment. A pass may supply a
;; separate receiver for facts that become valid only in the body.
(def (xform-let-values% self stx (inner self))
  (ast-case stx ()
    ((form ((hd expr) ...) . body)
     (with-syntax (((expr ...) (map (cut compile-e self <>) #'(expr ...))))
       (parameterize ((current-compile-local-env (xform-let-locals #'(hd ...))))
         (with-syntax ((body (map (cut compile-e inner <>) #'body)))
           (xform-wrap-source
            #'(form ((hd expr) ...) . body)
            stx)))))))

;; Recursive names are in scope in every initializer and in the body. Preserve
;; the original head so initialization order stays intact.
(def (xform-letrec-values% self stx)
  (ast-case stx ()
    ((form ((hd expr) ...) . body)
     (parameterize ((current-compile-local-env (xform-let-locals #'(hd ...))))
       (with-syntax (((expr ...) (map (cut compile-e self <>) #'(expr ...))))
         (with-syntax ((body (map (cut compile-e self <>) #'body)))
           (xform-wrap-source
            #'(form ((hd expr) ...) . body)
            stx)))))))

;; Flatten binding patterns, including dotted rest arguments, into the runtime
;; names visible to a nested transform.
(def (xform-let-locals bindings)
  (def (flatten maybe-lst)
    (if (identifier? maybe-lst)
      [maybe-lst]
      (let loop ((rest maybe-lst) (result []))
        (ast-case rest ()
          ((hd . rest)
           (loop #'rest (foldl cons result (flatten #'hd))))
          (id
           (identifier? #'id)
           (cons #'id result))
          (_ result)))))

  (let loop ((rest (flatten bindings)) (locals (current-compile-local-env)))
    (match rest
      ([(? identifier? id) . rest]
       (loop rest (cons (identifier-symbol id) locals)))
      ((? identifier? id)
       (cons (identifier-symbol id) locals))
      (_ locals))))

;; Keep the head and rewrite each expression in its original position.
(def (xform-operands self stx)
  (ast-case stx ()
    ((form . rands)
     (let (rands (map (cut compile-e self <>) #'rands))
       (xform-wrap-source
        [#'form rands ...]
        stx)))))

;; Ordinary calls include their operator in the operand traversal.
(def xform-call% xform-operands)

;; Leave the target identifier in place and rewrite the value being stored.
(def (xform-setq% self stx)
  (ast-case stx ()
    ((_ id expr)
     (let (expr (compile-e self #'expr))
       (xform-wrap-source
        ['%#set! #'id expr]
        stx)))))
