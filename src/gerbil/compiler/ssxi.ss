;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; Prelude for compiler ssxi modules
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../core"
        "../core/expander"
        "../expander"
        "base" "optimize-base" "inference" (only-in "optimize-top" compile-inline-rule!))
(export #t ast-rules ast-case
        syntax with-syntax with-syntax*
        (import: "../core" "../core/expander" "../expander" "optimize-base"))

;; These declarations populate the optimizer tables while compiling builtin
;; signatures. Generated .ssxi files carry reader data for the corresponding
;; operations. Keep the tags here in sync with typedecl and read-ssxi! in
;; optimize.ss.
(defrules declare-inference-rules ()
  ((_ (name head premise ...) ...)
   (let (rules (optimizer-info-inference-rules (current-compile-optimizer-info)))
     (inference-add-rule! rules 'name 'head '(premise ...)) ...)))

;; Associate an ordinary binding ID with its optimizer type.
(defrules declare-type ()
  ((_ symbol type-expr)
   (identifier? #'symbol)
   (optimizer-declare-type! 'symbol type-expr)))

;; Register the class layout under its descriptor binding so instance types can
;; refer to it by name.
(defrules declare-class ()
  ((_ symbol type-expr)
   (identifier? #'symbol)
   (optimizer-declare-class! 'symbol type-expr)))

(defrules declare-type* ()
  ((_ (symbol type) ...)
   (begin (declare-type symbol type) ...)))

;; Record a selector's implementation on its class. The optional flag controls
;; replacement of an existing registration.
(defrules declare-method ()
  ((_ type-t method symbol rebind?)
   (and (identifier? #'type-t)
        (identifier? #'method)
        (identifier? #'symbol))
   (optimizer-declare-method! 'type-t 'method 'symbol rebind?))
  ((recur type-t method symbol)
   (recur type-t method symbol rebind?)))

(defrules declare-method* ()
  ((_ (type-t method symbol) ...)
   (begin (declare-method type-t method symbol) ...)))

(defrules declare-methods ()
  ((_ type-t (method symbol) ...)
   (begin (declare-method type-t method symbol) ...)))

;; aliases
(defrules @alias ()
  ((_ alias-id)
   (make-!alias 'alias-id)))

;; MOP
(defrules @class ()
  ((_ type-id super-ids precedence-list slots fields constructor struct? final? system? metaclass methods)
   (make-!class 'type-id 'super-ids 'precedence-list 'slots 'fields 'constructor struct? final? system? 'metaclass 'methods)))

(defrules @predicate ()
  ((_ type-id)
   (make-!predicate 'type-id)))

(defrule (@instance-predicate type-id)
  (make-!instance-predicate 'type-id))

(defrule (@interface-satisfiability-predicate type-id)
  (make-!interface-satisfiability-predicate 'type-id))

(defrules @constructor ()
  ((_ type-id)
   (make-!constructor 'type-id)))

(defrules @accessor ()
  ((_ type-id slot checked?)
   (make-!accessor 'type-id 'slot checked?)))

(defrules @mutator ()
  ((_ type-id slot checked?)
   (make-!mutator 'type-id 'slot checked?)))

(defrules @primitive-predicate ()
  ((_ type-id)
   (make-!primitive-predicate 'type-id)))

;; interfaces
(defrules @interface ()
  ((_ type-id methods)
   (make-!interface 'type-id 'methods)))

;; lambdas
;; Reconstruct a positional procedure's dispatch information and optional
;; contract from the declaration.
(defrules @lambda ()
  ((_ arity dispatch)
   (make-!lambda 'arity 'dispatch))
  ((_ arity dispatch signature: signature)
   (make-!lambda 'arity 'dispatch signature: (apply make-!signature 'signature)))
  ((recur arity)
   (recur arity #f))
  ((recur arity signature: signature)
   (recur arity #f signature: signature)))

(defrules @case-lambda ()
  ((_ (clause ...) ...)
   (make-!case-lambda [(@lambda clause ...) ...])))

(defrules @kw-lambda ()
  ((_ tab dispatch)
   (make-!kw-lambda 'tab 'dispatch)))

(defrules @kw-lambda-dispatch ()
  ((_ keys main)
   (make-!kw-lambda-primary 'keys 'main)))

(defrules declare-inline-rules! ()
  ((_ (proc rule) ...)
   (begin (declare-inline-rule! proc rule) ...)))

(defrules declare-inline-rule! ()
  ((_ proc rules)
   (let (type (optimizer-lookup-type 'proc))
     (if (!lambda? type)
       (compile-inline-rule! type 'rules)
       (displayln "*** WARNING unknown procedure " 'proc "; ignoring inline rule")))))

(defrules declare-primitive-predicates ()
  ((_) (begin))
  ((_ (proc klass) . rest)
   (begin (declare-primitive-predicate proc klass)
          (declare-primitive-predicates . rest))))

(defrules declare-primitive-procedures ()
  ((_) (begin))
  ((_ (id sig ...) . rest)
   (begin (declare-primitive-procedure id sig ...)
          (declare-primitive-procedures . rest))))

;; An explicit list of signatures describes an overloaded primitive. Otherwise
;; the remaining fields describe one arm.
(defrules declare-primitive-procedure (@list)
  ((_ id (@list sig ...))
   (declare-primitive-case-lambda id sig ...))
  ((_ id sig ...)
   (declare-primitive-lambda id sig ...)))

(begin-syntax
  (def (verify-procedure! ctx id)
    (let (proc (with-catch false (cut eval-syntax id)))
      (unless (procedure? proc)
        (raise-syntax-error #f "unknown procedure" ctx id))))

  (def (verify-class! ctx id)
    (let (klass (with-catch false (cut eval-syntax id)))
      (unless (class-type? klass)
        (raise-syntax-error #f "unknown class" ctx id))))

  ;; Primitive signatures can name a prelude type or a raw class descriptor.
  ;; Resolve type constructors here, while their hygienic bindings are available.
  (def (primitive-type-term ctx spec)
    (def (project type)
      (match (call-method type ':type)
        (['application name base . args]
         (cons* 'application name (project base) (map project args)))
        (['class _ descriptor . _]
         (binding-id (resolve-identifier descriptor)))
        ([(and tag (or 'nullable 'union 'values)) . args]
         (cons tag (map project args)))
        (else (raise-syntax-error #f "Unsupported primitive signature type" ctx spec))))
    (syntax-case spec (:^)
      ((:^ type) ['soft (primitive-type-term ctx #'type)])
      (_ (if (or (stx-pair? spec) (type-identifier? spec))
           (project (resolve-type ctx spec))
           (begin
             (verify-class! ctx spec)
             (stx-e spec))))))

  (def (parse-signature ctx proc sig)
    (def (signature-arity args)
      (let loop ((rest args) (count 0))
        (match rest
          ([_ . rest]
           (loop rest (fx1+ count)))
          ([] count)
          (_ [count]))))

    (def (make-signature args return effect unchecked)
      (def (domain formals)
        (cond
         ((stx-pair? formals)
          (cons (primitive-type-term ctx (stx-car formals)) (domain (stx-cdr formals))))
         ((stx-null? formals) [])
         (else (primitive-type-term ctx formals))))
      (when unchecked
        (verify-procedure! ctx unchecked))
      (def soft-rest?
        (syntax-case args (:^) ((:^ _) #t) (_ #f)))
      (let (arity (if soft-rest? [0] (signature-arity (stx-map stx-e args))))
        (when effect
          (let (effect (syntax->datum effect))
            (unless (and (list? effect) (andmap symbol? effect))
              (raise-syntax-error #f "bad effect" ctx proc effect))))
        [arity
         (with-syntax ((args (if soft-rest? (primitive-type-term ctx args) (domain args))) (return (primitive-type-term ctx return))
                       (effect effect) (unchecked unchecked))
           #'(make-!signature arguments: 'args
                              return: 'return
                              effect: 'effect
                              unchecked: 'unchecked
                              origin: 'builtin))]))

    (verify-procedure! ctx proc)
    (syntax-case sig ()
      ((args return)
       (make-signature #'args #'return #f #f))
      ((args return effect: effect)
       (make-signature #'args #'return #'effect #f))
      ((args return effect: effect unchecked:)
       (make-signature #'args #'return #'effect (make-symbol "##" (stx-e proc))))
      ((args return effect: effect unchecked: unchecked-proc)
       (make-signature #'args #'return #'effect (stx-e #'unchecked-proc)))
      ((args return unchecked:)
       (make-signature #'args #'return #f (make-symbol "##" (stx-e proc))))
      ((args return unchecked: unchecked-proc)
       (make-signature #'args #'return #f (stx-e #'unchecked-proc)))))

  (def (signature->unchecked-signature sig)
    (syntax-case sig (quote)
      ((_ arguments: (quote args)
          return: (quote return)
          effect: (quote effect)
          unchecked: (quote unchecked)
          origin: (quote origin))
       (and (stx-e #'unchecked)
            #'(unchecked (make-!signature return: 'return effect: 'effect origin: 'origin)))))))

;; Validate the builtin predicate and the class it establishes before admitting
;; the declaration.
(defsyntax (declare-primitive-predicate stx)
  (syntax-case stx ()
    ((_ proc klass)
     (and (identifier? #'proc) (identifier? #'klass))
     (begin
       (verify-procedure! stx #'proc)
       (verify-class! stx #'klass)
       #'(declare-type proc (make-!primitive-predicate 'klass))))))

;; Fall back to the universal domain when a predicate has no known nominal
;; consequence. The predicate itself still carries the refinement.
(def (builtin-predicate-type pred)
  (cond ((unary-predicate-domain pred) => optimizer-lookup-class-name)
        (else 't::t)))

;; Translate one builtin arm into its callable signature and the additional
;; predicate facts needed at a checked call.
(defsyntax (declare-primitive-lambda stx)
  ;; Named refinements contribute a proof obligation or a postcondition.
  ;; A bare predicate projects its nominal domain when the declarations load.
  (def (predicate spec)
    (syntax-case spec (:~) ((:~ pred . _) #'pred) (_ #f)))
  (def (nominal spec)
    (syntax-case spec (:~ :)
      ((:~ pred) #'t::t)
      ((:~ pred : type) #'type)
      (_ spec)))
  (def (project spec)
    (syntax-case spec (:~)
      ((:~ pred) #'(builtin-predicate-type 'pred))
      (_ ['quote (primitive-type-term stx (nominal spec))])))
  (syntax-case stx ()
    ((_ proc formals result option ...)
     (let* ((fixed? (stx-list? #'formals))
            (args (and fixed? (stx-map identity #'formals)))
            (domains (if fixed? (map nominal args) #'formals))
            (checks (if fixed?
                      (filter-map (lambda (arg pos)
                                    (alet (pred (predicate arg)) [pos pred]))
                        args (iota (length args)))
                      [])))
       (with-syntax* (((arity sig) (parse-signature stx #'proc (cons* domains (nominal #'result) #'(option ...))))
                      ((ctor arguments: a return: r effect: e unchecked: u origin: o) #'sig)
                      (arguments (if (pair? checks) [#'list (map project args) ...] #'a))
                      (return (project #'result))
                      ;; A nominal argument check alone cannot certify a refined argument.
                      (entry (if (pair? checks) #'(quote #f) #'u))
                      ((values raw) (signature->unchecked-signature #'sig))
                      (raw-decl (if raw
                                  (with-syntax ((id (stx-car raw)))
                                    #'(declare-type id
                                        (make-!primitive-lambda 'arity #f signature:
                                          (make-!signature return: return effect: e origin: o))))
                                  #'(begin)))
                      (((pos pred) ...) checks)
                      (post (cond ((predicate #'result)
                                   => (lambda (p)
                                        (with-syntax ((p p))
                                          #'(declare-inference-rules (proc (result-predicate proc arity p))))))
                                  (else #'(begin)))))
         #'(begin
             (declare-type proc
               (make-!primitive-lambda 'arity #f signature:
                 (ctor arguments: arguments return: return effect: e unchecked: entry origin: o)))
             raw-decl
             (declare-inference-rules (proc (argument-predicate proc arity pos pred))) ...
             post))))))

;; Preserve arity order when building a primitive case-lambda. Collect the
;; corresponding unchecked clauses separately for direct calls to that entry.
(defsyntax (declare-primitive-case-lambda stx)
  (syntax-case stx ()
    ((_ proc case-signature ...)
     (identifier? #'proc)
     (let (signatures (map (cut parse-signature stx #'proc <>) #'(case-signature ...)))
       (with-syntax* ((((arity sig) ...) signatures)
                      (decl
                       #'(declare-type proc
                           (make-!primitive-case-lambda
                            [(make-!primitive-lambda 'arity #f signature: sig) ...])))
                      (decl-unchecked
                       (let ((values unchecked-proc unchecked-clauses)
                             (let loop ((rest signatures)
                                        (unchecked-proc #f)
                                        (unchecked-clauses []))
                               (match rest
                                 ([hd . rest]
                                  (syntax-case hd (quote)
                                    ((arity
                                      (_ arguments: (quote args)
                                         return: (quote return)
                                         effect: (quote effect)
                                         unchecked: (quote unchecked)
                                         origin: (quote origin)))
                                     (let ((clause #'(make-!primitive-lambda 'arity #f signature: (make-!signature return: 'return effect: 'effect origin: 'origin)))
                                           (unchecked (stx-e #'unchecked)))
                                       (loop rest
                                             (or unchecked unchecked-proc)
                                             (cons clause unchecked-clauses))))))
                                 (else
                                  (values unchecked-proc (reverse! unchecked-clauses))))))
                         (if unchecked-proc
                           (with-syntax ((proc unchecked-proc)
                                         ((clause ...) unchecked-clauses))
                             #'(declare-type proc
                                 (make-!primitive-case-lambda [clause ...])))
                           '(begin)))))
         #'(begin decl decl-unchecked))))))

(defrules declare-builtin-class ()
  ((_ system: id super)
   (optimizer-declare-builtin-class! 'id (make-!class (class-type-id id) 'super [] #f #f #f #t #f)))
  ((_ class: id super slots)
   (optimizer-declare-builtin-class! 'id (make-!class (class-type-id id) 'super 'slots #f #f #f #f #f)))
  ((_ struct: id super slots)
   (optimizer-declare-builtin-class! 'id (make-!class (class-type-id id) 'super 'slots #f #t #f #f #f))))

(defrules declare-builtin-classes ()
  ((_ decl ...)
   (begin (declare-builtin-class . decl) ...)))
