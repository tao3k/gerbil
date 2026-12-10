;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil.expander top syntax
prelude: "../core"
package: gerbil/expander
namespace: gx

(export #t)
(import "common" "stx" "core")
(declare (not safe))

;;; blocks
;; (%#begin <form> ...)
(def (core-expand-begin% stx)
  (def (expand-special hd K rest r)
    (K rest (cons (core-expand-top hd) r)))
  (core-expand-block stx expand-special))

;; (%#begin-syntax top-syntax-form ...)
;; top-syntax-form:
;;  definition
;;  expression
;;  (%#begin-syntax top-syntax-form ...)
;;
;; phi+1 expansion and evaluation
;;  if in module core-top-context
;;   then syntax is residualized to core expanded form
;;   else syntax is evaled to quoted compile-time value
(def (core-expand-begin-syntax% stx)
  (def (expand-special hd K rest r)
    (let (K* (lambda (e) (K rest (cons e r))))
      (core-syntax-case hd (%#begin-syntax
                            %#define-values %#define-syntax %#define-alias
                            %#define-runtime
			    %#bind-runtime-properties!)
        ((%#begin-syntax . _)
         (K* (core-expand-begin-syntax% hd)))
	((%#define-values hd-bind expr . props)
	 (and (core-bind-values? hd-bind)
	      (stx-list? props)
	      (not (stx-null? props)))
	 (begin
	   (core-bind-values! hd-bind)
	   (K (cons (core-cons '%#bind-runtime-properties!
		               [hd-bind props])
		    rest)
	      (cons (core-cons '%#define-values
		               [hd-bind expr])
		    r))))
        ((%#define-values hd-bind expr)
         (core-bind-values? hd-bind)
         (begin
           (core-bind-values! hd-bind)
           (K* hd)))
        ((%#define-syntax . _)
         (K* (core-expand-define-syntax% hd)))
        ((%#define-alias . _)
         (K* (core-expand-define-alias% hd)))
        ((%#define-runtime . _)
         (K* (core-expand-define-runtime% hd)))
	;; TODO generalize for multi-value properties
	((%#bind-runtime-properties! (id) props)
	 (let (bind (resolve-identifier id))
	   (core-bind-runtime-properties! bind props)
	   (K rest r))))))

  (def (eval-body rbody)
    (let lp ((rest rbody) (body '()) (ebody '()))
      (match rest
        ([hd . rest]
         (core-syntax-case hd (%#define-values %#begin-syntax)
           ((%#define-values hd-bind expr)
            (let (ehd
                  (core-quote-syntax
                   [(core-quote-syntax '%#define-values)
                    (core-quote-bind-values hd-bind)
                    (core-expand-expression expr)]
                   (stx-source hd)))
              (lp rest (cons ehd body) (cons ehd ebody))))
           ((%#begin-syntax . _)
            (lp rest (cons hd body) ebody))
           (else
            (lp rest (cons hd body) (cons hd ebody)))))
        (else
         (values body
                 (eval-syntax*
                  (core-quote-syntax
                   (core-cons '%#begin ebody)
                   (stx-source stx))))))))

  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (let (rbody (core-expand-block stx expand-special #f))
      (let-values (((expanded-body value) (eval-body rbody)))
        (core-quote-syntax
         (if (module-context? (current-expander-context))
           (core-cons '%#begin-syntax expanded-body)
           [(core-quote-syntax '%#quote) value])
         (stx-source stx))))))

;; (%#begin-foreign foreign-top ...)
(def (core-expand-begin-foreign% stx)
  (core-syntax-case stx ()
    ((_ . body)
     (stx-list? body)
     (core-quote-syntax
      (core-cons '%#begin-foreign body)
      (stx-source stx)))))

;; (%#begin-module body ...)
;; transient form for module expansion; cannot appear in the wild
(def (core-expand-begin-module% stx)
  (raise-syntax-error #f "Illegal expansion" stx))

;; (%#begin-annotation annotation expr ...)
(def (core-expand-begin-annotation%/env stx phi ctx marks)
  (core-syntax-case stx ()
    ((_ ann expr)
     (core-quote-form/env
      '%#begin-annotation
      [ann (core-expand-expression/env expr phi ctx marks)]
      (stx-source stx)
      ctx marks))))

(def (core-expand-begin-annotation% stx)
  (core-expand-begin-annotation%/env stx
                                     (current-expander-phi)
                                     (current-expander-context)
                                     (current-expander-marks)))

;; local expression blocks -- lambda/let mf
(def (core-expand-local-block/env stx body phi ctx marks)
  (def (expand-special hd K rest r)
    (K [] (cons (expand-internal hd rest) r)))

  (def (expand-internal hd rest)
    (let ((new-ctx (make-local-context ctx)))
      (parameterize ((current-expander-context new-ctx))
        (wrap-internal
         (core-expand-block/env
          (stx-wrap-source (cons* '%#begin hd rest)
                           (stx-source stx))
          expand-internal-special #f core-expand-expression
          phi new-ctx marks)
         new-ctx))))

  (def (expand-internal-special hd K rest r)
    (core-syntax-case hd (%#define-values
                          %#define-syntax %#define-alias
			  %#bind-runtime-properties!
                          %#declare)
      ((%#define-values hd-bind expr . props)
       (and (core-bind-values? hd-bind)
	    (stx-list? props)
	    (not (stx-null? props)))
       (begin
	 (core-bind-values! hd-bind)
	 (K (cons (core-cons '%#bind-runtime-properties!
		             [hd-bind props])
		  rest)
	    (cons (core-cons '%#define-values
		             [hd-bind expr])
		  r))))
      ((%#define-values hd-bind expr)
       (core-bind-values? hd-bind)
       (begin
         (core-bind-values! hd-bind)
         (K rest (cons hd r))))
      ((%#define-syntax . _)
       (begin
         (core-expand-define-syntax% hd)
         (K rest r)))
      ((%#define-alias . _)
       (begin
         (core-expand-define-alias% hd)
         (K rest r)))
      ;; TODO generalize for multi-value properties
      ((%#bind-runtime-properties! (id) props)
       (let (bind (resolve-identifier id))
	 (core-bind-runtime-properties! bind props)
	 (K rest r)))
      ((%#declare . _)
       (K rest (cons (core-expand-declare% hd) r)))))

  (def (wrap-internal rbody ictx)
    (let lp ((rest rbody) (decls []) (bind []) (body []))
      (core-syntax-case rest ()
        ((hd . rest)
         (core-syntax-case hd (%#define-values %#declare)
           ((%#define-values hd-bind expr)
            (lp rest decls
                (cons [(core-quote-bind-values/env hd-bind ictx marks)
                       (core-expand-expression/env expr phi ictx marks)]
                      bind)
                body))
           ((%#declare . xdecls)
            (lp rest (stx-foldr cons decls xdecls) bind body))
           (else
            (if (null? bind)
              (lp rest decls bind (cons hd body))
              (lp rest decls (cons [#f hd] bind) body)))))
        (else
         (let* ((body
                 (match body
                   ([] (raise-syntax-error #f "Bad syntax; empty body" stx))
                   ([expr] expr)
                   (else
                    (core-quote-form/env '%#begin body (stx-source stx) ictx marks))))
                (body
                 (if (null? bind) body
                     (core-quote-form/env '%#letrec*-values [bind body]
                                          (stx-source stx) ictx marks))))
           (if (null? decls) body
               (core-quote-form/env '%#begin-annotation [decls body]
                                    (stx-source stx) ictx marks)))))))

  (core-expand-block*/env
   (stx-wrap-source (cons '%#begin body)
                    (stx-source stx))
   expand-special phi ctx marks))

(def (core-expand-local-block stx body)
  (core-expand-local-block/env stx body
                               (current-expander-phi)
                               (current-expander-context)
                               (current-expander-marks)))

;; (%#declare decl ...)
(def (core-expand-declare% stx)
  (core-syntax-case stx ()
    ((_ . body)
     (stx-list? body)
     (core-quote-syntax
      (core-cons '%#declare
                 (stx-map
                  (lambda (decl)
                    (core-syntax-case decl ()
                      ((head . args)
                       (stx-list? args)
                       (stx-map core-quote-syntax decl))))
                  body))
      (stx-source stx)))))

;;; definitions
;; (%#extern (id binding-id) ...)
(def (core-expand-extern% stx)
  (core-syntax-case stx ()
    ((_ . body)
     (let lp ((rest body) (r []))
       (core-syntax-case rest ()
         (((id eid) . rest)
          (and (identifier? id)
               (identifier? eid))
          (let (eid (stx-e eid))
            (core-bind-extern! id eid)
            (lp rest (cons [(core-quote-syntax id) eid] r))))
         (()
          (core-quote-syntax
           (core-cons '%#extern (reverse r))
           (stx-source stx)))
         (else
          (raise-syntax-error #f "Bad syntax; %#extern expects list of (internal external) identifier lists" stx)))))))

;; (%#define-values hd expr)
(def (core-expand-define-values% stx)
  (core-syntax-case stx ()
    ((_ hd expr . props)
     (and (stx-list? props)
	  (not (stx-null? props)))
     (core-cons '%#begin
                [(core-cons '%#define-values
	                    [hd expr])
	         (core-cons '%#bind-runtime-properties!
	                    [hd props])]))
    ((_ hd expr)
     (core-bind-values? hd)
     (begin
       (core-bind-values! hd)
       (core-quote-syntax
        [(core-quote-syntax '%#define-values)
         (core-quote-bind-values hd)
         (core-expand-expression expr)]
        (stx-source stx))))))

;; (%#define-runtime id binding-id)
(def (core-expand-define-runtime% stx)
  (core-syntax-case stx ()
    ((_ id binding-id . props)
     (and (identifier? id)
          (identifier? binding-id)
          (stx-list? props))
     (let* ((eid (stx-e binding-id))
            (bind (core-bind-runtime-reference! id eid)))
       (core-bind-runtime-properties! bind props)
       (core-quote-syntax
        [(core-quote-syntax '%#define-runtime)
         (core-quote-syntax id)
         eid])))))

(def (core-expand-bind-runtime-properties% stx)
  ;; TODO generalize for multi-value properties
  (core-syntax-case stx ()
    ((_ (id) props)
     (and (identifier? id)
	  (stx-list? props))
     (let (bind (resolve-identifier id))
       (unless (runtime-binding? bind)
	 (raise-syntax-error #f "Bad syntax; expected runtime binding" stx id bind))
       (core-bind-runtime-properties! bind props)
       (core-cons '%#begin [])))))

(def (core-bind-runtime-properties! bind props)
  (def (eval-prop prop)
    (eval-expression+1 prop))

  (let loop ((rest props) (props []))
    (core-syntax-case rest ()
      ((key prop . rest)
       (stx-keyword? key)
       (let (key (stx-e key))
         (case key
           ((macro:)
            (runtime-binding-macro-set! bind
                                        (if (identifier? prop)
                                          (core-quote-syntax prop)
                                          (eval-prop prop)))
            (loop rest props))
           ((type:)
            (runtime-binding-type-set! bind
                                       (eval-prop prop))
            (loop rest props))
           (else
            (loop rest (cons* (eval-prop prop) key props))))))
      (()
       (unless (null? props)
         (binding-properties-set! bind (reverse! props)))))))


;; (%#define-syntax id expr)
(def (core-expand-define-syntax% stx)
  (core-syntax-case stx ()
    ((_ id expr)
     (identifier? id)
     (let-values (((e-stx e) (core-expand-expression+1 expr)))
       (core-bind-syntax! id e)
       (core-quote-syntax
        [(core-quote-syntax '%#define-syntax)
         (core-quote-syntax id)
         e-stx]
        (stx-source stx))))))

;; (%#define-alias id id)
(def (core-expand-define-alias% stx)
  (core-syntax-case stx ()
    ((_ id alias-id)
     (and (identifier? id)
          (identifier? alias-id))
     (let (alias-id (core-quote-syntax alias-id))
       (core-bind-alias! id alias-id)
       (core-quote-syntax
        [(core-quote-syntax '%#define-alias)
         (core-quote-syntax id)
         alias-id])))))

;;; closures
(defrules +invalid-bind+ ()
  ((_) 0))

;; Single-pass binder validation and syntax-wrap unwrapping (`inv_SinglePassLetAndLambdaOrderExact`):
;; returns a plain Scheme proper/improper list of unwrapped identifiers and `#f` ignored binders,
;; or `(+invalid-bind+)` on malformed syntax.
(def (core-parse-bind-values stx)
  (let lp ((rest stx))
    (let ((p (stx-pair-e rest)))
      (if p
        (let ((x (car p)))
          (cond
           ((identifier? x)
            (let ((tl (lp (cdr p))))
              (if (##eq? tl (+invalid-bind+))
                tl
                (cons x tl))))
           ((stx-false? x)
            (let ((tl (lp (cdr p))))
              (if (##eq? tl (+invalid-bind+))
                tl
                (cons #f tl))))
           (else
            (+invalid-bind+))))
        (cond
         ((stx-null? rest) '())
         ((identifier? rest) rest)
         ((stx-false? rest) #f)
         (else (+invalid-bind+)))))))

;; Bind and quote an already-parsed binder structure in one pass without re-unwrapping syntax.
(def (core-bind-and-quote-parsed-values!/env parsed rebind? phi ctx marks)
  (let lp ((rest parsed))
    (cond
     ((pair? rest)
      (let ((x (car rest)))
        (if x
          (begin
            (core-bind-runtime!/env x rebind? phi ctx marks)
            (cons (core-quote-syntax/env x #f ctx marks)
                  (lp (cdr rest))))
          (cons #f (lp (cdr rest))))))
     ((null? rest) '())
     (rest
      (core-bind-runtime!/env rest rebind? phi ctx marks)
      (core-quote-syntax/env rest #f ctx marks))
     (else #f))))

(def (core-bind-parsed-values!/env parsed rebind? phi ctx marks)
  (let lp ((rest parsed))
    (cond
     ((pair? rest)
      (let ((x (car rest)))
        (when x
          (core-bind-runtime!/env x rebind? phi ctx marks))
        (lp (cdr rest))))
     ((null? rest) (void))
     (rest
      (core-bind-runtime!/env rest rebind? phi ctx marks))
     (else (void)))))

(def (core-quote-parsed-values/env parsed ctx marks)
  (let lp ((rest parsed))
    (cond
     ((pair? rest)
      (let ((x (car rest)))
        (cons (and x (core-quote-syntax/env x #f ctx marks))
              (lp (cdr rest)))))
     ((null? rest) '())
     (rest
      (core-quote-syntax/env rest #f ctx marks))
     (else #f))))

;; Single-pass parser for `let-values` / `letrec-values` binding lists `(((id ...) expr) ...)`.
;; Returns a plain list of `(parsed-lhs . expr-stx)` pairs, or `#f` on malformed syntax.
(def (core-parse-let-bindings hd)
  (let lp ((rest hd) (acc '()))
    (let ((p (stx-pair-e rest)))
      (if p
        (let ((bp1 (stx-pair-e (car p))))
          (if bp1
            (let ((bp2 (stx-pair-e (cdr bp1))))
              (if (and bp2 (stx-null? (cdr bp2)))
                (let ((pbhd (core-parse-bind-values (car bp1))))
                  (if (##eq? pbhd (+invalid-bind+))
                    #f
                    (lp (cdr p) (cons (cons pbhd (car bp2)) acc))))
                #f))
            #f))
        (if (stx-null? rest)
          (reverse! acc)
          #f)))))

(def (core-expand-lambda%/env stx wrap? phi ctx marks)
  (let* ((p1 (stx-pair-e stx))
         (p2 (and p1 (stx-pair-e (cdr p1)))))
    (if p2
      (let* ((hd (car p2))
             (body (cdr p2))
             (parsed (core-parse-bind-values hd)))
        (if (##eq? parsed (+invalid-bind+))
          (raise-syntax-error #f "Bad syntax" stx)
          (let ((new-ctx (make-local-context ctx)))
            (parameterize ((current-expander-context new-ctx))
              (let* ((qhd (core-bind-and-quote-parsed-values!/env parsed #f phi new-ctx marks))
                     (ebody (core-expand-local-block/env stx body phi new-ctx marks))
                     (res [qhd ebody]))
                (if wrap?
                  (core-quote-form/env '%#lambda res (stx-source stx) new-ctx marks)
                  res))))))
      (raise-syntax-error #f "Bad syntax" stx))))

(def (core-expand-lambda% stx (wrap? #t))
  (core-expand-lambda%/env stx wrap?
                           (current-expander-phi)
                           (current-expander-context)
                           (current-expander-marks)))

(def (core-expand-case-lambda% stx)
  (core-syntax-case stx ()
    ((_ . clauses)
     (stx-list? clauses)
     (let ((phi (current-expander-phi))
           (ctx (current-expander-context))
           (marks (current-expander-marks)))
       (core-quote-form/env
        '%#case-lambda
        (stx-map
         (lambda (clause)
           (core-expand-lambda%/env
            (stx-wrap-source
             (cons '%#case-lambda-clause clause)
             (or (stx-source clause)
                 (stx-source stx)))
            #f phi ctx marks))
         clauses)
        (stx-source stx)
        ctx marks)))))

;;; local bindings
;; Single-pass `let-values` expansion (`inv_SinglePassLetAndLambdaOrderExact`):
;; unwraps `hd` once, expands RHS in outer `ctx`, then binds+quotes LHS in `new-ctx`.
(def (core-expand-let-values%/env stx phi ctx marks)
  (let* ((p1 (stx-pair-e stx))
         (p2 (and p1 (stx-pair-e (cdr p1)))))
    (if (not p2)
      (raise-syntax-error #f "Bad syntax" stx)
      (let ((hd (car p2))
            (body (cdr p2)))
        (let ((hdp (stx-pair-e hd)))
          (cond
           ((not hdp)
            (if (stx-null? hd)
              (let ((new-ctx (make-local-context ctx)))
                (parameterize ((current-expander-context new-ctx))
                  (core-quote-form/env
                   '%#let-values
                   [[] (core-expand-local-block/env stx body phi new-ctx marks)]
                   (stx-source stx)
                   new-ctx marks)))
              (raise-syntax-error #f "Bad syntax" stx)))
           ((stx-null? (cdr hdp))
            ;; Zero-list single-binding fast path (`(((x ...) expr))`)
            (let* ((bp1 (stx-pair-e (car hdp)))
                   (bp2 (and bp1 (stx-pair-e (cdr bp1)))))
              (if (and bp2 (stx-null? (cdr bp2)))
                (let ((pbhd (core-parse-bind-values (car bp1))))
                  (if (##eq? pbhd (+invalid-bind+))
                    (raise-syntax-error #f "Bad syntax" stx)
                    (let ((eexpr (core-expand-expression/env (car bp2) phi ctx marks))
                          (new-ctx (make-local-context ctx)))
                      (parameterize ((current-expander-context new-ctx))
                        (let ((qbhd (core-bind-and-quote-parsed-values!/env pbhd #f phi new-ctx marks)))
                          (core-quote-form/env
                           '%#let-values
                           [[[qbhd eexpr]]
                            (core-expand-local-block/env stx body phi new-ctx marks)]
                           (stx-source stx)
                           new-ctx marks))))))
                (raise-syntax-error #f "Bad syntax" stx))))
           (else
            (let ((parsed (core-parse-let-bindings hdp)))
              (if (not parsed)
                (raise-syntax-error #f "Bad syntax" stx)
                (let ((expressions
                       (let lp ((rest parsed) (acc '()))
                         (if (pair? rest)
                           (lp (cdr rest)
                               (cons (core-expand-expression/env (cdar rest) phi ctx marks) acc))
                           (reverse! acc))))
                      (new-ctx (make-local-context ctx)))
                  (parameterize ((current-expander-context new-ctx))
                    (let ((qbinds
                           (let lp ((rest parsed) (es expressions) (acc '()))
                             (if (pair? rest)
                               (let ((qb (core-bind-and-quote-parsed-values!/env
                                          (caar rest) #f phi new-ctx marks)))
                                 (lp (cdr rest) (cdr es) (cons [qb (car es)] acc)))
                               (reverse! acc)))))
                      (core-quote-form/env
                       '%#let-values
                       [qbinds (core-expand-local-block/env stx body phi new-ctx marks)]
                       (stx-source stx)
                       new-ctx marks)))))))))))))

(def (core-expand-let-values% stx)
  (core-expand-let-values%/env stx
                               (current-expander-phi)
                               (current-expander-context)
                               (current-expander-marks)))

;; Single-pass `letrec-values` / `letrec*-values` expansion (`inv_SinglePassLetAndLambdaOrderExact`):
;; binds all LHS in `new-ctx` before expanding RHS in `new-ctx`, then quotes LHS and expands body.
(def (core-expand-letrec-values%/env stx form phi ctx marks)
  (let* ((p1 (stx-pair-e stx))
         (p2 (and p1 (stx-pair-e (cdr p1)))))
    (if (not p2)
      (raise-syntax-error #f "Bad syntax" stx)
      (let ((hd (car p2))
            (body (cdr p2)))
        (let ((hdp (stx-pair-e hd)))
          (if (not hdp)
            (if (stx-null? hd)
              (let ((new-ctx (make-local-context ctx)))
                (parameterize ((current-expander-context new-ctx))
                  (core-quote-form/env
                   form
                   [[] (core-expand-local-block/env stx body phi new-ctx marks)]
                   (stx-source stx)
                   new-ctx marks)))
              (raise-syntax-error #f "Bad syntax" stx))
            (let ((parsed (core-parse-let-bindings hdp)))
              (if (not parsed)
                (raise-syntax-error #f "Bad syntax" stx)
                (let ((new-ctx (make-local-context ctx)))
                  (parameterize ((current-expander-context new-ctx))
                    (let lp ((rest parsed))
                      (when (pair? rest)
                        (core-bind-parsed-values!/env (caar rest) #f phi new-ctx marks)
                        (lp (cdr rest))))
                    (let ((bindings
                           (let lp ((rest parsed) (acc '()))
                             (if (pair? rest)
                               (let* ((pb (car rest))
                                      (e (core-expand-expression/env (cdr pb) phi new-ctx marks)))
                                 (lp (cdr rest)
                                     (cons [(core-quote-parsed-values/env (car pb) new-ctx marks) e] acc)))
                               (reverse! acc)))))
                      (core-quote-form/env
                       form
                       [bindings (core-expand-local-block/env stx body phi new-ctx marks)]
                       (stx-source stx)
                       new-ctx marks))))))))))))

(def (core-expand-letrec-values% stx (form '%#letrec-values))
  (core-expand-letrec-values%/env stx form
                                  (current-expander-phi)
                                  (current-expander-context)
                                  (current-expander-marks)))

(def (core-expand-letrec*-values% stx)
  (core-expand-letrec-values%/env stx '%#letrec*-values
                                  (current-expander-phi)
                                  (current-expander-context)
                                  (current-expander-marks)))

(def (core-expand-let-bind? stx)
  (and (stx-list? stx)
       (stx-andmap (lambda (bind)
                     (core-syntax-case bind ()
                       ((hd _) (core-bind-values? hd))
                       (else #f)))
                   stx)))

(def (core-expand-let-bind-expression/env bind phi ctx marks)
  (core-syntax-case bind ()
    ((_ expr) (core-expand-expression/env expr phi ctx marks))))

(def (core-expand-let-bind-expression bind)
  (core-syntax-case bind ()
    ((_ expr) (core-expand-expression expr))))

(def (core-expand-let-bind-values!/env bind phi ctx marks)
  (core-syntax-case bind ()
    ((hd _) (core-bind-values!/env hd #f phi ctx marks))))

(def (core-expand-let-bind-values! bind)
  (core-syntax-case bind ()
    ((hd _) (core-bind-values! hd))))

(def (core-expand-let-bind-quote/env bind expr ctx marks)
  (core-syntax-case bind ()
    ((hd _) [(core-quote-bind-values/env hd ctx marks) expr])))

(def (core-expand-let-bind-quote bind expr)
  (core-syntax-case bind ()
    ((hd _) [(core-quote-bind-values hd) expr])))

(def (core-expand-let-syntax% stx)
  (core-syntax-case stx ()
    ((_ hd . body)
     (core-expand-let-bind-syntax? hd)
     (let (expanders (stx-map core-expand-let-bind-syntax-expression hd))
       (parameterize ((current-expander-context (make-local-context)))
         (stx-for-each core-expand-let-bind-syntax! hd expanders)
         (core-expand-local-block stx body))))))

(def (core-expand-letrec-syntax% stx)
  (core-syntax-case stx ()
    ((_ hd . body)
     (core-expand-let-bind-syntax? hd)
     (parameterize ((current-expander-context (make-local-context)))
       (stx-for-each core-expand-let-bind-syntax!
                     hd (make-list (stx-length hd) #!void))
       (stx-for-each (cut core-expand-let-bind-syntax! <> <> #t)
                     hd (stx-map core-expand-let-bind-syntax-expression hd))
       (core-expand-local-block stx body)))))

(def (core-expand-let-bind-syntax? stx)
  (and (stx-list? stx)
       (stx-andmap (lambda (bind)
                     (core-syntax-case bind ()
                       ((hd _) (identifier? hd))
                       (else #f)))
                   stx)))

(def (core-expand-let-bind-syntax-expression bind)
  (core-syntax-case bind ()
    ((_ expr)
     (let-values (((_ e) (core-expand-expression+1 expr)))
       e))))

(def (core-expand-let-bind-syntax! bind e (rebind? #f))
  (core-syntax-case bind ()
    ((id _) (core-bind-syntax! id e rebind?))))

;;; expressions
(def (core-expand-expression%/env stx phi ctx marks)
  (core-syntax-case stx ()
    ((_ expr)
     (core-expand-expression/env expr phi ctx marks))))

(def (core-expand-expression% stx)
  (core-expand-expression%/env stx
                               (current-expander-phi)
                               (current-expander-context)
                               (current-expander-marks)))

(def (core-expand-quote%/env stx phi ctx marks)
  (core-syntax-case stx ()
    ((_ e)
     (core-quote-form/env '%#quote [(syntax->datum e)] (stx-source stx) ctx marks))))

(def (core-expand-quote% stx)
  (core-expand-quote%/env stx
                          (current-expander-phi)
                          (current-expander-context)
                          (current-expander-marks)))

(def (core-expand-quote-syntax%/env stx phi ctx marks)
  (core-syntax-case stx ()
    ((_ e)
     (core-quote-form/env '%#quote-syntax [(core-quote-syntax/env e #f ctx marks)]
                          (stx-source stx) ctx marks))))

(def (core-expand-quote-syntax% stx)
  (core-expand-quote-syntax%/env stx
                                 (current-expander-phi)
                                 (current-expander-context)
                                 (current-expander-marks)))

(def (core-expand-call%/env stx phi ctx marks)
  (def (expand-runtime-call rator-expr args)
    (let ((eargs (let lp ((rest args) (acc []))
                   (let ((p (stx-pair-e rest)))
                     (if p
                       (lp (cdr p)
                           (cons (core-expand-expression/env (car p) phi ctx marks) acc))
                       (reverse! acc))))))
      (core-quote-form/env
       '%#call
       (cons rator-expr eargs)
       (stx-source stx)
       ctx marks)))

  (core-syntax-case stx ()
    ((_ rator . args)
     (stx-list? args)
     (let (rator-expr (core-expand-expression/env rator phi ctx marks))
       (core-syntax-case rator-expr (%#ref)
         ((%#ref id)
          (cond
           ((resolve-identifier/env id phi ctx marks)
            => (lambda (bind)
                 (let again ((bind bind))
                   (cond
                    ((and (runtime-binding? bind) (runtime-binding-macro bind))
                     => (lambda (macro)
                          (core-expand-expression/env
                           (stx-wrap-source
                            (cons macro args)
                            (stx-source stx))
                           phi ctx marks)))
                    ((import-binding? bind)
                     (again (import-binding-e bind)))
                    (else
                     (expand-runtime-call rator-expr args))))))
           (else
            (expand-runtime-call rator-expr args))))
         (else
          (expand-runtime-call rator-expr args)))))))

(def (core-expand-call% stx)
  (core-expand-call%/env stx
                         (current-expander-phi)
                         (current-expander-context)
                         (current-expander-marks)))

(def (core-expand-if%/env stx phi ctx marks)
  (core-syntax-case stx ()
    ((_ test K E)
     (core-quote-form/env
      '%#if
      [(core-expand-expression/env test phi ctx marks)
       (core-expand-expression/env K phi ctx marks)
       (core-expand-expression/env E phi ctx marks)]
      (stx-source stx)
      ctx marks))))

(def (core-expand-if% stx)
  (core-expand-if%/env stx
                       (current-expander-phi)
                       (current-expander-context)
                       (current-expander-marks)))

(def (core-expand-ref%/env stx phi ctx marks)
  (core-syntax-case stx ()
    ((_ id)
     (identifier? id)
     (core-quote-form/env
      '%#ref
      [(core-quote-runtime-ref/env id stx phi ctx marks)]
      (stx-source stx)
      ctx marks))))

(def (core-expand-ref% stx)
  (core-expand-ref%/env stx
                        (current-expander-phi)
                        (current-expander-context)
                        (current-expander-marks)))

(def (core-expand-setq%/env stx phi ctx marks)
  (core-syntax-case stx ()
    ((_ id expr)
     (identifier? id)
     (core-quote-form/env
      '%#set!
      [(core-quote-runtime-ref/env id stx phi ctx marks)
       (core-expand-expression/env expr phi ctx marks)]
      (stx-source stx)
      ctx marks))))

(def (core-expand-setq% stx)
  (core-expand-setq%/env stx
                         (current-expander-phi)
                         (current-expander-context)
                         (current-expander-marks)))

;;; macros
(def (macro-expand-extern stx)
  (define (generate body)
    (let lp ((rest body) (ns (core-context-namespace)) (r '()))
      (core-syntax-case rest ()
        ((namespace: ns . rest)
         (let (ns (cond
                   ((identifier? ns)
                    (symbol->string (stx-e ns)))
                   ((or (stx-string? ns) (stx-false? ns))
                    (stx-e ns))
                   (else
                    (raise-syntax-error #f "Bad syntax; extern expects namespace identifier" stx ns))))
           (lp rest ns r)))
        ((hd . rest)
         (if (identifier? hd)
           (lp rest ns
               (cons [hd (if ns (stx-identifier hd ns "#" hd) hd)] r))
           (core-syntax-case hd ()
             ((id eid)
              (and (identifier? id) (identifier? eid))
              (lp rest ns (cons [id eid] r))))))
        (() (reverse r)))))

  (core-syntax-case stx ()
    ((_ . body)
     (stx-list? body)
     (core-cons '%#extern
                (generate body)))))

(def (macro-expand-lambda% stx)
  (core-syntax-case stx ()
    ((_ hd . body)
     (and (stx-andmap identifier? hd)
          (stx-list? body)
          (not (stx-null? body)))
     (core-cons* '%#lambda
                 (stx-map identity hd)
                 body))))

(def (macro-expand-case-lambda stx)
  (def (generate clause)
    (core-syntax-case clause ()
      ((hd . body)
       (and (stx-andmap identifier? hd)
            (stx-list? body)
            (not (stx-null? body)))
       (stx-wrap-source
        (cons (stx-map identity hd)
              body)
        (stx-source clause)))
      (else
       (raise-syntax-error #f "Bad syntax; malformed clause" stx clause))))

  (core-syntax-case stx ()
    ((_ . clauses)
     (stx-list? clauses)
     (core-cons '%#case-lambda
                (stx-map generate clauses)))))

(def (macro-expand-let-values stx (form '%#let-values))
  (def (generate bind)
    (core-syntax-case bind ()
      ((ids expr)
       (stx-andmap identifier? ids)
       [(stx-map identity ids) expr])
      (else
       (raise-syntax-error #f "Bad syntax; malformed binding" stx bind))))

  (core-syntax-case stx ()
    ((_ hd . body)
     (and (stx-list? hd)
          (stx-list? body)
          (not (stx-null? body)))
     (core-cons* form
                 (stx-map generate hd)
                 body))))

(def (macro-expand-letrec-values stx)
  (macro-expand-let-values stx '%#letrec-values))
(def (macro-expand-letrec*-values stx)
  (macro-expand-let-values stx '%#letrec*-values))

(def (macro-expand-if stx)
  (core-syntax-case stx ()
    ((_ test K)
     (core-list '%#if test K #!void))
    ((_ test K E)
     (core-list '%#if test K E))))

;;; user identifiers
(def (free-identifier=? xid yid)
  (let* ((phi (current-expander-phi))
         (x-sq? (and (##structure? xid) (##eq? (##structure-type xid) syntax-quote::t)))
         (y-sq? (and (##structure? yid) (##eq? (##structure-type yid) syntax-quote::t))))
    (let-values (((xe ye)
                  (if (and x-sq? y-sq?)
                    (values (resolve-identifier xid phi)
                            (resolve-identifier yid phi))
                    (let ((ctx (current-expander-context))
                          (marks (current-expander-marks)))
                      (values (resolve-identifier/env xid phi ctx marks)
                              (resolve-identifier/env yid phi ctx marks))))))
      (cond
       ((and xe ye)                     ; both bound
        (or (eq? xe ye)
            (and (binding? xe)
                 (binding? ye)
                 (eq? (&binding-id xe) (&binding-id ye)))))
       ((or xe ye) #f)                  ; one bound
       (else                            ; none bound
        (stx-eq? xid yid))))))

(def (bound-identifier=? xid yid)
  (def (context e)
    (if (syntax-quote? e)
      (&syntax-quote-context e)
      (current-expander-context)))

  (def (marks e)
    (cond
     ((symbol? e) [])
     ((identifier-wrap? e)
      (&identifier-wrap-marks e))
     (else
      (&syntax-quote-marks e))))

  (def (unwrap e)
    (if (symbol? e) e
        (syntax-local-unwrap e)))

  (let ((x (unwrap xid))
        (y (unwrap yid)))
    (and (stx-eq? x y)
         (eq? (context x) (context y))
         (equal? (marks x) (marks y)))))

(def (underscore? stx)
  (and (identifier? stx)
       (core-identifier=? stx '_)))

(def (ellipsis? stx)
  (and (identifier? stx)
       (core-identifier=? stx '...)))

(def (check-duplicate-identifiers stx (where stx))
  (let (ids (syntax->list stx))
    (if (fx<= (length ids) 16)
      (let lp ((rest ids))
        (match rest
          ([hd . rest]
           (cond
            ((not (identifier? hd))
             (raise-syntax-error #f "Bad identifier" where hd))
            ((find (cut bound-identifier=? <> hd) rest)
             (raise-syntax-error #f "Duplicate identifier" where hd))
            (else
             (lp rest))))
          (else #t)))
      (let (seen (make-hash-table-eq))
        (let lp ((rest ids))
          (match rest
            ([hd . rest]
             (if (not (identifier? hd))
               (raise-syntax-error #f "Bad identifier" where hd)
               (let* ((sym (stx-e hd))
                      (bucket (hash-get seen sym)))
                 (if (and bucket (find (cut bound-identifier=? <> hd) bucket))
                   (raise-syntax-error #f "Duplicate identifier" where hd)
                   (begin
                     (hash-put! seen sym (if bucket (cons hd bucket) [hd]))
                     (lp rest))))))
            (else #t)))))))

;;; etc
(def (core-bind-values? stx)
  (stx-andmap (lambda (x) (or (identifier? x) (stx-false? x)))
              stx))

(def (core-bind-values!/env stx rebind? phi ctx marks)
  (let lp ((rest stx))
    (let ((p (stx-pair-e rest)))
      (if p
        (let ((id (car p)))
          (when (identifier? id)
            (core-bind-runtime!/env id rebind? phi ctx marks))
          (lp (cdr p)))
        (when (identifier? rest)
          (core-bind-runtime!/env rest rebind? phi ctx marks))))))

(def (core-bind-values! stx
                        (rebind? #f)
                        (phi (current-expander-phi))
                        (ctx (current-expander-context)))
  (core-bind-values!/env stx rebind? phi ctx (current-expander-marks)))

(def (core-quote-bind-values/env stx ctx marks)
  (let lp ((rest stx))
    (let ((p (stx-pair-e rest)))
      (if p
        (let ((x (car p)))
          (cons (and (identifier? x) (core-quote-syntax/env x #f ctx marks))
                (lp (cdr p))))
        (if (stx-null? rest)
          []
          (and (identifier? rest) (core-quote-syntax/env rest #f ctx marks)))))))

(def (core-quote-bind-values stx)
  (core-quote-bind-values/env stx (current-expander-context) (current-expander-marks)))

(def (core-runtime-ref? stx)
  (and (identifier? stx)
       (let (bind (resolve-identifier stx))
         (or (not bind)
             (runtime-binding? bind)))))

(def (core-quote-runtime-ref id form)
  (core-quote-runtime-ref/env id form
                              (current-expander-phi)
                              (current-expander-context)
                              (current-expander-marks)))

(def (core-bind-runtime!/env id rebind? phi ctx marks)
  (let* ((key (core-identifier-key/env id marks))
         (eid (make-binding-id key #f phi ctx))
         (bind
          (cond
           ((and (##structure? ctx)
                 (##eq? (##type-id (##structure-type ctx)) 'gx#local-context::t))
            (make-local-binding eid key phi))
           ((module-context? ctx)
            (make-module-binding eid key phi ctx))
           ((top-context? ctx)
            (make-top-binding eid key phi))
           (else
            (make-runtime-binding eid key phi))))
         (rebind-fn
          (cond
           ((not rebind?) core-context-rebind?)
           ((procedure? rebind?) rebind?)
           (else true))))
    (core-bind! key bind rebind-fn phi ctx)))

(def (core-bind-runtime! id
                         (rebind? #f)
                         (phi (current-expander-phi))
                         (ctx (current-expander-context)))
  (core-bind-runtime!/env id rebind? phi ctx (current-expander-marks)))

(def (core-bind-runtime-reference! id eid
                                   (rebind? #f)
                                   (phi (current-expander-phi))
                                   (ctx (current-expander-context)))
  (let* ((key (core-identifier-key id))
         (bind
          (cond
           ((module-context? ctx)
            (make-module-binding eid key phi ctx))
           ((top-context? ctx)
            (make-top-binding eid key phi))
           (else
            (make-runtime-binding eid key phi)))))
    (bind-identifier! id bind rebind? phi ctx)))

(def (core-bind-extern! id eid
                        (rebind? #f)
                        (phi (current-expander-phi))
                        (ctx (current-expander-context)))
  (bind-identifier! id
                    (make-extern-binding eid (core-identifier-key id) phi)
                    rebind? phi ctx))

(def (core-bind-syntax! id e
                        (rebind? #f)
                        (phi (current-expander-phi))
                        (ctx (current-expander-context)))
  (bind-identifier! id
                    (let ((key (core-identifier-key id))
                          (e (if (or (expander? e) (expander-context? e)) e
                                 (make-user-expander e ctx phi))))
                      (make-syntax-binding (make-binding-id key #t phi ctx) key phi e))
                    rebind? phi ctx))

(def (core-bind-root-syntax! id e (rebind? #f))
  (core-bind-syntax! id e rebind? 0 (core-context-root)))

(def (core-bind-alias! id alias-id
                       (rebind? #f)
                       (phi (current-expander-phi))
                       (ctx (current-expander-context)))
  (bind-identifier! id
                    (let (key (core-identifier-key id))
                      (make-alias-binding (make-binding-id key #t phi ctx) key phi
                                          alias-id))
                    rebind? phi ctx))

(def (make-binding-id key
                      (syntax? #f)
                      (phi (current-expander-phi))
                      (ctx (current-expander-context)))
  (cond
   ((uninterned-symbol? key)
    (core-module-gensym 'L))
   ((pair? key)
    (core-module-gensym (car key)))
   ((top-context? ctx)
    (let (ns (core-context-namespace ctx))
      (cond
       ((and (fxzero? phi) (not syntax?))
        (if ns
          (make-symbol ns "#" key)
          key))
       (syntax?
        (make-symbol (or ns "") "[:" (number->string phi) ":]#" key))
       (else
        (make-symbol (or ns "") "[" (number->string phi) "]#" key)))))
   (else
    (core-module-gensym key))))

;; Register canonical + env-threaded core expression expander hooks (`inv_CoreExprCanonicalProcGuard`).
(__register-core-expr-env-hooks!
 core-expand-call% core-expand-call%/env
 core-expand-if% core-expand-if%/env
 core-expand-ref% core-expand-ref%/env
 core-expand-setq% core-expand-setq%/env
 core-expand-quote% core-expand-quote%/env
 core-expand-quote-syntax% core-expand-quote-syntax%/env
 core-expand-begin-annotation% core-expand-begin-annotation%/env
 core-expand-expression% core-expand-expression%/env
 core-expand-lambda% core-expand-lambda%/env
 core-expand-let-values% core-expand-let-values%/env
 core-expand-letrec-values% core-expand-letrec-values%/env
 core-expand-letrec*-values% core-expand-letrec-values%/env)
