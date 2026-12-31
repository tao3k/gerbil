;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil/expander driver
prelude: "../core"
package: gerbil/expander
namespace: gx

(export #t)
(import "common" "stx" "index")
(declare (not safe))

;;; expander environment
(def current-expander-context
  (make-parameter #f))
(def current-expander-marks
  (make-parameter []))
(def current-expander-phi
  (make-parameter 0))
(def current-expander-path
  (make-parameter []))

(def current-expander-eval
  (make-parameter #f))
(def current-expander-compile
  (make-parameter #f))

(def current-expander-module-eval
  (make-parameter #f))
(def current-expander-module-import
  (make-parameter #f))
(def current-expander-module-prelude
  (make-parameter #f))

(def current-expander-allow-rebind?
  (make-parameter #f))

(def current-expander-compiling?
  (make-parameter #f))

(def __expander-default-eval #f)
(def __expander-default-compile #f)
(def __direct-eval-miss (gensym 'direct-eval-miss))

(def (core-set-default-eval! fn)
  (set! __expander-default-eval fn))

(def (core-set-default-compile! fn)
  (set! __expander-default-compile fn))
;; Whether an imported module file is only expanded as far as its interface, until it
;; is evaluated. Its imports, exports and syntax are complete, but the expressions in it
;; aren't expanded; until then, module-context-code is a promise. For discovering
;; dependencies.
(def current-expander-postpone-bodies?
  (make-parameter #f))

;; Active deferred phase-section loaders when importing compiled .ssi interfaces.
(def current-ssi-deferred-syntax
  (make-parameter #f))
(def current-ssi-deferred-types
  (make-parameter #f))
(def __deferred-module-syntax
  (make-hash-table-eq weak-keys: #t))

;; Deferred syntax sections (~1, ~2, ...) for a compiled .ssi module.
;; Each entry in mods is [mod-path ctx phi expander-path].
(defstruct deferred-syntax-box (mods deps loaded?)
  final: #t)

;; Lazy placeholder stored in syntax-binding raw-e for compiled .ssi macros.
(defstruct deferred-syntax-value (box sym ctx phi)
  final: #t)

;; Deferred type sections (~0~types, ~1~types, ...) for a compiled .ssi block.
(defstruct deferred-type-box (mods pending ctx phi marks path syntax-box binder saved-props type-binds loaded?)
  final: #t)

(def (force-deferred-syntax-box! box)
  (unless (&deferred-syntax-box-loaded? box)
    (set! (&deferred-syntax-box-loaded? box) #t)
    (let ((deps (&deferred-syntax-box-deps box))
          (mods (reverse (&deferred-syntax-box-mods box))))
      (set! (&deferred-syntax-box-deps box) [])
      (set! (&deferred-syntax-box-mods box) [])
      (for-each force-deferred-syntax-box! deps)
      (for-each
        (lambda (entry)
          (match entry
            ([mod ctx phi path]
             (parameterize ((current-expander-context ctx)
                            (current-expander-phi phi)
                            (current-expander-marks [])
                            (current-expander-path path)
                            (current-ssi-deferred-syntax #f)
                            (current-ssi-deferred-types #f))
               (load-module mod)))))
        mods))))

(def (force-deferred-module-syntax! ctx)
  (when (module-context? ctx)
    (alet (box (hash-get __deferred-module-syntax ctx))
      (hash-remove! __deferred-module-syntax ctx)
      (force-deferred-syntax-box! box))))

(def (force-deferred-syntax-value! bind val)
  (force-deferred-syntax-box! (&deferred-syntax-value-box val))
  (let* ((sym (&deferred-syntax-value-sym val))
         (v (##global-var-ref (##make-global-var sym)))
         (raw (if (eq? v #!unbound)
                (eval-syntax (core-quote-syntax sym))
                v))
         (resolved (if (or (expander? raw) (expander-context? raw))
                     raw
                     (make-user-expander raw
                                         (&deferred-syntax-value-ctx val)
                                         (&deferred-syntax-value-phi val)))))
    (&syntax-binding-raw-e-set! bind resolved)
    resolved))

(def (force-deferred-types! box)
  (unless (&deferred-type-box-loaded? box)
    (set! (&deferred-type-box-loaded? box) #t)
    (for-each
      (lambda (b)
        (when (eq? (&runtime-binding-raw-type b) box)
          (&runtime-binding-raw-type-set! b #f)))
      (&deferred-type-box-type-binds box))
    (for-each
      (lambda (entry)
        (let (b (car entry))
          (when (eq? (&binding-raw-properties b) box)
            (&binding-raw-properties-set! b (cdr entry)))))
      (&deferred-type-box-saved-props box))
    (let ((sbox (&deferred-type-box-syntax-box box))
          (mods (reverse (&deferred-type-box-mods box)))
          (pending (&deferred-type-box-pending box))
          (binder (&deferred-type-box-binder box)))
      (set! (&deferred-type-box-type-binds box) [])
      (set! (&deferred-type-box-saved-props box) [])
      (set! (&deferred-type-box-mods box) [])
      (set! (&deferred-type-box-pending box) [])
      (when (and sbox (fx> (&deferred-type-box-phi box) 0))
        (force-deferred-syntax-box! sbox))
      (parameterize ((current-expander-context (&deferred-type-box-ctx box))
                     (current-expander-phi (&deferred-type-box-phi box))
                     (current-expander-marks (&deferred-type-box-marks box))
                     (current-expander-path (&deferred-type-box-path box))
                     (current-ssi-deferred-syntax #f)
                     (current-ssi-deferred-types #f))
        ;; Compiled ~types sections originate from (%#begin-syntax (load-module ...)),
        ;; so they must execute one phase above the bindings they describe.
        (parameterize ((current-expander-phi (fx1+ (&deferred-type-box-phi box))))
          (for-each load-module mods))
        (binder pending)))))

;; The target of the code that this expander compiles: by default, its own target, so
;; gxi expands for C and Gerbil in JavaScript for js. The compiler sets it for each module.
(def current-compilation-target
  (make-parameter
   (cond-expand
     (,(compilation-target? C) 'C)
     (,(compilation-target? js) 'js)
     (,(compilation-target? native) 'native)
     (else
      (syntax-error "unsupported compilation target")))))

;; Whether the code has to work with the fixnums of every target, as for gxc -portable and
;; -portable-fixnums, or only with those of the target of this Gerbil.
(def current-portable-fixnums?
  (make-parameter #f))

;; A fixnum on every target: Gambit's 32-bit fixnums, which js has too.
(extern namespace: #f macro-max-fixnum32)
(def (portable-fixnum? x)
  (and (fixnum? x)
       (let (max (macro-max-fixnum32))
         (and (fx>= x (fxnot max)) (fx<= x max)))))

;; expander context
(defstruct expander-context (id table)
  constructor: :init!
  print: (id))

(defstruct (root-context expander-context) ())
(defstruct (phi-context  expander-context) (super up down)
  print: ())
(defstruct (top-context phi-context) ())
(defstruct (module-context top-context) (ns path import export e code submodules)
  print: ())
(defstruct (prelude-context top-context) (path import e)
  print: ())
(defstruct (local-context phi-context) ())

(defmethod {:init! phi-context}
  (lambda (self id (super (current-expander-context)) (view #f))
    (set! self.id id)
    (set! self.table (or view (make-symbolic-table #f 0)))
    (set! self.super super)))

(defmethod {:init! local-context}
  (lambda (self (super (current-expander-context)))
    (let* ((id (gensym 'L))
           (table (if super
                    (make-local-view id (&expander-context-table super) super)
                    (make-symbolic-table #f 0))))
      (set! self.id id)
      (set! self.table table)
      (set! self.super super))))

;; bindings
(defstruct binding (id key phi raw-properties)
  print: (id)
  constructor: :init!)

(defmethod {:init! binding}
  (lambda (self id key phi)
    (set! self.id id)
    (set! self.key key)
    (set! self.phi phi)))

;; runtime bindings
(defstruct (runtime-binding binding) (raw-type macro mutable?)
  print: ())
(defstruct (local-binding runtime-binding) ())
(defstruct (top-binding runtime-binding) ())
(defstruct (module-binding top-binding) (context)
  print: ())
(defstruct (extern-binding top-binding) ())

(defmethod {:init! runtime-binding}
  binding:::init!)
(defmethod {:init! local-binding}
  binding:::init!)
(defmethod {:init! top-binding}
  binding:::init!)
(defmethod {:init! module-binding}
  (lambda (self id key phi ctx)
    (binding:::init! self id key phi)
    (set! self.context ctx)))
(defmethod {:init! extern-binding}
  binding:::init!)

;; compile time bindings
(defstruct (syntax-binding binding) (raw-e)
  final: #t print: ())
(defstruct (import-binding binding) (e context weak?)
  final: #t print: ())
(defstruct (alias-binding binding) (e)
  final: #t print: (e))

(defmethod {:init! syntax-binding}
  (lambda (self id key phi e)
    (binding:::init! self id key phi)
    (set! self.raw-e e)))
(defmethod {:init! import-binding}
  (lambda (self id key phi e ctx weak?)
    (binding:::init! self id key phi)
    (set! self.e e)
    (set! self.context ctx)
    (set! self.weak? weak?)))
(defmethod {:init! alias-binding}
  (lambda (self id key phi e)
    (binding:::init! self id key phi)
    (set! self.e e)))

;; Transparent lazy accessors for deferred .ssi type and syntax sections.
(def (binding-properties b)
  (let (v (binding-raw-properties b))
    (if (deferred-type-box? v)
      (begin (force-deferred-types! v) (&binding-raw-properties b))
      v)))
(def (&binding-properties b)
  (let (v (&binding-raw-properties b))
    (if (deferred-type-box? v)
      (begin (force-deferred-types! v) (&binding-raw-properties b))
      v)))
(def (binding-properties-set! b v)
  (binding-raw-properties-set! b v))
(def (&binding-properties-set! b v)
  (&binding-raw-properties-set! b v))

(def (runtime-binding-type b)
  (let (v (runtime-binding-raw-type b))
    (if (deferred-type-box? v)
      (begin (force-deferred-types! v) (&runtime-binding-raw-type b))
      v)))
(def (&runtime-binding-type b)
  (let (v (&runtime-binding-raw-type b))
    (if (deferred-type-box? v)
      (begin (force-deferred-types! v) (&runtime-binding-raw-type b))
      v)))
(def (runtime-binding-type-set! b v)
  (runtime-binding-raw-type-set! b v))
(def (&runtime-binding-type-set! b v)
  (&runtime-binding-raw-type-set! b v))

(def (syntax-binding-e b)
  (let (v (syntax-binding-raw-e b))
    (if (deferred-syntax-value? v)
      (force-deferred-syntax-value! b v)
      v)))
(def (&syntax-binding-e b)
  (let (v (&syntax-binding-raw-e b))
    (if (deferred-syntax-value? v)
      (force-deferred-syntax-value! b v)
      v)))
(def (syntax-binding-e-set! b v)
  (syntax-binding-raw-e-set! b v))
(def (&syntax-binding-e-set! b v)
  (&syntax-binding-raw-e-set! b v))

;; expanders [syntax-binding-e]
(defstruct expander (e)
  print: ())

;; core syntax
(defstruct (core-expander expander) (id compile-top)
  print: (id))
;; expressions
(defstruct (expression-form core-expander) ())
;; special forms
(defstruct (special-form core-expander) ())
(defstruct (definition-form special-form) ())
(defstruct (top-special-form special-form) ())
(defstruct (module-special-form top-special-form) ())

;; cond-expand features
(defstruct (feature-expander expander) ())
(defstruct (private-feature-expander feature-expander) ())
;; sugar-reserved
(defstruct (reserved-expander expander) ())

;; raw macros
(defstruct (macro-expander expander) ())
(defstruct (rename-macro-expander macro-expander) ())

;; user macros  -- [phi displaced] mark algebra
(defstruct (user-expander macro-expander) (context phi)
  print: ())
(defstruct expander-mark (subst context phi trace)
  print: ())

;; syntax errors
(def (raise-syntax-error ctx message stx . details)
  (let (ctx (cond
             (ctx)
             ((core-context-top)
              => (lambda (ctx)
                   `(expand ,(expander-context-id ctx))))
             (else #f)))
    (raise
     (make-syntax-error message (cons stx details) ctx
                        (current-expander-context)
                        (current-expander-marks)
                        (current-expander-phi)))))

;;; expander driver
(def (eval-syntax stx (expression? #f))
  (eval-syntax* (core-expand stx expression?)))

(def (eval-syntax+1 stx (expression? #f))
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (eval-syntax stx expression?)))

(def (eval-expression+1 stx)
  (eval-syntax+1 stx #t))

;; Direct compile-time evaluator for unwrapped leaf forms (%#quote,
;; %#quote-syntax, %#ref) and pure %#call trees whose operands carry no
;; declared types requiring interpreter contract guards. Validates the whole
;; tree before executing any call so fallbacks never double-evaluate.
(def (core-direct-eval-ref id phi ctx marks check-type?)
  (let (bind (core-resolve-binding-identifier* id phi ctx marks))
    (cond
     ((not bind)
      (let (sym (stx-e id))
        (if (symbol? sym)
          (let (val (##global-var-ref (##make-global-var sym)))
            (if (##unbound? val) __direct-eval-miss val))
          __direct-eval-miss)))
     ((##structure? bind)
      (case (##type-id (##structure-type bind))
        ((gx#module-binding::t)
         (if (or (and check-type? (&runtime-binding-type bind))
                 (hash-get __deferred-module-syntax (&module-binding-context bind)))
           __direct-eval-miss
           (let (val (##global-var-ref (##make-global-var (&binding-id bind))))
             (if (##unbound? val) __direct-eval-miss val))))
        ((gx#extern-binding::t gx#top-binding::t gx#runtime-binding::t)
         (if (and check-type? (&runtime-binding-type bind))
           __direct-eval-miss
           (let (val (##global-var-ref (##make-global-var (&binding-id bind))))
             (if (##unbound? val) __direct-eval-miss val))))
        (else __direct-eval-miss)))
     (else __direct-eval-miss))))

(def (core-try-direct-eval stx)
  (if (syntax-wrap? stx)
    __direct-eval-miss
    (let (e (stx-e stx))
      (if (not (pair? e))
        __direct-eval-miss
        (let (cdr-stx (##cdr e))
          (if (syntax-wrap? cdr-stx)
            __direct-eval-miss
            (let ((hd (stx-e (##car e)))
                  (tl (stx-e cdr-stx)))
              (case hd
                ((%#quote)
                 (if (and (pair? tl) (null? (stx-e (##cdr tl))))
                   (syntax->datum (##car tl))
                   __direct-eval-miss))
                ((%#quote-syntax)
                 (if (and (pair? tl) (null? (stx-e (##cdr tl))))
                   (core-quote-syntax (##car tl))
                   __direct-eval-miss))
                ((%#ref)
                 (if (and (pair? tl) (null? (stx-e (##cdr tl))) (identifier? (##car tl)))
                   (core-direct-eval-ref (##car tl)
                                         (current-expander-phi)
                                         (current-expander-context)
                                         (current-expander-marks)
                                         #f)
                   __direct-eval-miss))
                ((%#call)
                 (let ((phi (current-expander-phi))
                       (ctx (current-expander-context))
                       (marks (current-expander-marks)))
                   (def (unwrapped-list-tail stx-tail)
                     (let lp ((cur stx-tail))
                       (and (not (syntax-wrap? cur))
                            (let (d (stx-e cur))
                              (or (null? d)
                                  (and (pair? d) (lp (##cdr d))))))))
                   (def (ok? node check-type?)
                     (and (not (syntax-wrap? node))
                          (let (ne (stx-e node))
                            (and (pair? ne)
                                 (not (syntax-wrap? (##cdr ne)))
                                 (let ((nhd (stx-e (##car ne)))
                                       (ntl (stx-e (##cdr ne))))
                                   (case nhd
                                     ((%#quote %#quote-syntax)
                                      (and (pair? ntl) (null? (stx-e (##cdr ntl)))))
                                     ((%#ref)
                                      (and (pair? ntl) (null? (stx-e (##cdr ntl)))
                                           (identifier? (##car ntl))
                                           (not (eq? (core-direct-eval-ref (##car ntl) phi ctx marks check-type?)
                                                     __direct-eval-miss))))
                                     ((%#call)
                                      (and (pair? ntl)
                                           (unwrapped-list-tail (##cdr ntl))
                                           (let (rator (##car ntl))
                                             (and (not (syntax-wrap? rator))
                                                  (let (re (stx-e rator))
                                                    (and (pair? re)
                                                         (eq? (stx-e (##car re)) '%#ref)
                                                         (not (syntax-wrap? (##cdr re)))
                                                         (let (rtl (stx-e (##cdr re)))
                                                           (and (pair? rtl) (null? (stx-e (##cdr rtl)))
                                                                (identifier? (##car rtl))
                                                                (let (proc (core-direct-eval-ref (##car rtl) phi ctx marks check-type?))
                                                                  (and (not (eq? proc __direct-eval-miss))
                                                                       (procedure? proc)))))))))
                                           (let lp ((rest (stx-e (##cdr ntl))))
                                             (if (pair? rest)
                                               (and (ok? (##car rest) #t)
                                                    (lp (stx-e (##cdr rest))))
                                               #t))))
                                     (else #f)))))))
                   (def (exec node)
                     (let* ((ne (stx-e node))
                            (nhd (stx-e (##car ne)))
                            (ntl (stx-e (##cdr ne))))
                       (case nhd
                         ((%#quote) (syntax->datum (##car ntl)))
                         ((%#quote-syntax) (core-quote-syntax (##car ntl)))
                         ((%#ref) (core-direct-eval-ref (##car ntl) phi ctx marks #f))
                         ((%#call)
                          (let* ((rator-id (##car (stx-e (##cdr (stx-e (##car ntl))))))
                                 (proc (core-direct-eval-ref rator-id phi ctx marks #f))
                                 (r0 (stx-e (##cdr ntl))))
                            (cond
                             ((null? r0) (proc))
                             ((null? (stx-e (##cdr r0)))
                              (proc (exec (##car r0))))
                             (else
                              (let* ((a0 (exec (##car r0)))
                                     (r1 (stx-e (##cdr r0)))
                                     (a1 (exec (##car r1)))
                                     (r2 (stx-e (##cdr r1))))
                                (cond
                                 ((null? r2) (proc a0 a1))
                                 ((null? (stx-e (##cdr r2)))
                                  (proc a0 a1 (exec (##car r2))))
                                 (else
                                  (let* ((a2 (exec (##car r2)))
                                         (r3 (stx-e (##cdr r2)))
                                         (a3 (exec (##car r3)))
                                         (r4 (stx-e (##cdr r3))))
                                    (if (null? r4)
                                      (proc a0 a1 a2 a3)
                                      (apply proc a0 a1 a2 a3
                                             (let lp ((cur r4) (acc []))
                                               (if (pair? cur)
                                                 (lp (stx-e (##cdr cur)) (cons (exec (##car cur)) acc))
                                                 (reverse! acc))))))))))))))))
                   (if (ok? stx #f)
                     (exec stx)
                     __direct-eval-miss)))
                (else __direct-eval-miss)))))))))

(def (eval-syntax* stx)
  (let ((ev (current-expander-eval))
        (cp (current-expander-compile)))
    (if (and (eq? ev __expander-default-eval)
             (eq? cp __expander-default-compile))
      (let (res (core-try-direct-eval stx))
        (if (eq? res __direct-eval-miss)
          (ev (cp stx))
          res))
      (ev (cp stx)))))

(def (core-expand stx (expression? #f))
  (def (expand)
    (if expression?
      (core-expand-expression stx)
      (core-expand-top stx)))
  (if (current-local-index)
    (expand)
    (parameterize ((current-local-index (make-local-index)))
      (expand))))

(def (core-expand-top stx)
  (let (stx (core-expand* stx))
    (core-syntax-case stx ()
      ((form . _)
       (core-bound-identifier? form)
       stx)
      (else
       (core-expand-expression stx)))))

(def (core-expand-expression stx)
  (def orig-stx stx)

  (def (illegal-expression hd . _)
    (raise-syntax-error #f "Bad syntax; illegal expression" orig-stx hd))

  (def (expand-e form hd phi ctx marks)
    (let (bind (if (binding? form) form
                   (core-resolve-binding-identifier* form phi ctx marks)))
      (cond
       ((and (##structure? bind)
             (eq? (##type-id (##structure-type bind)) 'gx#syntax-binding::t))
        (let (e (&syntax-binding-e bind))
          (if (core-expander? e)
            (core-apply-expander e (stx-wrap-source hd (stx-source orig-stx)))
            (core-expand-expression
             (core-apply-expander e (stx-wrap-source hd (stx-source orig-stx)))))))
       (else
        (raise-syntax-error #f "Bad syntax; missing expander" orig-stx form)))))

  (let ((phi (current-expander-phi))
        (ctx (current-expander-context)))
    (let loop ((hd stx) (marks (current-expander-marks)))
      (cond
       ((stx-pair? hd)
        (let (form (stx-car hd))
          (if (identifier? form)
            (let (bind (core-resolve-binding-identifier* form phi ctx marks))
              (cond
               ((and (##structure? bind)
                     (eq? (##type-id (##structure-type bind)) 'gx#syntax-binding::t))
                (let (e (&syntax-binding-e bind))
                  (if (##structure? e)
                    (case (##type-id (##structure-type e))
                      ((gx#expression-form::t)
                       (if (sealed-syntax? hd)
                         hd
                         (core-apply-expander e (stx-wrap-source hd (stx-source orig-stx)))))
                      ((gx#special-form::t)
                       (if (eq? (&binding-id bind) '%#begin)
                         (core-expand-block* hd illegal-expression)
                         (core-expand-expression
                          (core-apply-expander e (stx-wrap-source hd (stx-source orig-stx))))))
                      ((gx#definition-form::t gx#top-special-form::t
                        gx#module-special-form::t gx#core-expander::t)
                       (if (eq? (&binding-id bind) '%#begin)
                         (core-expand-block* hd illegal-expression)
                         (illegal-expression hd)))
                      ((gx#user-expander::t gx#macro-expander::t gx#rename-macro-expander::t)
                       (let (rstx (core-apply-expander e hd))
                         (if (eq? hd rstx)
                           (expand-e '%%app ['%%app . hd] phi ctx (current-expander-marks))
                           (loop rstx (current-expander-marks)))))
                      (else
                       (cond
                        ((core-expander? e)
                         (cond
                          ((and (sealed-syntax? hd) (expression-form? e)) hd)
                          ((eq? (&binding-id bind) '%#begin)
                           (core-expand-block* hd illegal-expression))
                          ((expression-form? e)
                           (core-apply-expander e (stx-wrap-source hd (stx-source orig-stx))))
                          ((direct-instance? special-form::t e)
                           (core-expand-expression
                            (core-apply-expander e (stx-wrap-source hd (stx-source orig-stx)))))
                          (else
                           (illegal-expression hd))))
                        (else
                         (let (rstx (core-apply-expander e hd))
                           (if (eq? hd rstx)
                             (expand-e '%%app ['%%app . hd] phi ctx (current-expander-marks))
                             (loop rstx (current-expander-marks))))))))
                    (let (rstx (core-apply-expander e hd))
                      (if (eq? hd rstx)
                        (expand-e '%%app ['%%app . hd] phi ctx (current-expander-marks))
                        (loop rstx (current-expander-marks)))))))
               (else
                (expand-e '%%app ['%%app . hd] phi ctx marks))))
            (expand-e '%%app ['%%app . hd] phi ctx marks))))
       ((identifier? hd)
        (let (bind (core-resolve-binding-identifier* hd phi ctx marks))
          (cond
           ((and (##structure? bind)
                 (eq? (##type-id (##structure-type bind)) 'gx#syntax-binding::t))
            (let (e (&syntax-binding-e bind))
              (if (core-expander? e)
                (illegal-expression hd)
                (let (rstx (core-apply-expander e hd))
                  (if (eq? hd rstx)
                    (expand-e '%%ref ['%%ref hd] phi ctx (current-expander-marks))
                    (loop rstx (current-expander-marks)))))))
           (else
            (expand-e '%%ref ['%%ref hd] phi ctx marks)))))
       ((stx-datum? hd)
        (expand-e '%#quote ['%#quote hd] phi ctx marks))
       (else
        (illegal-expression hd))))))

(def (core-expand-expression+1 stx)
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (let (stx (core-expand-expression stx))
      (values stx (eval-syntax* stx)))))

(def (core-expand* stx (stop? false))
  (let lp ((stx stx))
    (if (stop? stx) stx
        (let (rstx (core-expand1 stx))
          (if (eq? stx rstx) stx
              (lp rstx))))))

(def (core-expand1 stx)
  (def (step hd)
    (let (bind (resolve-identifier hd))
      (cond
       ((not bind) stx)
       ((##structure? bind)
        (case (##type-id (##structure-type bind))
          ((gx#syntax-binding::t)
           (core-apply-expander (&syntax-binding-e bind) stx))
          ((gx#local-binding::t gx#module-binding::t gx#top-binding::t
            gx#extern-binding::t gx#runtime-binding::t)
           stx)
          (else
           (if (runtime-binding? bind)
             stx
             (raise-syntax-error #f "Bad syntax; no binding for head" stx)))))
       (else
        (raise-syntax-error #f "Bad syntax; no binding for head" stx)))))

  (cond
   ((stx-pair? stx)
    (let (hd (stx-car stx))
      (if (identifier? hd) (step hd) stx)))
   ((identifier? stx)
    (step stx))
   (else stx)))

(def (core-expand-head stx)
  (def (stop? stx)
    (core-syntax-case stx ()
      ((hd . _)
       (core-bound-identifier? hd))
      (else #f)))
  (core-expand* stx stop?))

;; block loop driver
;;  expand-special:  lambda (stx K rest rbody) =>> K
;;  expand-e:        lambda (stx) => stx ; expression expansion step
;;  begin-form: symbol?/#f
;;   if symbol?
;;      => syntax-quote; wrap begin-form
;;      => left-folded expanded body
(def (core-expand-block stx expand-special
                        (begin-form '%#begin)
                        (expand-e core-expand-expression))
  (def (expand-splice hd body rest r)
    (if (stx-list? body)
      (K (stx-foldr cons rest body) r)
      (raise-syntax-error #f "Bad syntax; splice body isn't a list" stx hd)))

  (def (expand-cond-expand hd rest r)
    (K (cons (core-expand-cond-expand% hd) rest) r))

  (def (expand-include hd rest r)
    (core-syntax-case hd ()
      ((_ path)
       (stx-string? path)
       (let* ((rpath
               (core-resolve-path path (stx-source hd)))
              (block
               (core-expand-include% hd rpath))
              (rbody
               (parameterize ((current-expander-path
                               (cons rpath (current-expander-path))))
                 (core-expand-block block expand-special #f expand-e))))
         (K rest (append rbody r))))))

  (def (expand-expression hd rest r)
    (K rest (cons (expand-e hd) r)))

  (def (K rest r)
    (core-syntax-case rest ()
      ((hd . rest)
       (let (hd (core-expand-head hd))
         (core-syntax-case hd ()
           ((form . body)
            (let (bind (and (identifier? form) (resolve-identifier form)))
              (if (special-form-binding? bind)
                (case (&binding-id bind)
                  ((%#begin)
                   (expand-splice hd body rest r))
                  ((%#cond-expand)
                   (expand-cond-expand hd rest r))
                  ((%#include)
                   (expand-include hd rest r))
                  (else
                   (expand-special hd K rest r)))
                (expand-expression hd rest r))))
           (else
            (expand-expression hd rest r)))))
      (else
       (if begin-form
         (core-quote-syntax
          (core-cons begin-form
            (reverse r))
          (stx-source stx))
         r))))

  (core-syntax-case stx ()
    ((_ . body)
     (stx-list? body)
     (K body []))))

(def (core-expand-block* stx expand-special)
  (match (core-expand-block stx expand-special #f)
    ([] (raise-syntax-error #f "Bad syntax; empty block" stx))
    ([expr] expr)
    (body
     (core-quote-syntax
      (core-cons '%#begin
        (reverse body))
      (stx-source stx)))))

;; block [transient] special forms:
;;  (%#cond-expand ...)
;;  (%#include ...)

;; (%#cond-expand (<condition> form ...) ...)
(def (core-expand-cond-expand% stx)
  (def (satisfied? condition)
    (core-syntax-case condition (unquote)
      (id
       (identifier? id)
       (core-bound-identifier? id feature-binding?))
      ((unquote expr)
       (eval-syntax+1 expr))
      ((combinator . body)
       (stx-list? body)
       (case (stx-e combinator)
         ((not)     (not (stx-ormap satisfied? body)))
         ((and)     (stx-andmap satisfied? body))
         ((or)      (stx-ormap satisfied? body))
         ((defined) (stx-andmap core-resolve-identifier body))
         (else
          (raise-syntax-error #f "Bad syntax; bad cond-expannd combinator" stx combinator))))))

  (def (loop rest)
    (core-syntax-case rest ()
      ((hd . rest)
       (core-syntax-case hd ()
         ((condition . body)
          (cond
           ((stx-eq? condition 'else)
            (if (stx-null? rest) body
                (raise-syntax-error #f "Bad syntax; clauses after else" stx hd)))
           ((satisfied? condition)
            body)
           (else
            (loop rest))))))
      (() [])))

  (core-syntax-case stx ()
    ((_ . clauses)
     (stx-list? clauses)
      (core-cons 'begin
        (loop clauses)))))

;; (%#include path)
(def (core-expand-include% stx (rpath #f))
  (core-syntax-case stx ()
    ((_ path)
     (stx-string? path)
     (let (rpath
           (or rpath
               (core-resolve-path path (stx-source stx))))
       (if (member rpath (current-expander-path))
         (raise-syntax-error #f "Bad syntax; cyclic expansion" stx
                             (append (member rpath (reverse (current-expander-path))) [rpath]))
         (syntax-local-rewrap
          (stx-wrap-source
           (core-cons 'begin
             (read-syntax-from-file rpath))
           (stx-source stx))))))))


;;; expander application
(def (core-apply-expander K stx (method 'apply-macro-expander))
  (cond
   ((procedure? K)
    (cond
     ((stx-source stx) => (cut stx-wrap-source (K stx) <>))
     (else (K stx))))
   ((bound-method-ref K method) => (cut core-apply-expander <> stx method))
   (else
    (raise-syntax-error #f "Bad syntax; no expander method" stx method))))

(defmethod {apply-macro-expander expander}
  (lambda (self stx)
    (raise-syntax-error #f "Bad syntax; no applicable expander" stx)))

(defmethod {apply-macro-expander macro-expander}
  (lambda (self stx)
    (with ((macro-expander K) self)
      (core-apply-expander K stx))))

(defmethod {apply-macro-expander core-expander}
  (lambda (self stx)
    (if (sealed-syntax? stx) stx
        (with ((core-expander K) self)
          (core-apply-expander K stx)))))

(defmethod {apply-macro-expander top-special-form}
  (lambda (self stx (top? top-context?))
    (when (and __DEBUG-EXPANDER __DEBUG-VERBOSE)
      (displayln "@expand " (syntax->datum stx))
      (force-output))

    (if (top? (current-expander-context))
      (core-expander::apply-macro-expander self stx)
      (raise-syntax-error #f "Bad syntax; illegal context" stx))))

(defmethod {apply-macro-expander module-special-form}
  (lambda (self stx)
    (top-special-form::apply-macro-expander self stx module-context?)))

(defmethod {apply-macro-expander rename-macro-expander}
  (lambda (self stx)
    (with ((rename-macro-expander id) self)
      (core-syntax-case stx ()
        ((_ . body)
         (core-cons id body))))))

(def (core-apply-user-expander self stx (method 'apply-macro-expander))
  (when __DEBUG-EXPANDER
    (displayln "@expand " (syntax->datum stx))
    (force-output))

  (with ((user-expander K ctx phi) self)
    (core-apply-user-macro K stx ctx phi method)))

(def (core-apply-user-macro K stx ctx phi method)
  (let (mark (make-expander-mark #f ctx phi stx))
    (parameterize ((current-expander-marks
                    (cons mark (current-expander-marks))))
      (stx-apply-mark
       (core-apply-expander K (stx-apply-mark stx mark) method)
       mark))))

(defmethod {apply-macro-expander user-expander}
  core-apply-user-expander)

(defmethod {apply-type-expander user-expander}
  (lambda (self stx)
    ;; Raw procedure transformers implement expression expansion. Passing
    ;; one to core-apply-expander would invoke it for any method selector.
    (when (procedure? (&expander-e self))
      (raise-syntax-error #f "Expected a type macro in type position" stx))
    (core-apply-user-expander self stx 'apply-type-expander)))

;;; identifier bindings
;; A terminal reference stores its binding directly at phase zero and as
;; (phi . binding) at other phases. Ordinary syntax quotes have an empty slot.
(def (core-terminal-binding qid phi)
  (let (slot (&syntax-quote-binding qid))
    (if (pair? slot)
      (and (fx= phi (car slot)) (cdr slot))
      (and (fxzero? phi) slot))))

(def (core-resolve-binding-identifier* stx phi ctx marks)
  (let lp ((bind
            (or (alet (qid (sealed-syntax-unwrap stx))
                  (core-terminal-binding qid phi))
                (core-resolve-identifier* stx phi ctx marks))))
    (cond
     ((not bind) #f)
     ((##structure? bind)
      (case (##type-id (##structure-type bind))
        ((gx#import-binding::t)
         (lp (&import-binding-e bind)))
        ((gx#alias-binding::t)
         (lp (core-resolve-identifier* (&alias-binding-e bind) phi ctx marks)))
        (else bind)))
     (else bind))))

(def (core-resolve-binding-identifier stx
                                      (phi (current-expander-phi))
                                      (ctx (current-expander-context)))
  (core-resolve-binding-identifier* stx phi ctx (current-expander-marks)))

(def (resolve-identifier stx
                         (phi (current-expander-phi))
                         (ctx (current-expander-context)))
  (core-resolve-binding-identifier* stx phi ctx (current-expander-marks)))

(def (bind-identifier! stx val
                       (rebind? #f)
                       (phi (current-expander-phi))
                       (ctx (current-expander-context)))
  (let (rebind?
        (cond
         ((not rebind?) core-context-rebind?)
         ((procedure? rebind?) rebind?)
         (else true)))
    (core-bind! (core-identifier-key stx) val rebind? phi ctx)))

(def (core-resolve-identifier* stx phi ctx marks)
  (let lp ((e stx) (marks marks))
    (cond
     ((symbol? e)
      (if (null? marks)
        (core-resolve-binding-in ctx phi phi e)
        (core-resolve-binding
         e phi phi ctx
         (if (null? (##cdr marks)) marks (reverse marks)))))
     ((##structure? e)
      (case (##type-id (##structure-type e))
        ((gx#syntax-quote::t)
         (let (sym (&AST-e e))
           (if (symbol? sym)
             (core-resolve-binding sym phi 0
                                   (&syntax-quote-context e)
                                   (&syntax-quote-marks e))
             (lp sym marks))))
        ((gx#identifier-wrap::t)
         (core-resolve-binding (&AST-e e) phi phi ctx
                               (if (null? marks)
                                 (&identifier-wrap-marks e)
                                 (foldl apply-mark (&identifier-wrap-marks e) marks))))
        ((gx#syntax-wrap::t)
         (lp (&AST-e e) (apply-marks-outer-to-inner (&syntax-wrap-mark e) marks)))
        ((AST::t)
         (lp (&AST-e e) marks))
        (else
         (if (AST? e)
           (lp (&AST-e e) marks)
           (raise-syntax-error #f "Bad identifier" stx)))))
     (else
      (raise-syntax-error #f "Bad identifier" stx)))))

(def (core-resolve-identifier stx
                              (phi (current-expander-phi))
                              (ctx (current-expander-context)))
  (core-resolve-identifier* stx phi ctx (current-expander-marks)))

(def (core-resolve-binding-in ctx phi src-phi key)
  (if (and (fxzero? phi) (fxzero? src-phi))
    (core-context-resolve ctx key)
    (let lp ((ctx (core-context-shift ctx phi)) (dphi (fx- phi src-phi)))
      (cond
       ((core-context-resolve ctx key))
       ((fxzero? dphi) #f)
       ;; phi-displaced macro
       ((fxpositive? dphi)
        (lp (core-context-shift ctx -1) (fx1- dphi)))
       (else
        (lp (core-context-shift ctx +1) (fx1+ dphi)))))))

;; identifier key:
;;  original source: id
;;  macro introduced: [id . top-mark] => subst => eid
(def (core-resolve-binding id phi src-phi ctx marks)
  (if (null? marks)
    (core-resolve-binding-in ctx phi src-phi id)
    (let lp ((ctx ctx) (src-phi src-phi) (rest marks))
      (if (pair? rest)
        (let* ((hd (##car rest))
               (subst (&expander-mark-subst hd)))
          (or (let (key (and subst (hash-get subst id)))
                (and key (core-resolve-binding-in ctx phi src-phi key)))
              (lp (&expander-mark-context hd)
                  (&expander-mark-phi hd)
                  (##cdr rest))))
        (core-resolve-binding-in ctx phi src-phi id)))))

(def (core-bind! key val
                 (rebind? false)
                 (phi (current-expander-phi))
                 (ctx (current-expander-context)))
  (def (update-binding xval)
    (cond
     ((or (rebind? ctx xval val)
          (and (import-binding? xval)
               (or (&import-binding-weak? xval)
                   (and (binding? val)
                        (not (import-binding? val)))))
          (and (extern-binding? xval)
               (runtime-binding? val)
               (eq? (&binding-id val) (&binding-id xval))))
      val)
     ((and (import-binding? val)
           (or (&import-binding-weak? val)
               (and (binding? xval)
                    (eq? (&binding-id val) (&binding-id xval)))))
      xval)
     ((and (import-binding? val)
           (binding? xval))
      ;; common case: be somewhat more friendly to the user at fault
      (raise-syntax-error #f "Bad binding; import conflict" key
                          [(&binding-id val) (expander-context-id (&import-binding-context val))]
                          [(&binding-id xval)
                           (if (import-binding? xval)
                             (expander-context-id (&import-binding-context xval))
                             xval)]))
     (else
      (raise-syntax-error #f "Bad binding; rebind conflict" key val xval))))

  (def (gensubst subst id)
    (let (eid (gensym (if (uninterned-symbol? id) '% id)))
      (hash-put! subst id eid)
      eid))

  (def (subst! key)
    (match key
      ([id . mark]
       (with ((expander-mark subst) mark)
         (cond
          ((not subst)
           ;; The compiler serializes substitutions in table order.
           (let (subst (make-hash-table-eq seed: 0))
             (set! (&expander-mark-subst mark) subst)
             (gensubst subst id)))
          ((hash-get subst id))
          (else
           (gensubst subst id)))))
      (else key)))

  (when (and __DEBUG-EXPANDER __DEBUG-VERBOSE)
    (displayln "@bind " key)
    (force-output))

  (core-context-bind! (core-context-shift ctx phi)
                      (subst! key) val
                      update-binding))

(def (core-identifier-key stx)
  (cond
   ((symbol? stx)
    (match (current-expander-marks)
      ([hd . _] (cons stx hd))
      (else stx)))
   ((identifier? stx)
    (let* ((id (syntax-local-unwrap stx))
           (eid (stx-e id))
           (marks (stx-identifier-marks* id)))
      (match marks
        ([hd . _]
         (cons eid hd))
        (else eid))))
   (else
    (raise-syntax-error #f "Bad identifier" stx))))

;;; context ops
(cond-expand
  (gerbil-core
   (defrules &phi-context? ()
     ((_ ctx)
      (fx> (##structure-length ctx) 3))))
  (else
   (def &phi-context? phi-context?)))

(def (core-context-shift-alloc ctx super)
  (let ((id (gensym 'phi))
        (table (&expander-context-table ctx)))
    (make-phi-context id super
                      (and (local-table-view? table)
                           (make-local-view id (&expander-context-table super) super table)))))

(def (core-context-shift-up ctx)
  (cond
   ((&phi-context-super ctx)
    => (lambda (super)
         (let* ((super+1 (core-context-shift super +1))
                (ctx+1 (core-context-shift-alloc ctx super+1)))
           (set! (&phi-context-up ctx) ctx+1)
           (set! (&phi-context-down ctx+1) ctx)
           ctx+1)))
   (else
    (error "Bad context" ctx))))

(def (core-context-shift-down ctx)
  (cond
   ((&phi-context-super ctx)
    => (lambda (super)
         (let* ((super-1 (core-context-shift super -1))
                (ctx-1 (core-context-shift-alloc ctx super-1)))
           (set! (&phi-context-up ctx-1) ctx)
           (set! (&phi-context-down ctx) ctx-1)
           ctx-1)))
   (else
    (error "Bad context" ctx))))

(def (core-context-shift ctx phi)
  (let lp ((ctx ctx) (phi phi))
    (cond
     ((fxzero? phi) ctx)
     ((&phi-context? ctx)
      (if (fxpositive? phi)
        (lp (or (&phi-context-up ctx)
                (core-context-shift-up ctx))
            (fx1- phi))
        (lp (or (&phi-context-down ctx)
                (core-context-shift-down ctx))
            (fx1+ phi))))
     (else ctx))))

(def (core-context-get ctx key)
  (let (table (&expander-context-table ctx))
    (if (local-table-view? table)
      (local-table-ref table key #f)
      (symbolic-table-ref table key #f))))

(def (core-context-put! ctx key val)
  (let (table (&expander-context-table ctx))
    (if (local-table-view? table)
      (local-table-set! table key val)
      (symbolic-table-set! table key val)))
  val)

(def (core-context-resolve ctx key)
  (let walk ((ctx ctx))
    (let (table (&expander-context-table ctx))
      (if (local-table-view? table)
        (let ((index (&local-table-view-index table))
              (boundary (&local-table-view-boundary table)))
          (or (and (local-name-present? index key)
                   (let local ((ctx ctx))
                     (or (probe-local-binding index (&expander-context-id ctx) key #f)
                         (let (parent (&phi-context-super ctx))
                           (and (not (eq? parent boundary)) (local parent))))))
              (walk boundary)))
        (or (symbolic-table-ref table key #f)
            (and (&phi-context? ctx)
                 (&phi-context-super ctx)
                 (walk (&phi-context-super ctx))))))))

(def (core-context-bind! ctx key val rebind)
  (cond
   ((core-context-get ctx key)
    => (lambda (xval) (core-context-put! ctx key (rebind xval))))
   (else
    (core-context-put! ctx key val))))

(def (core-context-top (ctx (current-expander-context))
                       (stop? top-context?))
  (let lp ((ctx ctx))
    (cond
     ((stop? ctx) ctx)
     ((phi-context? ctx)
      (lp (&phi-context-super ctx)))
     (else #f))))

(def (core-context-root (ctx (current-expander-context)))
  (let lp ((ctx ctx))
    (if (phi-context? ctx)
      (lp (&phi-context-super ctx))
      ctx)))

(def (core-context-rebind? (ctx (current-expander-context)) . ignore)
  (or (current-expander-allow-rebind?)
      (and (top-context? ctx)
           (not (module-context? ctx))
           (not (prelude-context? ctx)))))

(def (core-context-namespace (ctx (current-expander-context)))
  (cond
   ((core-context-top ctx)
    => (lambda (ctx)
         (and (module-context? ctx)
              (&module-context-ns ctx))))
   (else #f)))

;;; etc
(def (expander-binding? bind (is? expander?))
  (and (syntax-binding? bind)
       (is? (&syntax-binding-e bind))))

;; Expander kinds that never originate from compiled .ssi %#define-syntax
;; extern references (core forms and private module features).
(def (eager-expander-binding? bind is?)
  (and (syntax-binding? bind)
       (let (e (&syntax-binding-raw-e bind))
         (and (not (deferred-syntax-value? e))
              (is? e)))))

(def (core-expander-binding? bind)
  (eager-expander-binding? bind core-expander?))
(def (expression-form-binding? bind)
  (eager-expander-binding? bind expression-form?))
(def (direct-special-form-binding? bind)
  (def (direct-special-form? obj)
    (direct-instance? special-form::t obj))
  (eager-expander-binding? bind direct-special-form?))

(def (special-form-binding? bind)
  (eager-expander-binding? bind special-form?))


(def (feature-binding? bind)
  (def (feature? e)
    (or (feature-expander? e)
        (module-context? e)))
  (expander-binding? bind feature?))

(def (private-feature-binding? bind)
  (eager-expander-binding? bind private-feature-expander?))

(def (core-bound-identifier? id (bound? core-expander-binding?))
  (and (identifier? id)
       (bound? (resolve-identifier id))))

(def (core-identifier=? x y)
  (def (y=? xid)
    ((if (list? y) memq eq?) xid y))

  (let (bind (resolve-identifier x))
    (if (binding? bind)
      (y=? (&binding-id bind))
      (y=? (stx-e x)))))

(def (core-extern-symbol? e)
  (and (interned-symbol? e)
       (string-index (symbol->string e) #\#)))

(def (core-quote-syntax stx
                        (src #f)
                        (ctx (current-expander-context))
                        (marks (current-expander-marks)))
  (if (##structure? stx)
    (cond
     ((sealed-syntax-unwrap stx))
     ((identifier? stx)
      (let (id (stx-unwrap stx marks))
        (make-syntax-quote (&AST-e id) (or (&AST-source id) src)
                           ctx (&identifier-wrap-marks id) #f)))
     (else
      (make-syntax-quote (stx-e stx) (or (stx-source stx) src)
                         ctx (reverse marks) #f)))
    (make-syntax-quote stx src ctx (reverse marks) #f)))

(def (core-cons hd tl)
  (cons (core-quote-syntax hd) tl))

(def (core-list hd . rest)
  (cons (core-quote-syntax hd) rest))

(def (core-cons* hd . rest)
  (apply cons* (core-quote-syntax hd) rest))

(def (core-resolve-path stx-path (rel #f))
  (let* ((path (stx-e stx-path))
         (exp-path (current-expander-path))
         (exp-dir (and (pair? exp-path) (path-directory (##car exp-path))))
         (reldir
          (let lp ((relsrc (or (stx-source stx-path) rel)))
            (cond
             ((AST? relsrc)
              (lp (or (stx-source relsrc)
                      (stx-e relsrc))))
             ((source-location-path? relsrc)
              (path-directory (source-location-path relsrc)))
             ((string? relsrc)
              (path-directory relsrc))
             (exp-dir exp-dir)
             (else
              (current-directory))))))
    (path-expand path
                 (if (and exp-dir (equal? reldir exp-dir))
                   reldir
                   (path-normalize reldir)))))

(def (core-deserialize-mark repr (ctx (current-expander-context)))
  (match repr
    ([phi . subs]
     (let (subst (and (not (null? subs)) (list->hash-table-eq subs seed: 0)))
       (make-expander-mark subst ctx phi #f)))))

(def (syntax-local-rewrap stx)
  (stx-rewrap stx (current-expander-marks)))
(def (syntax-local-unwrap stx)
  (stx-unwrap stx (current-expander-marks)))
(def (syntax-local-introduce stx)
  (match (current-expander-marks)
    ([hd . _]
     (stx-apply-mark stx hd))
    (else stx)))
(def (syntax-local-temp sym)
  (syntax-local-introduce
   (make-generated-name sym)))

(def (syntax-local-e stx (E raise-syntax-ref-error))
  (compile-resolved-syntax-e stx E (resolve-identifier stx)))

(def (compile-resolved-syntax-e stx E bind)
  (if (syntax-binding? bind)
    (&syntax-binding-e bind)
    (E stx)))

(def (syntax-local-value stx (E raise-syntax-ref-error))
  (compile-unwrap-expander-value (syntax-local-e stx E)))

(def (compile-unwrap-expander-value e)
  (if (expander? e) (expander-e e) e))

(def (raise-syntax-ref-error stx)
  (raise-syntax-error #f "Bad syntax; not a syntax binding" stx))
