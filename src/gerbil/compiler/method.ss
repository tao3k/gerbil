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
(extern namespace: #f symbolic-table-ref specialize-class __mop-method-epoch)

;;; Overview of compilation methods
;;; ------------------------------
;;; Compilation methods are classes that can make a pass over an AST
;;; of Gerbil code.
;;;
;;; After expansion, and during compilation, ASTs are normalized to have
;;; a terminal "macro" symbol at the head.
;;; Compilation method instances can then be applied to them to produce
;;; an arbitrary value or another AST.
;;;
;;; Compilation methods are defined with defcompile-method (see below)
;;; which creates a "method" object, initialized with the parameters of
;;; the transfor.
;;; Method implementations (one for each terminal macro the pass can process)
;;; are dispatched with compile-e. The signature accepts a single value, the
;;; syntax object to be processed.

;;; current compilation method instance & pass dispatch frame
(def current-compile-method
  (make-parameter #f))

;; Thread-local pass dispatch frame `#(klass-type dispatch-tab sealed? mop-ep ctx-stack)`.
;; Enables O(1) direct `symbolic-table-ref` method dispatch (when exact class matches and
;; either sealed or `__mop-method-epoch` unchanged) plus zero-allocation source-context
;; stack push/pop on every AST node without `parameterize`.
(def current-compile-pass-frame
  (make-parameter #f))

;; context propagation (retained as macro for any direct callers outside `compile-e`)
(defrule (with-context stx expr)
  (cond
   ((stx-source stx)
    => (lambda (source)
         (let ((stk (current-compile-context-stack)))
           (if stk
             (begin
               (compile-context-stack-push! stk source)
               (let ((res expr))
                 (compile-context-stack-pop! stk)
                 res))
             (parameterize ((current-compile-context
                             (cons `(@ ,source) (or (current-compile-context) []))))
               expr)))))
   (else expr)))

(def (compile-e-dispatch self tag frame)
  (declare (not safe))
  (if (and frame
           (##eq? (##structure-type self) (##vector-ref frame 0))
           (or (##vector-ref frame 2)
               (##fx= (##vector-ref frame 3) (__mop-method-epoch))))
    (symbolic-table-ref (##vector-ref frame 1) tag #f)
    (method-ref self tag)))

(def (compile-e-apply self stx method frame)
  (declare (not safe))
  (let ((src (if (##pair? stx) #f (stx-source stx))))
    (if src
      (let ((stk (if frame (##vector-ref frame 4) (current-compile-context-stack))))
        (if stk
          (let* ((buf (##vector-ref stk 0))
                 (top (##vector-ref stk 1)))
            (if (##fx< top (##vector-length buf))
              (begin
                (##vector-set! buf top src)
                (##vector-set! stk 1 (##fx+ top 1))
                (let ((res (method self stx)))
                  (##vector-set! buf top #f)
                  (##vector-set! stk 1 top)
                  res))
              (begin
                (compile-context-stack-push! stk src)
                (let ((res (method self stx)))
                  (compile-context-stack-pop! stk)
                  res))))
          (parameterize ((current-compile-context
                          (cons `(@ ,src) (or (current-compile-context) []))))
            (method self stx))))
      (method self stx))))

(def (compile-e-fast self stx frame)
  (declare (not safe))
  (let* ((fast-ast? (and (##structure? stx)
                         (##eq? (##type-id (##structure-type stx)) 'gerbil#AST::t)))
         (e (cond
             ((##pair? stx) stx)
             (fast-ast? (&AST-e stx))
             (else (stx-e stx))))
         (hd (##car e))
         (tag (if (##symbol? hd) hd (stx-e hd)))
         (method
          (if (and frame
                   (##eq? (##structure-type self) (##vector-ref frame 0))
                   (or (##vector-ref frame 2)
                       (##fx= (##vector-ref frame 3) (__mop-method-epoch))))
            (symbolic-table-ref (##vector-ref frame 1) tag #f)
            (method-ref self tag))))
    (if method
      (cond
       ((##pair? stx)
        (method self stx))
       (fast-ast?
        (let ((src (&AST-source stx)))
          (if src
            (let ((stk (if frame (##vector-ref frame 4) (current-compile-context-stack))))
              (if stk
                (let* ((buf (##vector-ref stk 0))
                       (top (##vector-ref stk 1)))
                  (if (##fx< top (##vector-length buf))
                    (begin
                      (##vector-set! buf top src)
                      (##vector-set! stk 1 (##fx+ top 1))
                      (let ((res (method self stx)))
                        (##vector-set! buf top #f)
                        (##vector-set! stk 1 top)
                        res))
                    (begin
                      (compile-context-stack-push! stk src)
                      (let ((res (method self stx)))
                        (compile-context-stack-pop! stk)
                        res))))
                (compile-e-apply self stx method frame)))
            (method self stx))))
       (else
        (compile-e-apply self stx method frame)))
      (error "missing method" self tag (syntax->datum stx)))))

;;; compilation method application
(def* compile-e
  ((stx)
   (when __DEBUG-COMPILE
     (displayln "@compile " (syntax->datum stx)))
   (compile-e-fast (current-compile-method) stx (current-compile-pass-frame)))
  ((self stx)
   (when __DEBUG-COMPILE
     (displayln "@compile " (syntax->datum stx)))
   (compile-e-fast self stx (current-compile-pass-frame))))

(def (stx-car-e stx)
  (declare (not safe))
  (let* ((e (if (##pair? stx) stx (stx-e stx)))
         (hd (##car e)))
    (if (##symbol? hd) hd (stx-e hd))))

;;; compilation method definitions
(defsyntax (defcompile-method stx)
  (syntax-case stx ()
    ((_ compile-method klass slots . methods)
     (identifier? #'klass)
     #'(defcompile-method compile-method (klass) slots . methods))

    ((_ #f (klass super ...) slots (method implementation) ...)
     (with-syntax ((klass-bind-methods! (stx-identifier #'klass #'klass "-bind-methods!"))
                   ((super-bind-methods! ...)
                    (map (lambda (super) (stx-identifier super super "-bind-methods!"))
                         #'(super ...)))
                   (klass::t (stx-identifier #'klass #'klass "::t")))
       #'(begin
           (defclass (klass super ...) slots)
           (def klass-bind-methods!
             (delay-atomic
               (begin
                 (force super-bind-methods!) ...
                 (bind-method! klass::t 'method implementation) ...))))))

    ((_ (compile-method arg ...) (klass super ...) slots (method implementation) ...)
     (with-syntax ((klass-bind-methods! (stx-identifier #'klass #'klass "-bind-methods!"))
                   ((super-bind-methods! ...)
                    (map (lambda (super) (stx-identifier super super "-bind-methods!"))
                         #'(super ...)))
                   (klass::t (stx-identifier #'klass #'klass "::t")))
       #'(begin
           (defclass (klass super ...) slots)
           (def klass-bind-methods!
             (delay-atomic
               (begin
                 (force super-bind-methods!) ...
                 (bind-method! klass::t 'method implementation) ...)))
           (def (compile-method stx arg ...)
             (force klass-bind-methods!)
             (let* ((self (klass arg ...))
                    (ep (__mop-method-epoch))
                    (dtab (specialize-class klass::t))
                    (stk (or (current-compile-context-stack)
                             (make-compile-context-stack)))
                    (saved-top (##vector-ref stk 1))
                    (has-state? (##fx>= (##vector-length stk) 5))
                    (has-session? (##fx>= (##vector-length stk) 11))
                    (saved-le (and has-state? (##vector-ref stk 2)))
                    (saved-pt (and has-state? (##vector-ref stk 3)))
                    (saved-act (and has-state? (##vector-ref stk 4)))
                    (saved-st (and has-session? (##vector-ref stk 5)))
                    (saved-lt (and has-session? (##vector-ref stk 6)))
                    (saved-mut (and has-session? (##vector-ref stk 7)))
                    (saved-ov (and has-session? (##vector-ref stk 8)))
                    (saved-tc (and has-session? (##vector-ref stk 9)))
                    (saved-phi (and has-session? (##vector-ref stk 10)))
                    (frame (##vector klass::t dtab #f ep stk)))
               (when (and has-state? (not saved-act))
                 (##vector-set! stk 2 (current-compile-local-env))
                 (##vector-set! stk 3 (current-compile-path-type))
                 (##vector-set! stk 4 #t))
               (when has-session?
                 (##vector-set! stk 5 (current-compile-symbol-table))
                 (##vector-set! stk 6 (compile-unwrap-symtab (current-compile-local-type)))
                 (##vector-set! stk 7 (compile-unwrap-symtab (current-compile-mutators)))
                 (##vector-set! stk 8 (current-compile-optimizer-overlay))
                 (##vector-set! stk 9 (current-compile-type-changed?))
                 (##vector-set! stk 10 (current-expander-phi)))
               (unwind-protect
                 (parameterize ((current-compile-method self)
                                (current-compile-pass-frame frame)
                                (current-compile-context-stack stk))
                   (compile-e self stx))
                 (begin
                   (compile-context-stack-restore! stk saved-top)
                   (when has-state?
                     (##vector-set! stk 2 saved-le)
                     (##vector-set! stk 3 saved-pt)
                     (##vector-set! stk 4 saved-act))
                   (when has-session?
                     (##vector-set! stk 5 saved-st)
                     (##vector-set! stk 6 saved-lt)
                     (##vector-set! stk 7 saved-mut)
                     (##vector-set! stk 8 saved-ov)
                     (##vector-set! stk 9 saved-tc)
                     (##vector-set! stk 10 saved-phi)))))))))

    ((_ (compile-method arg ...) (klass super ...) slots final: (method implementation) ...)
     (with-syntax ((klass-bind-methods! (stx-identifier #'klass #'klass "-bind-methods!"))
                   ((super-bind-methods! ...)
                    (map (lambda (super) (stx-identifier super super "-bind-methods!"))
                         #'(super ...)))
                   (klass::t (stx-identifier #'klass #'klass "::t")))
       #'(begin
           (defclass (klass super ...) slots final: #t)
           (def klass-bind-methods!
             (delay-atomic
               (begin
                 (force super-bind-methods!) ...
                 (bind-method! klass::t 'method implementation) ...
                 (seal-class! klass::t)
                 (specialize-class klass::t))))
           (def (compile-method stx arg ...)
             (let* ((dtab (force klass-bind-methods!))
                    (self (klass arg ...))
                    (stk (or (current-compile-context-stack)
                             (make-compile-context-stack)))
                    (saved-top (##vector-ref stk 1))
                    (has-state? (##fx>= (##vector-length stk) 5))
                    (has-session? (##fx>= (##vector-length stk) 11))
                    (saved-le (and has-state? (##vector-ref stk 2)))
                    (saved-pt (and has-state? (##vector-ref stk 3)))
                    (saved-act (and has-state? (##vector-ref stk 4)))
                    (saved-st (and has-session? (##vector-ref stk 5)))
                    (saved-lt (and has-session? (##vector-ref stk 6)))
                    (saved-mut (and has-session? (##vector-ref stk 7)))
                    (saved-ov (and has-session? (##vector-ref stk 8)))
                    (saved-tc (and has-session? (##vector-ref stk 9)))
                    (saved-phi (and has-session? (##vector-ref stk 10)))
                    (frame (##vector klass::t dtab #t 0 stk)))
               (when (and has-state? (not saved-act))
                 (##vector-set! stk 2 (current-compile-local-env))
                 (##vector-set! stk 3 (current-compile-path-type))
                 (##vector-set! stk 4 #t))
               (when has-session?
                 (##vector-set! stk 5 (current-compile-symbol-table))
                 (##vector-set! stk 6 (compile-unwrap-symtab (current-compile-local-type)))
                 (##vector-set! stk 7 (compile-unwrap-symtab (current-compile-mutators)))
                 (##vector-set! stk 8 (current-compile-optimizer-overlay))
                 (##vector-set! stk 9 (current-compile-type-changed?))
                 (##vector-set! stk 10 (current-expander-phi)))
               (unwind-protect
                 (parameterize ((current-compile-method self)
                                (current-compile-pass-frame frame)
                                (current-compile-context-stack stk))
                   (compile-e self stx))
                 (begin
                   (compile-context-stack-restore! stk saved-top)
                   (when has-state?
                     (##vector-set! stk 2 saved-le)
                     (##vector-set! stk 3 saved-pt)
                     (##vector-set! stk 4 saved-act))
                   (when has-session?
                     (##vector-set! stk 5 saved-st)
                     (##vector-set! stk 6 saved-lt)
                     (##vector-set! stk 7 saved-mut)
                     (##vector-set! stk 8 saved-ov)
                     (##vector-set! stk 9 saved-tc)
                     (##vector-set! stk 10 saved-phi)))))))))))

;;; some primitive method mixins
(def (void-method self stx)
  #!void)

(def (false-method self stx)
  #f)

(def (true-method self stx)
  #t)

(def (identity-method self stx)
  stx)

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

(defcompile-method #f (::void ::void-special-form ::void-expression) ())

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

(defcompile-method #f (::false ::false-special-form ::false-expression) ())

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

(defcompile-method #f (::identity ::identity-special-form ::identity-expression) ())

;;; Source to Source transforms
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

(defcompile-method #f (::basic-xform ::basic-xform-expression ::identity) ()
  (%#begin          xform-begin%)
  (%#begin-syntax   xform-begin-syntax%)
  (%#module         xform-module%)
  (%#define-values  xform-define-values%)
  (%#define-syntax  xform-define-syntax%))


;;; Common definitions for compile methods
;;; applicative methods: the method is applied to the AST to extract a value,
;;; possibly by side effect.
(def (apply-begin% self stx)
  (ast-case stx ()
    ((_ . body)
     (for-each (cut compile-e self <>) (stx-e #'body)))))

(def (apply-last-begin% self stx)
  (ast-case stx ()
    ((_ . body)
     (compile-e self (last #'body)))))

(def (apply-begin-syntax% self stx)
  (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
    (apply-begin% self stx)))

(def (apply-module% self stx)
  (ast-case stx ()
    ((_ id . body)
     (let* ((ctx (syntax-local-e #'id))
            (ctx-stx (module-context-code ctx)))
       (parameterize ((current-expander-context ctx))
         (compile-e self ctx-stx))))))

(def (apply-begin-annotation% self stx)
  (ast-case stx ()
    ((_ ann expr)
     (compile-e self #'expr))))

(def (apply-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (compile-e self #'expr))))

(def (apply-define-syntax% self stx)
  (ast-case stx ()
    ((_ id expr)
     (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
       (compile-e self #'expr)))))

(def (apply-body-lambda% self stx)
  (ast-case stx ()
    ((_ hd body)
     (compile-e self #'body))))

(def (apply-body-case-lambda% self stx)
  (ast-case stx ()
    ((_ (hd body) ...)
     (for-each (cut compile-e self <>) #'(body ...)))))

(def (apply-body-let-values% self stx)
  (ast-case stx ()
    ((_ ((hd expr) ...) body)
     (for-each (cut compile-e self <>) #'(expr ... body)))))

(def (apply-body-last-let-values% self stx)
  (ast-case stx ()
    ((_ bind . body)
     (compile-e self (last #'body)))))

(def (apply-body-setq% self stx)
  (ast-case stx ()
    ((_ id expr)
     (compile-e self #'expr))))

(def (apply-operands self stx)
  (ast-case stx ()
    ((_ rands ...)
     (for-each (cut compile-e self <>) #'(rands ...)))))

;; source to source transforms
(def (xform-wrap-source stx src-stx)
  (stx-wrap-source stx (stx-source src-stx)))

(def (xform-wrap-apply stx src-stx ctx)
  (compile-e ctx (xform-wrap-source stx src-stx)))

(def (xform-begin% self stx)
  (ast-case stx ()
    ((_ . forms)
     (let (forms (map (cut compile-e self <>) #'forms))
       (xform-wrap-source
        ['%#begin forms ...]
        stx)))))

(def (xform-begin-syntax% self stx)
  (ast-case stx ()
    ((_ . forms)
     (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
       (let (forms (map (cut compile-e self <>) #'forms))
         (xform-wrap-source
          ['%#begin-syntax forms ...]
          stx))))))

(def (xform-module% self stx)
  (ast-case stx ()
    ((_ id . body)
     (let* ((ctx (syntax-local-e #'id))
            (code (module-context-code ctx))
            (code
             (parameterize ((current-expander-context ctx))
               (compile-e self code))))
       (set! (module-context-code ctx)
         code)
       (xform-wrap-source
        ['%#module #'id code]
        stx)))))

(def (xform-define-values% self stx)
  (ast-case stx ()
    ((_ hd expr)
     (let (expr (compile-e self #'expr))
       (xform-wrap-source
        ['%#define-values #'hd expr]
        stx)))))

(def (xform-define-syntax% self stx)
  (ast-case stx ()
    ((_ id expr)
     (with-compile-expander-phi (fx1+ (compile-expander-phi-ref))
       (let (expr (compile-e self #'expr))
         (xform-wrap-source
          ['%#define-syntax #'id expr]
          stx))))))

(def (xform-begin-annotation% self stx)
  (ast-case stx ()
    ((_ ann expr)
     (let (expr (compile-e self #'expr))
       (xform-wrap-source
        ['%#begin-annotation #'ann expr]
        stx)))))

(def (xform-lambda% self stx)
  (ast-case stx ()
    ((_ hd . body)
     (with-compile-local-env (xform-let-locals #'hd)
       (let (body (map (cut compile-e self <>) #'body))
         (xform-wrap-source
          ['%#lambda #'hd body ...]
          stx))))))

(def (xform-case-lambda% self stx)
  (def (clause-e clause)
    (ast-case clause ()
      ((hd . body)
       (with-compile-local-env (xform-let-locals #'hd)
         (let (body (map (cut compile-e self <>) #'body))
           [#'hd body ...])))))

  (ast-case stx ()
    ((_ . clauses)
     (let (clauses (map clause-e #'clauses))
       (xform-wrap-source
        ['%#case-lambda clauses ...]
        stx)))))

(def (xform-let-values% self stx)
  (ast-case stx ()
    ((form ((hd expr) ...) . body)
     (with-syntax (((expr ...) (map (cut compile-e self <>) #'(expr ...))))
       (with-compile-local-env (xform-let-locals #'(hd ...))
         (with-syntax ((body (map (cut compile-e self <>) #'body)))
           (xform-wrap-source
            #'(form ((hd expr) ...) . body)
            stx)))))))

(def (xform-letrec-values% self stx)
  (ast-case stx ()
    ((form ((hd expr) ...) . body)
     (with-compile-local-env (xform-let-locals #'(hd ...))
       (with-syntax (((expr ...) (map (cut compile-e self <>) #'(expr ...))))
         (with-syntax ((body (map (cut compile-e self <>) #'body)))
           (xform-wrap-source
            #'(form ((hd expr) ...) . body)
            stx)))))))

(def (xform-let-locals-push! node locals)
  (cond
   ((identifier? node)
    (cons (identifier-symbol node) locals))
   ((pair? node)
    (let lp ((rest node) (acc locals))
      (cond
       ((pair? rest)
        (lp (##cdr rest) (xform-let-locals-push! (##car rest) acc)))
       ((identifier? rest)
        (cons (identifier-symbol rest) acc))
       (else acc))))
   ((stx-pair? node)
    (xform-let-locals-push! (stx-e node) locals))
   (else locals)))

(def (xform-let-locals bindings)
  (xform-let-locals-push! bindings (compile-local-env-ref)))

(def (xform-operands self stx)
  (ast-case stx ()
    ((form . rands)
     (let (rands (map (cut compile-e self <>) #'rands))
       (xform-wrap-source
        [#'form rands ...]
        stx)))))

(def xform-call% xform-operands)

(def (xform-setq% self stx)
  (ast-case stx ()
    ((_ id expr)
     (let (expr (compile-e self #'expr))
       (xform-wrap-source
        ['%#set! #'id expr]
        stx)))))
