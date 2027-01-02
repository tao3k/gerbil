;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil.expander top syntax
prelude: "../core"
package: gerbil/expander
namespace: gx

(export #t)
(import "common" "stx" "core")
(extern namespace: #f __current-load-path)
(declare (not safe))

;; Matches compiler-emitted type section paths: "<mod>~<phi>~types" or
;; "<mod>~<phi>~types-<n>".
(def (meta-type-section-path? path)
  (and (string? path)
       (let (len (string-length path))
         (and (fx> len 7)
              (let (end
                    (let loop ((i (fx1- len)))
                      (cond
                       ((fx< i 0) len)
                       ((let (c (string-ref path i))
                          (and (char>=? c #\0) (char<=? c #\9)))
                        (loop (fx1- i)))
                       ((and (eq? (string-ref path i) #\-) (fx< i (fx1- len)))
                        i)
                       (else len))))
                (and (fx>= end 8)
                     (eq? (string-ref path (fx- end 6)) #\~)
                     (eq? (string-ref path (fx- end 5)) #\t)
                     (eq? (string-ref path (fx- end 4)) #\y)
                     (eq? (string-ref path (fx- end 3)) #\p)
                     (eq? (string-ref path (fx- end 2)) #\e)
                     (eq? (string-ref path (fx- end 1)) #\s)
                     (let loop ((i (fx- end 7)) (digits? #f))
                       (cond
                        ((fx< i 0) #f)
                        ((let (c (string-ref path i))
                           (and (char>=? c #\0) (char<=? c #\9)))
                         (loop (fx1- i) #t))
                        (else
                         (and digits? (eq? (string-ref path i) #\~)))))))))))

(def (core-meta-type-section-load stx)
  (and (current-expander-interface?)
       (core-syntax-case stx (%#begin-syntax %#call %#ref %#quote)
         ((%#begin-syntax (%#call (%#ref load-id) (%#quote path)))
          (and (identifier? load-id)
               (eq? (stx-e load-id) 'load-module)
               (stx-string? path)
               (let (p (stx-e path))
                 (and (meta-type-section-path? p) p))))
         (else #f))))

;; Matches compiler-emitted phase syntax section paths: "<mod>~<n>" where n >= 1.
(def (meta-syntax-section-path? path)
  (and (string? path)
       (let (len (string-length path))
         (and (fx> len 2)
              (let loop ((i (fx1- len)) (digits? #f) (nonzero? #f))
                (cond
                 ((fx< i 0) #f)
                 ((let (c (string-ref path i))
                    (and (char>=? c #\0) (char<=? c #\9)))
                  (loop (fx1- i) #t (or nonzero? (not (eq? (string-ref path i) #\0)))))
                 (else
                  (and digits? nonzero? (eq? (string-ref path i) #\~)))))))))

(def (core-meta-syntax-section-load stx)
  (and (current-expander-interface?)
       (core-syntax-case stx (%#begin-syntax %#call %#ref %#quote)
         ((%#begin-syntax (%#call (%#ref load-id) (%#quote path)))
          (and (identifier? load-id)
               (eq? (stx-e load-id) 'load-module)
               (stx-string? path)
               (let (p (stx-e path))
                 (and (meta-syntax-section-path? p) p))))
         (else #f))))

(def (core-meta-define-syntax-ref stx)
  (core-syntax-case stx (%#define-syntax)
    ((%#define-syntax id eid)
     (and (identifier? id)
          (identifier? eid)
          (not (syntax-wrap? eid))
          (let (sym (stx-e eid))
            (and (symbol? sym) (cons id sym)))))
    (else #f)))

(def (core-bind-deferred-syntax! id ds
                                 (phi (current-expander-phi))
                                 (ctx (current-expander-context)))
  (let* ((key (core-identifier-key id))
         (bind (make-syntax-binding (make-binding-id key #t phi ctx) key phi ds)))
    (bind-identifier! id bind #f phi ctx)
    bind))

(def (core-seal-deferred-syntax! ds modpath entries ctx phi saved-path saved-load-path)
  (let* ((n (let loop ((xs entries) (c 0))
              (if (pair? xs) (loop (##cdr xs) (fx+ c 2)) c)))
         (vec (make-vector n)))
    (let fill ((xs (reverse! entries)) (i 0))
      (when (pair? xs)
        (let (p (##car xs))
          (##vector-set! vec i (##car p))
          (##vector-set! vec (fx1+ i) (##cdr p)))
        (fill (##cdr xs) (fx+ i 2))))
    (&deferred-syntax-thunk-set! ds
      (lambda ()
        (parameterize ((current-expander-context ctx)
                       (current-expander-phi phi)
                       (current-expander-marks [])
                       (current-expander-path saved-path)
                       (current-expander-interface? #f)
                       (__current-load-path saved-load-path))
          (parameterize ((current-expander-phi (fx1+ phi)))
            (load-module modpath))
          (let loop ((i 0))
            (when (fx< i n)
              (let* ((bind (##vector-ref vec i))
                     (sym  (##vector-ref vec (fx1+ i)))
                     (val  (##global-var-ref (##make-global-var sym))))
                (let (e (if (##unbound? val)
                          (let-values (((_ ev) (core-expand-expression+1 sym))) ev)
                          val))
                  (&syntax-binding-e-set! bind
                    (if (or (expander? e) (expander-context? e)) e
                        (make-user-expander e ctx phi)))))
              (loop (fx+ i 2)))))))
    (core-defer-module-syntax! ctx phi ds)))

;; Extract the bare global symbol from an interface's (%#ref sym) type reference
;; so deferred modules do not retain AST wrappers across GCs and resolve types
;; directly once their ~types section is loaded.
(def (interface-type-ref-symbol expr)
  (and (not (syntax-wrap? expr))
       (let (e (stx-e expr))
         (and (pair? e)
              (let (head (##car e))
                (and (not (syntax-wrap? head))
                     (eq? (stx-e head) '%#ref)))
              (let (tail (##cdr e))
                (and (not (syntax-wrap? tail))
                     (let (te (stx-e tail))
                       (and (pair? te)
                            (null? (##cdr te))
                            (let (id (##car te))
                              (and (not (syntax-wrap? id))
                                   (let (sym (stx-e id))
                                     (and (symbol? sym) sym))))))))))))

(def (core-compact-pending-types pending)
  (let loop ((rest pending) (nrefs 0) (refs []) (others []))
    (match rest
      ([entry . tl]
       (let ((bind (##car entry))
             (props (##cdr entry)))
         (let (sym (and (stx-eq? (##car props) type:)
                        (interface-type-ref-symbol (##cadr props))))
           (if sym
             (loop tl (fx+ nrefs 2) (cons* bind sym refs) others)
             (loop tl nrefs refs (cons entry others))))))
      (else
       (let (vec (and (fx> nrefs 0) (make-vector nrefs)))
         (when vec
           (let fill ((xs refs) (i 0))
             (when (pair? xs)
               (##vector-set! vec i (##car xs))
               (fill (##cdr xs) (fx1+ i)))))
         (values vec (reverse! others)))))))

(def (core-bind-compact-type-refs! vec)
  (let (len (##vector-length vec))
    (let loop ((i 0))
      (when (fx< i len)
        (let* ((bind (##vector-ref vec i))
               (sym  (##vector-ref vec (fx1+ i)))
               (val  (##global-var-ref (##make-global-var sym))))
          (if (##unbound? val)
            (core-bind-runtime-properties! bind [type: ['%#ref sym]])
            (runtime-binding-type-set! bind val)))
        (loop (fx+ i 2))))))

(def (core-finish-pending-types! deferred-modules pending-types)
  (let ((ctx (current-expander-context))
        (phi (current-expander-phi)))
    (if (and (current-expander-interface?)
             (module-context? ctx)
             (or (pair? deferred-modules) (pair? pending-types)))
      (let-values (((ref-vec other-pending) (core-compact-pending-types pending-types)))
        (let ((mods (reverse! deferred-modules))
              (saved-path (current-expander-path))
              (saved-load-path (load-path)))
          (core-defer-module-types! ctx phi
            (lambda ()
              (parameterize ((current-expander-context ctx)
                             (current-expander-phi phi)
                             (current-expander-marks [])
                             (current-expander-path saved-path)
                             (current-expander-interface? #f)
                             (__current-load-path saved-load-path))
                (unless (null? mods)
                  (parameterize ((current-expander-phi (fx1+ phi)))
                    (for-each load-module mods)))
                (when ref-vec
                  (core-bind-compact-type-refs! ref-vec))
                (unless (null? other-pending)
                  (core-bind-pending-types! other-pending)))))))
      (begin
        (for-each load-module (reverse! deferred-modules))
        (core-bind-pending-types! pending-types)))))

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
  (def pending-types [])
  (def deferred-type-modules [])
  (def (expand-special hd K rest r)
    (let (K* (lambda (e) (K rest (cons e r))))
      (core-syntax-case hd (%#begin-syntax
                            %#define-values %#define-syntax %#define-alias
                            %#define-runtime
			    %#bind-runtime-properties!)
        ((%#begin-syntax . _)
         (cond
          ((core-meta-type-section-load hd)
           => (lambda (path)
                (set! deferred-type-modules (cons path deferred-type-modules))
                (K rest r)))
          (else
           (K* (core-expand-begin-syntax% hd)))))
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
        ((%#define-runtime id eid . props)
         (and (identifier? id) (identifier? eid) (stx-list? props)
              (not (stx-null? props)))
         (let (head (core-expand-define-runtime% (core-cons '%#define-runtime [id eid])))
           (set! pending-types
             (core-bind-head-properties! (core-resolve-binding-identifier id) props pending-types #t))
           (K* head)))
        ((%#define-runtime . _)
         (K* (core-expand-define-runtime% hd)))
	;; TODO generalize for multi-value properties
	((%#bind-runtime-properties! (id) props)
	 (let (bind (resolve-identifier id))
	   (set! pending-types (core-bind-head-properties! bind props pending-types))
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
           ((form . _)
            (core-bound-identifier? form special-form-binding?)
            (lp rest (cons hd body) (cons hd ebody)))
           (else
            (let (expr (core-expand-expression hd))
              (lp rest (cons expr body) (cons expr ebody))))))
        (else
         (values body
                 (eval-syntax*
                  (core-quote-syntax
                   (core-cons '%#begin ebody)
                   (stx-source stx))))))))

  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (let (rbody (core-expand-block stx expand-special #f
                   (lambda (expr)
                     (if (null? pending-types) (core-expand-expression expr) expr))))
      (core-finish-pending-types! deferred-type-modules pending-types)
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
(def (core-expand-begin-annotation% stx)
  (core-syntax-case stx ()
    ((_ ann expr)
     (core-quote-syntax
      [(core-quote-syntax '%#begin-annotation) ann
       (core-expand-expression expr)]
      (stx-source stx)))))

;; local expression blocks -- lambda/let mf
(def (core-expand-local-block stx body)
  (def (expand-special hd K rest r)
    (K [] (cons (expand-internal hd rest) r)))

  (def (expand-internal hd rest)
    (parameterize ((current-expander-context (make-local-context)))
      (wrap-internal
       (core-expand-block
        (stx-wrap-source (cons* '%#begin hd rest)
                         (stx-source stx))
        expand-internal-special #f))))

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

  (def (wrap-internal rbody)
    (let lp ((rest rbody) (decls []) (bind []) (body []))
      (core-syntax-case rest ()
        ((hd . rest)
         (core-syntax-case hd (%#define-values %#declare)
           ((%#define-values hd-bind expr)
            (lp rest decls
                (cons [(core-quote-bind-values hd-bind)
                       (core-expand-expression expr)]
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
                    (core-quote-syntax
                     (core-cons '%#begin body)
                     (stx-source stx)))))
                (body
                 (if (null? bind) body
                     (core-quote-syntax
                      [(core-quote-syntax '%#letrec*-values) bind body]
                      (stx-source stx)))))
           (if (null? decls) body
               (core-quote-syntax
                [(core-quote-syntax '%#begin-annotation) decls body]
                (stx-source stx))))))))

  (core-expand-block*
   (stx-wrap-source (cons '%#begin body)
                    (stx-source stx))
   expand-special))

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
       (core-bind-runtime-properties! bind props #t)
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

;; Keep macro and ordinary properties available during head expansion. Named
;; types can refer forward within this block and resolve after its syntax heads.
(def (core-bind-head-properties! bind props pending (interface? #f))
  (let loop ((rest props) (other []) (pending pending))
    (core-syntax-case rest ()
      ((key expr . tail)
       (or (memq (stx-e key) '(type: constructor-result: inferred-type:))
           (and interface? (eq? (stx-e key) template-type:)))
       (loop tail other (cons (cons bind [key expr]) pending)))
      ((key expr . tail)
       (loop tail (cons* expr key other) pending))
      (()
       (begin
         (unless (null? other)
           (core-bind-runtime-properties! bind (reverse! other) interface?))
         pending)))))

(def (core-bind-pending-types! pending)
  ;; Resolve declared procedure results before asking about initializers that
  ;; call those procedures. Visit inferred initializers in definition order.
  (let (entries (reverse! pending))
    (for-each
      (lambda (entry)
        (when (not (stx-eq? (cadr entry) inferred-type:))
          (core-bind-runtime-properties! (car entry) (cdr entry))))
      entries)
    (for-each
      (lambda (entry)
        (when (stx-eq? (cadr entry) inferred-type:)
          (core-bind-runtime-properties! (car entry) (cdr entry))))
      entries)))

(def (core-bind-runtime-properties! bind props (interface? #f))
  (def (eval-prop prop)
    (eval-expression+1 prop))

  (let loop ((rest props) (props []))
    (core-syntax-case rest ()
      ((key prop . rest)
       (stx-keyword? key)
       (let (key (stx-e key))
         (case key
           ((mutable:)
            (unless (and interface? (module-binding? bind) (eq? (stx-e prop) #t))
              (raise-syntax-error #f "Mutability is established by set! in the defining module" rest))
            (&runtime-binding-mutable?-set! bind #t)
            (loop rest props))
           ((macro:)
            (runtime-binding-macro-set! bind
                                        (if (identifier? prop)
                                          (core-quote-syntax prop)
                                          (eval-prop prop)))
            (loop rest props))
           ((inferred-type:)
            (let (type (eval-prop prop))
              (loop rest (if type (cons* type key props) props))))
           ((type:)
            (runtime-binding-type-set! bind
                                       (eval-prop prop))
            (loop rest props))
           (else
            (loop rest (cons* (eval-prop prop) key props))))))
      (()
       (unless (null? props)
         (binding-properties-set! bind (foldl cons (or (binding-properties bind) []) props)))))))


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
(def (core-expand-lambda% stx (wrap? #t))
  (core-syntax-case stx ()
    ((_ hd . body)
     (core-bind-values? hd)
     (parameterize ((current-expander-context (make-local-context)))
       (core-bind-values! hd)
       (let (body [(core-quote-bind-values hd)
                   (core-expand-local-block stx body)])
         (if wrap?
           (core-quote-syntax
            (core-cons '%#lambda body)
            (stx-source stx))
           body))))))

(def (core-expand-case-lambda% stx)
  (core-syntax-case stx ()
    ((_ . clauses)
     (stx-list? clauses)
     (core-quote-syntax
      (core-cons  '%#case-lambda
                  (stx-map
                   (lambda (clause)
                     (core-expand-lambda%
                      (stx-wrap-source
                       (cons '%#case-lambda-clause clause)
                       (or (stx-source clause)
                           (stx-source stx)))
                      #f))
                   clauses))
      (stx-source stx)))))

;;; local bindings
(def (core-expand-let-values% stx)
  (core-syntax-case stx ()
    ((_ hd . body)
     (core-expand-let-bind? hd)
     (let (expressions (stx-map core-expand-let-bind-expression hd))
       (parameterize ((current-expander-context (make-local-context)))
         (stx-for-each core-expand-let-bind-values! hd)
         (core-quote-syntax
          [(core-quote-syntax '%#let-values)
           (stx-map core-expand-let-bind-quote hd expressions)
           (core-expand-local-block stx body)]
          (stx-source stx)))))))

(def (core-expand-letrec-values% stx (form '%#letrec-values))
  (core-syntax-case stx ()
    ((_ hd . body)
     (core-expand-let-bind? hd)
     (parameterize ((current-expander-context (make-local-context)))
       (stx-for-each core-expand-let-bind-values! hd)
       (core-quote-syntax
        [(core-quote-syntax form)
         (stx-map core-expand-let-bind-quote hd
                  (stx-map core-expand-let-bind-expression hd))
         (core-expand-local-block stx body)]
        (stx-source stx))))))

(def (core-expand-letrec*-values% stx)
  (core-expand-letrec-values% stx '%#letrec*-values))

(def (core-expand-let-bind? stx)
  (and (stx-list? stx)
       (stx-andmap (lambda (bind)
                     (core-syntax-case bind ()
                       ((hd _) (core-bind-values? hd))
                       (((id) _ . props) (and (identifier? id) (stx-plist? props)))
                       (else #f)))
                   stx)))

(def (core-expand-let-bind-expression bind)
  (core-syntax-case bind ()
    ((_ expr . _) (core-expand-expression expr))))

(def (core-expand-let-bind-values! bind)
  (core-syntax-case bind ()
    ((hd _) (core-bind-values! hd))
    (((id) _ . props)
     (let (binding (core-bind-runtime! id))
       (core-bind-runtime-properties! binding props)))))

(def (core-expand-let-bind-quote bind expr)
  (core-syntax-case bind ()
    ((hd _ . _) [(core-quote-bind-values hd) expr])))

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
(def (core-expand-expression% stx)
  (core-syntax-case stx ()
    ((_ expr)
     (core-expand-expression expr))))

(def (core-expand-quote% stx)
  (core-syntax-case stx ()
    ((_ e)
     (core-quote-syntax
      [(core-quote-syntax '%#quote) (syntax->datum e)]
      (stx-source stx)))))

(def (core-expand-quote-syntax% stx)
  (core-syntax-case stx ()
    ((_ e)
     (core-quote-syntax
      [(core-quote-syntax '%#quote-syntax) (core-quote-syntax e)]
      (stx-source stx)))))

(def (core-expand-call% stx)
  (def (expand-runtime-call rator-expr args)
    (core-quote-syntax
     (core-cons* '%#call rator-expr
                 (stx-map core-expand-expression args))
     (stx-source stx)))

  (core-syntax-case stx ()
    ((_ rator . args)
     (stx-list? args)
     (let (rator-expr (core-expand-expression rator))
       (core-syntax-case rator-expr (%#ref)
         ((%#ref id)
          (cond
           ((core-resolve-binding-identifier id)
            => (lambda (bind)
                 (let again ((bind bind))
                   (cond
                    ((and (runtime-binding? bind) (runtime-binding-macro bind))
                     => (lambda (macro)
			  (core-expand-expression
                           (stx-wrap-source
                            (cons macro args)
                            (stx-source stx)))))
                    ((import-binding? bind)
                     (again (import-binding-e bind)))
                    (else
                     (expand-runtime-call rator-expr args))))))
           (else
            (expand-runtime-call rator-expr args))))
         (else
          (expand-runtime-call rator-expr args)))))))

(def (core-expand-if% stx)
  (core-syntax-case stx ()
    ((_ test K E)
     (core-quote-syntax
      [(core-quote-syntax '%#if)
       (core-expand-expression test)
       (core-expand-expression K)
       (core-expand-expression E)]
      (stx-source stx)))))

(def (core-expand-ref% stx)
  (core-syntax-case stx ()
    ((_ id)
     (identifier? id)
     (core-quote-syntax
      [(core-quote-syntax '%#ref) (core-quote-runtime-ref id stx)]
      (stx-source stx)))))

(def (core-expand-setq% stx)
  (core-syntax-case stx ()
    ((_ id expr)
     (identifier? id)
     (let* ((bind (resolve-identifier id))
            (type (and (runtime-binding? bind) (&runtime-binding-type bind)))
            (check (and type (method-ref type ':check-assignment)))
            (module? (module-binding? bind))
            (own? (and module? (eq? (&module-binding-context bind) (core-context-top)))))
       (cond
        ((or (extern-binding? bind)
             (and (not bind) (core-extern-symbol? (stx-e id))))
         (raise-syntax-error #f "Cannot assign an extern binding" stx id))
        ((and module? (not own?) (not (&runtime-binding-mutable? bind)))
         (raise-syntax-error #f "Cannot assign an imported binding without a set! in its defining module" stx id))
        ((and module? (not own?) (not check))
         (raise-syntax-error #f "Imported assignment requires a declared binding type; use a setter from the defining module" stx id)))
       ;; The lexical checker returns the value after applying the predicate
       ;; in its declaration scope. A declared type can then adapt that value.
       (let* ((target (core-quote-runtime-ref id stx))
              (guard (and (local-binding? bind)
                          (&binding-properties bind)
                          (pgetq check-assignment: (&binding-properties bind))))
              (value (if guard (core-list '%#call guard expr) expr))
              (rhs (core-expand-expression (if check (check type id value) value))))
         (when (runtime-binding? bind)
           (&runtime-binding-mutable?-set! bind #t))
         (core-quote-syntax
          [(core-quote-syntax '%#set!) target rhs]
          (stx-source stx)))))))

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
      (((id) expr . props)
       (and (identifier? id) (stx-plist? props))
       [[id] expr :: props])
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
  (compile-resolved-identifier=? xid yid (resolve-identifier xid) (resolve-identifier yid)))

(def (compile-resolved-identifier=? xid yid xe ye)
  (cond
   ((and xe ye)
    (or (eq? xe ye)
        (and (binding? xe) (binding? ye)
             (eq? (&binding-id xe) (&binding-id ye)))))
   ((or xe ye) #f)
   (else (stx-eq? xid yid))))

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
  (let lp ((rest (syntax->list stx)))
    (match rest
      ([hd . rest]
       (cond
        ((not (identifier? hd))
         (raise-syntax-error #f "Bad identifier" where hd))
        ((find (cut bound-identifier=? <> hd) rest)
         (raise-syntax-error #f "Duplicate identifier" where hd))
        (else
         (lp rest))))
      (else #t))))

;;; etc
(def (core-bind-values? stx)
  (stx-andmap (lambda (x) (or (identifier? x) (stx-false? x)))
              stx))

(def (core-bind-values! stx
                        (rebind? #f)
                        (phi (current-expander-phi))
                        (ctx (current-expander-context)))
  (stx-for-each
   (lambda (id)
     (when (identifier? id)
       (core-bind-runtime! id rebind? phi ctx)))
   stx))

(def (core-quote-bind-values stx)
  (stx-map (lambda (x)
             (and (identifier? x)
                  (core-quote-syntax x)))
           stx))

(def (core-runtime-ref? stx)
  (and (identifier? stx)
       (let (bind (core-resolve-binding-identifier stx))
         (or (not bind)
             (runtime-binding? bind)))))

(def (core-quote-runtime-ref id form)
  (let* ((sealed (sealed-syntax-unwrap id))
         ;; Give a macro's shared quote a separate terminal occurrence.
         (ref (if sealed
                (make-syntax-quote (&AST-e sealed) (&AST-source sealed)
                                   (&syntax-quote-context sealed) (&syntax-quote-marks sealed) #f)
                (core-quote-syntax id)))
         ;; Preserve any binding the shared quote already carries at this phase.
         ;; Only the returned occurrence gets pinned.
         (phi (current-expander-phi))
         (bind (core-resolve-binding-identifier (or sealed ref) phi)))
    (cond
     ((runtime-binding? bind)
      (&syntax-quote-binding-set! ref (if (fxzero? phi) bind (cons phi bind)))
      ref)
     ((not bind)
      (if (or (core-context-rebind? (core-context-top))
              (core-extern-symbol? (stx-e id)))
        ref
        (raise-syntax-error #f "Reference to unbound identifier" form id)))
     (else
      (raise-syntax-error #f "Bad syntax; not a runtime binding" form id)))))

(def (core-bind-runtime! id
                         (rebind? #f)
                         (phi (current-expander-phi))
                         (ctx (current-expander-context)))
  (let* ((key (core-identifier-key id))
         (eid (make-binding-id key #f phi ctx))
         (bind
          (cond
           ((module-context? ctx)
            (make-module-binding eid key phi ctx))
           ((top-context? ctx)
            (make-top-binding eid key phi))
           ((local-context? ctx)
            (make-local-binding eid key phi))
           (else
            (make-runtime-binding eid key phi)))))
    (bind-identifier! id bind rebind? phi ctx)))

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

;; How many hidden names each module has bound so far.
(def hidden-binding-counts
  (make-hash-table-eq weak-keys: #t))

;; A definition that a macro hides from the rest of the module. Its importers
;; may expand the source again in another process, and have to find the same name
;; as its own compilation: number it within its module, in order of definition.
(def (hidden-binding-id name ctx)
  (if (module-context? ctx)
    (let (count (fx1+ (or (hash-get hidden-binding-counts ctx) 0)))
      (hash-put! hidden-binding-counts ctx count)
      (string->uninterned-symbol
       (string-append (if (generated-name? name)
                        (generated-name-hint name)
                        (symbol->string name))
                      "-" (number->string count))))
    (gensym name)))

;; The part of a generated name that is the same in every compilation: without its
;; digits and the $% before them.
(def (generated-name-hint name)
  (let* ((str (symbol->string name))
         (start (string-contains str "$%")))
    (string-append
     (substring str 0 start)
     (list->string
      (filter (lambda (c) (not (or (eq? c #\%) (char-numeric? c))))
              (string->list (substring str (fx+ start 2) (string-length str))))))))

(def (make-binding-id key
                      (syntax? #f)
                      (phi (current-expander-phi))
                      (ctx (current-expander-context)))
  (cond
   ((uninterned-symbol? key)
    (hidden-binding-id 'L ctx))
   ((pair? key)
    (hidden-binding-id (if (uninterned-symbol? (car key)) 'L (car key)) ctx))
   ;; A macro can introduce a generated name without its mark.
   ((and (module-context? ctx) (generated-name? key))
    (hidden-binding-id key ctx))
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
    (gensym key))))
