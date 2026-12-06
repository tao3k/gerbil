;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: typed procedure, method, binding, and loop definitions
;;;
prelude: :<root>
package: gerbil/core/contract

(import "../module-sugar" (phi: +1 "../module-sugar"))
(import "../runtime"
        "../sugar"
        (except-in "../mop" @method)
        "../match"
        "../more-sugar"
        "types"
        "using"
        "class-meta"
        "interface"
        (phi: +1
              "../runtime"
              "../sugar"
              (except-in "../mop" @method)
              "../match"
              "../more-sugar"
              "../expander"
              "../macro-object"
              "../more-syntax-sugar")
        (phi: +2
              "../runtime"
              "../expander"))
(export #t
        (import: TypedProc))

(module TypedProc
  (import TypeCast Using ContractRules TypeReference Interface
          (phi: +1 InterfaceInfo TypeEnv ClassMeta)
          (rename-in (only-in "../mop" @method) (@method @method~)))
  (export #t (phi: +1 #t))

  (begin-syntax
    (def (is-signature? formals)
      (let lp ((rest formals))
        (syntax-case rest ()
          ((id . rest)
           (identifier? #'id)
           (lp #'rest))
          (((id _) . rest)
           (lp #'rest))
          (((id default . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          (((id . contract) . rest)
           (and (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          ((kw id . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id))
           (lp #'rest))
          ((kw (id _) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id))
           (lp #'rest))
          ((kw (id default . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          ((kw (id . contract) . rest)
           (and (stx-keyword? #'kw)
                (identifier? #'id)
                (signature-contract? #'contract))
           #t)
          (_ #f))))

    (def (declare-not-interrupts-enabled? stx)
      (syntax-case stx ()
        ((head . clauses)
         (and (identifier? #'head)
              (eq? (stx-e #'head) 'declare)
              (let loop ((rest #'clauses))
                (syntax-case rest ()
                  (((n ie) . more)
                   (if (and (identifier? #'n)
                            (eq? (stx-e #'n) 'not)
                            (identifier? #'ie)
                            (eq? (stx-e #'ie) 'interrupts-enabled))
                     #t
                     (loop #'more)))
                  ((_ . more)
                   (loop #'more))
                  (_ #f)))))
        (_ #f)))

    (def (body-not-interrupts-enabled? body)
      (let loop ((rest body))
        (syntax-case rest ()
          ((form . more)
           (if (and (stx-pair? #'form)
                    (let ((head (stx-car #'form)))
                      (and (identifier? head)
                           (eq? (stx-e head) 'declare))))
             (or (declare-not-interrupts-enabled? #'form)
                 (loop #'more))
             #f))
          (_ #f)))))

  (defsyntax (def/c stx)
    (def (make-definition id args return body)
      (check-signature! stx args return)
      (let ((values macro body)
            (definition-body body))
        (with-identifier (unchecked-proc  id "__" id)
          (with-syntax*
              ((checked-macro
                (if macro
                  macro
                  (stx-identifier id "@" id)))
               (defchecked-macro
                 (if macro
                   '(begin)
                   (make-checked-macro #'checked-macro id #'unchecked-proc
                                       args return)))
               (defunchecked-proc
                 (make-unchecked-proc #'unchecked-proc
                                      args return body))
               (defchecked-proc
                 (make-checked-proc id #'unchecked-proc #'checked-macro
                                    args return body)))
            #'(begin defchecked-macro defunchecked-proc defchecked-proc)))))

    (def (definition-body body)
      (syntax-case body ()
        ((macro: macro body rest ...)
         (values #'macro #'(body rest ...)))
        (_
         (values #f body))))

    (def (make-unchecked-proc unchecked-proc signature return body)
      ;; Propagate (declare (not interrupts-enabled)) to unchecked-proc so entry
      ;; wrappers and opt-lambda/kw-lambda dispatch emit zero ___POLL.
      (let ((no-intr? (body-not-interrupts-enabled? body)))
        (with-syntax ((unchecked-proc  unchecked-proc)
                      (signature       signature)
                      (return          return)
                      (return-type     (resolve-return-type->type-descriptor stx return))
                      (in              (signature-arguments-in signature))
                      ((body ...)       body))
          (if no-intr?
            (syntax/loc stx
              (define-values (unchecked-proc)
                (lambda in
                  (declare (not interrupts-enabled))
                  (with-procedure-signature (#f return #f)
                    (begin-annotation (@type return-type)
                      (begin-annotation (@type.return return-type)
                        (return-contract
                          (with-procedure-unchecked-contract signature body ...)
                          return)))))))
            (syntax/loc stx
              (define-values (unchecked-proc)
                (lambda in
                  (with-procedure-signature (#f return #f)
                    (begin-annotation (@type return-type)
                      (begin-annotation (@type.return return-type)
                        (return-contract
                          (with-procedure-unchecked-contract signature body ...)
                          return)))))))))))

    (def (make-checked-proc checked-proc unchecked-proc checked-macro signature return body)
      (with-syntax ((checked-proc   checked-proc)
                    (unchecked-proc unchecked-proc)
                    (checked-macro  checked-macro)
                    (signature      signature)
                    (return         return)
                    (return-type    (resolve-return-type->type-descriptor stx return))
                    (in             (signature-arguments-in signature))
                    ((out ...)      (signature-arguments-out signature)))
        (with-syntax ((wrapper-body
                       (if (stx-list? #'in)
                         #'(with-procedure-signature (signature return unchecked-proc)
                             (begin-annotation (@type return-type)
                               (with-procedure-contract signature
                                 (unchecked-proc out ...))))
                         #'(with-procedure-signature (signature return unchecked-proc)
                             (begin-annotation (@type return-type)
                               (with-procedure-contract signature
                                 (##apply unchecked-proc out ...)))))))
          (if (body-not-interrupts-enabled? body)
            (syntax/loc stx
              (define-values (checked-proc)
                (lambda in
                  (declare (not interrupts-enabled))
                  wrapper-body)
                macro: checked-macro))
            (syntax/loc stx
              (define-values (checked-proc)
                (lambda in
                  wrapper-body)
                macro: checked-macro))))))

    (def (make-checked-macro checked-macro checked-proc unchecked-proc signature return)
      (with-syntax ((checked-macro  checked-macro)
                    (checked-proc   checked-proc)
                    (unchecked-proc unchecked-proc)
                    (in             (signature-arguments-in signature))
                    ((out ...)      (signature-arguments-out signature))
                    (contract       (make-procedure-contract stx signature #t)))
        (if (stx-list? #'in)
          (syntax/loc stx
            (defdispatch-rule (checked-macro . in)
              lift: checked-proc
              (using contract
                (unchecked-proc out ...))))
          (syntax/loc stx
            (defdispatch-rule (checked-macro . in)
              lift: checked-proc
              (using contract
                (##apply unchecked-proc out ...)))))))

    (syntax-case stx (=> lambda/c)
      ((_ (id . args) => return body ...)
       (identifier? #'id)
       (if (is-signature? #'args)
         (make-definition #'id #'args #'return #'(body ...))
         ;; we only have a return type, so this is a plain def
         #'(def (id . args)
             (with-procedure-signature (#f return #f)
               body ...))))
      ((_ (id . args) body ...)
       (identifier? #'id)
       (if (is-signature? #'args)
         #'(def/c (id . args) => :t body ...)
         #'(def (id . args) body ...)))
      ((_ ((head . rest) . args) body ...)
       #'(def/c (head . rest)
           (lambda/c args body ...)))
      ((_ id (lambda/c hd body ...))
       (identifier? #'id)
       #'(def/c (id . hd) body ...))
      ((_ id expr)
       (identifier? #'id)
       #'(def id expr))))

  (defsyntax-case definline (=>)
    ((_ (proc . signature) => return body rest ...)
     (identifier? #'proc)
     (with-identifier (macro #'proc "@" #'proc)
       (with-syntax ((in        (signature-arguments-in #'signature))
                     ((out ...) (signature-arguments-out #'signature))
                     (contract  (make-procedure-contract stx #'signature #t)))
         #'(begin
             (defdispatch-rule (macro . in)
               lift: proc
               (return-contract (using contract body rest ...) return #t))
             (def/c (proc . signature)
               => return
               macro: macro
               body rest ...)))))
    ((_ (proc . signature) body rest ...)
     (and (identifier? #'proc)
          (is-signature? #'signature))
     #'(definline (proc . signature) => :t body rest ...)))

  (defsyntax-case with-procedure-signature ()
    ((_ (#f return #f) body ...)
     (with-syntax ((return-type (resolve-return-type->type-descriptor stx #'return)))
       #'(begin-annotation (@type.signature return: return-type)
           (return-contract (let () body ...) return))))
    ((_ (signature return unchecked) body ...)
     (with-syntax ((lambda-signature (make-procedure-lambda-signature stx #'signature #'return #'unchecked)))
       #'(begin-annotation (@type.signature . lambda-signature)
           (return-contract (let () body ...) return)))))

  (defsyntax-case with-procedure-contract ()
    ((_ signature body ...)
     (with-syntax ((contract (make-procedure-contract stx #'signature #t)))
       #'(using contract body ...))))

  (defsyntax-case with-procedure-unchecked-contract ()
    ((_ signature body ...)
     (with-syntax ((contract (make-procedure-contract stx #'signature #f)))
       #'(using contract body ...))))

  (defsyntax (lambda/c stx)
    (def (make-lambda signature return body)
      (let ((no-intr? (body-not-interrupts-enabled? body)))
        (with-syntax ((in (signature-arguments-in signature))
                      (signature signature)
                      (return return)
                      ((body ...) body))
          (if no-intr?
            (syntax/loc stx
              (lambda in
                (declare (not interrupts-enabled))
                (with-procedure-signature (signature return #f)
                  (with-procedure-contract signature
                    body ...))))
            (syntax/loc stx
              (lambda in
                (with-procedure-signature (signature return #f)
                  (with-procedure-contract signature
                    body ...))))))))

    (syntax-case stx (=>)
      ((_ args => return body ...)
       (if (is-signature? #'args)
         (make-lambda #'args #'return #'(body ...))
         #'(lambda args
             (with-procedure-signature (#f return #f)
               body ...))))
      ((_ args body ...)
       (if (is-signature? #'args)
         #'(lambda/c args => :t body ...)
         #'(lambda args body ...)))))

  (defrule (def*/c id clause ...)
    (def id (case-lambda/c clause ...)))

  (defsyntax (case-lambda/c stx)
    (def (is-clause-signature? clause)
      (syntax-case clause (=>)
        ((args => return body ...) #t)
        ((args body ...)
         (is-signature? #'args))))

    (def (clause-e clause)
      (syntax-case clause (=>)
        ((args => return body ...)
         (if (is-signature? #'args)
           (begin
             (check-signature! stx #'args #'return keywords: #f optionals: #f)
             (with-syntax ((in (signature-arguments-in #'args)))
               #'(in
                  (with-procedure-signature (args return #f)
                    (with-procedure-contract args
                      body ...)))))
           #'(args
              (with-procedure-signature (#f return #f)
                body ...))))
        ((args body ...)
         (if (is-signature? #'args)
           (clause-e #'(args => :t body ...))
           clause))))

    (syntax-case stx ()
      ((_ clause ...)
       (ormap is-clause-signature? #'(clause ...))
       (with-syntax (((clause ...) (map clause-e #'(clause ...))))
         #'(case-lambda clause ...)))
      ((_ clause ...)
       #'(case-lambda clause ...))))

  (defsyntax (@method stx)
    (syntax-case stx ()
      ((_ id arg ...)
       (dotted-identifier? #'id)
       (let* ((str (symbol->string (stx-e #'id)))
              (ix  (string-rindex str #\.)))
         (with-syntax ((receiver (stx-identifier #'id (substring str 0 ix)))
                       (method   (string->symbol
                                  (substring str (fx1+ ix) (string-length str)))))
           #'(call-method (%%ref-dotted receiver) 'method arg ...))))
      ((_ method receiver arg ...)
       (identifier? #'method)
       #'(call-method receiver 'method arg ...))))

  (defsyntax (defmethod/c stx)
    (def (interface-declaration? body)
      (syntax-case body ()
        ((interface: _ . rest) #t)
        ((key _ . rest)
         (stx-keyword? #'key)
         (interface-declaration? #'rest))
        (() #f)
        (_ (raise-syntax-error #f "illegal method definition attributes" stx body))))

    (def (interface-declaration body)
      (let loop ((rest body) (pre []))
        (syntax-case rest ()
          ((interface: Interface . rest)
           (if (identifier? #'Interface)
             (if (syntax-local-interface-info? #'Interface)
               (if (interface-declaration? #'rest)
                 (raise-syntax-error #f "duplicate interface declaration" stx)
                 [#'Interface (reverse! pre) ... (syntax->list #'rest) ...])
               (raise-syntax-error #f "not defined as an interface" stx #'Interface))
             (raise-syntax-error #f "bad interface specification" stx #'Interface)))
          ((key detail . rest)
           (stx-keyword? #'key)
           (loop #'rest (cons* #'detail #'key pre))))))

    (def (generate-interface-method method-id type-id impl rest)
      (with-syntax (((Interface rest ...) (interface-declaration rest))
                    (Type type-id))
        (let* ((info        (syntax-local-value #'Interface))
               (method-name (stx-e method-id))
               (method-sig  (interface-info-method-signature info method-name)))
          (unless method-sig
            (raise-syntax-error #f "unknown interface method" stx #'Interface method-id))
          (with-syntax ((interface-method-name
                         (generate-interface-method-name info method-id))
                        (method-implementation
                         (generate-interface-method-implementation type-id method-id impl method-sig)))
            #'(defmethod (@method~ interface-method-name Type)
                method-implementation
                rest ...)))))

    (def (generate-interface-method-name info method-id)
      (stx-identifier method-id (interface-info-namespace info) "::" method-id))

    (def (generate-interface-method-implementation type-id method-id impl method-sig)
      (syntax-case impl ()
        ((form (self . args) body ...)
         (and (identifier? #'form)
              (or (free-identifier=? #'form #'lambda/c)
                  (free-identifier=? #'form #'lambda))
              (method-receiver? #'self))
             (with-syntax* (((receiver . head)
                         (generate-interface-lambda-head #'self #'args type-id method-id (car method-sig)))
                        (return-type
                         (syntax-local-introduce (cadr method-sig)))
                        ((body ...)
                         (method-body #'receiver #'(body ...) #t)))
           #' (lambda/c head => return-type body ...)))
        (_ impl)))

    (def (generate-interface-lambda-head self args type-id method-id sig)
      (let* ((receiver (lambda-receiver self))
             ((values positionals keywords tail)
              (lambda-signature-explode sig))
             (head (lambda-head self args positionals keywords tail type-id)))
        [receiver . head]))

    (def (method-receiver? self)
      (syntax-case self ()
        ((id ~ type)
         (and (identifier? #'id)
              (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-))))
        (_ (identifier? self))))

    (def (method-receiver self type-id)
      (if (identifier? self)
        [self '::- type-id]
        (syntax-case self ()
          ((id ~ type)
           (if (eq? (resolve-type stx #'type)
                    (resolve-type stx type-id))
             (if (or (free-identifier=? #'~ #':)
                     (free-identifier=? #'~ #'::-))
               [#'id '::- type-id]
               [#'id ':-  type-id])
             (raise-syntax-error #f "unexpected self type" stx self type-id))))))

    (def (method-body receiver body interface?)
      (with-syntax ((receiver receiver))
        (syntax-case body (=>)
          ((=> return-type body ...)
           (if interface?
             (raise-syntax-error #f "unexpected return type" stx #'return-type)
             [#'=> #'return-type (syntax/loc stx (with-receiver receiver body ...))]))
          ((body ...)
           [(syntax/loc stx (with-receiver receiver body ...))]))))

    (def (lambda-receiver self)
      (if (identifier? self)
        self
        (stx-car self)))

    (def (lambda-signature-explode sig)
      (let loop ((rest sig) (args []) (kws []))
        (match rest
          ([(? keyword? key) hd . rest]
           (loop rest args (cons* (argument-type hd) key kws)))
          ([hd . rest]
           (loop rest (cons (argument-type hd) args) kws))
          (tail
           (values (reverse! args)
                   (reverse! kws)
                   tail)))))

    (def (argument-type arg)
      (match arg
        ((? symbol? id)
         '(:- :t))
        ([id default]
         '(:- :t))
        ([id . contract]
         (extract-type contract))
        (else
         (raise-syntax-error #f "BUG: unexpected argument in signature" stx arg))))

    (def (extract-type contract)
      (match contract
        ([sigil detail . rest]
         (case sigil
           ((: ::-) ['::- (syntax-local-introduce detail)])
           ((:-)    [':-  (syntax-local-introduce detail)])
           ((:?)    [':?  (syntax-local-introduce detail)])
           ((:~ :=) (extract-type rest))
           (else
            (raise-syntax-error #f "BUG: unexpected contract sigil in signature" stx sigil))))
        ([] '(:- :t))))

    (def (lambda-argument? arg)
      (or (identifier? arg)
          (syntax-case arg ()
            ((id contract ...)
             (identifier? #'id))
            (_ #f))))

    (def (lambda-argument-contract arg sig-contract)
      (def (verify-type type sig-type)
        (unless (eq? (resolve-type stx type)
                     (resolve-type stx sig-type))
          (raise-syntax-error #f "invalid interface method implementation; unexpected argument type" stx arg type sig-type)))

      (if (identifier? arg)
        (cons arg sig-contract)
        (syntax-case arg ()
          ((id contract ...)
           (let loop ((rest #'(contract ...)))
             (syntax-case rest (:-)
               ((:- Type . _)
                (begin
                  (verify-type #'Type (cadr sig-contract))
                  #'(id :- Type)))
               ((~ Type . _)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?))
                (begin
                  (verify-type #'Type (cadr sig-contract))
                  (cons #'id sig-contract)))
               ((sigil what . rest)
                (loop #'rest))
               (_ (raise-syntax-error #f "invalid interface method implementation; unexpected argument contract" stx arg))))))))

    (def (lambda-head self args positionals keywords tail type-id)
      (def (syntax-error! what detail)
        (raise-syntax-error #f
          (string-append "invalid interface method implementation; " what)
          stx args detail))

      (def (finish pos kws tail)
        (let loop ((rest keywords))
          (match rest
            ([key _ . rest]
             (if (memq key kws)
               (loop rest)
               (syntax-error! "missing keyword argument" key)))
            (else
             [(method-receiver self type-id)
              (reverse! pos) ...
              (reverse! kws) ...
              . tail]))))

      (let loop ((rest-args args) (rest-pos positionals) (pos []) (kws []))
        (syntax-case rest-args ()
          ((arg . rest-args)
           (lambda-argument? #'arg)
           (match rest-pos
             ([contract . rest-pos]
              (loop #'rest-args rest-pos
                    (cons (lambda-argument-contract #'arg contract) pos)
                    kws))
             (else
              (syntax-error! "unexpected positional argument" #'arg))))
          ((key arg . rest-args)
           (and (stx-keyword? #'key)
                (lambda-argument? #'arg))
           (let (key (stx-e #'key))
             (cond
              ((memq key kws)
               (syntax-error! "duplicate keyword argument" key))
              ((pgetq key keywords)
               => (lambda (contract)
                    (loop #'rest-args rest-pos pos
                          (cons* (lambda-argument-contract #'arg contract) key kws))))
              (else
               (syntax-error! "unexpected keyword argument" key)))))
          (last
           (identifier? #'last)
           (if (symbol? tail)
             (finish pos kws #'last)
             (syntax-error! "unexpected tail argument" #'last)))
          (()
           (if (null? tail)
             (finish pos kws [])
             (syntax-error! "missing tail argument" tail)))
          (_ (syntax-error! "unexpected formal in lambda" rest-args)))))

    (def (generate-class-method method-id type-id impl rest)
      (syntax-case impl ()
        ((form (self . args) body ...)
         (and (identifier? #'form)
              (or (free-identifier=? #'form #'lambda/c)
                  (free-identifier=? #'form #'lambda))
              (method-receiver? #'self))
         (with-syntax* ((receiver (lambda-receiver #'self))
                        (self     (method-receiver #'self type-id))
                        ((body ...)
                         (method-body #'receiver #'(body ...) #f))
                        (procedure
                         (syntax/loc stx
                           (lambda/c (self . args) body ...)))
                        ((rest ...) rest)
                        (method method-id)
                        (Type type-id))
           #'(defmethod (@method~ method Type)
               procedure rest ...)))
        ((form ((self . args) body ...) ...)
         (and (identifier? #'form)
              (or (free-identifier=? #'form #'case-lambda/c)
                  (free-identifier=? #'form #'case-lambda))
              (stx-andmap method-receiver? #'(self ...)))
         (with-syntax* (((receiver ...) (stx-map lambda-receiver #'(self ...)))
                        (((body ...) ...) (stx-map (cut method-body <> <> #f)
                                                   #'(receiver ...)
                                                   #'((body ...) ...)))
                        ((self ...) (stx-map (cut method-receiver <> type-id)
                                             #'(self ...)))
                        (procedure
                         (syntax/loc stx
                           (case-lambda/c ((self . args) body ...) ...)))
                        ((rest ...) rest)
                        (method method-id)
                        (Type type-id))
           #'(defmethod (@method~ method Type)
               procedure rest ...)))
        (_
         (with-syntax ((method method-id)
                       (Type type-id)
                       (procedure impl)
                       ((rest ...) rest))
           #'(defmethod (@method~ method Type)
               procedure rest ...)))))

    (syntax-case stx (@method)
      ((_ {method Type} impl rest ...)
       (and (identifier? #'method)
            (identifier? #'Type))
       (let (klass (syntax-local-value #'Type))
         (if (runtime-type-info? klass)
           (if (interface-declaration? #'(rest ...))
             (generate-interface-method #'method #'Type #'impl #'(rest ...))
             (generate-class-method #'method #'Type #'impl #'(rest ...)))
          (raise-syntax-error #f "not a valid class type" stx #'Type klass))))))

  (defsyntax (with-receiver stx)
    (syntax-case stx ()
      ((_ receiver expr)
       (with-syntax ((receiver (core-quote-syntax #'receiver)))
         #'(begin-annotation (@receiver receiver) expr)))
      ((recur receiver expr rest ...)
       #'(recur receiver (let () expr rest ...)))))

  (defsyntax (let/c stx)
    (syntax-case stx (=>)
      ((_ id ((var init contract ...) ...) => return body ...)
       (identifier? #'id)
       (with-syntax ((proc
                      (let loop ((rest #'((var contract ...) ...)) (formals []))
                        (syntax-case rest ()
                          (((id) . rest)
                           (identifier? #'id)
                           (loop #'rest (cons #'id formals)))
                          (((id contract ...) . rest)
                           (loop #'rest (cons #'(id contract ...) formals)))
                          (tail
                           (with-syntax (((formal ...) (reverse! formals)))
                             (syntax/loc stx
                               (lambda/c (formal ... . tail) => return body ...))))))))
         #'(begin-annotation @loop
             ((letrec ((id proc)) id)
              init ...))))
      ((_ id ((var init contract ...) ...) body ...)
       (and (identifier? #'id)
            (is-signature? #'((var contract ...) ...)))
       #'(let/c id ((var init contract ...) ...) => :t body ...))
      ((_ . body)
       #'(let . body))))


  (defsyntax (do/c stx)
    (syntax-case stx ()
      ((_ ((var/c init step ...) ...)
          (test fini ...)
          body ...)
       (with-syntax (((var ...)
                      (map (lambda (b) (if (identifier? b) b (stx-car b)))
                           #'(var/c ...)))
                     ((bind ...)
                      (map (lambda (b i)
                             (if (identifier? b)
                               [b i]
                               (cons* (stx-car b) i (stx-cdr b))))
                           #'(var/c ...)
                           #'(init ...))))
         #'(let/c $loop (bind ...)
             (if test
               (do-loop-result fini ...)
               (let () body ... ($loop (do-loop-step var step ...) ...))))))))

  (defrules do-loop-result ()
    ((_) #!void)
    ((_ expr) expr)
    ((_ expr rest ...)
     (begin expr rest ...)))

  (defrules do-loop-step ()
    ((_ var) var)
    ((_ var expr) expr)
    ((_ var expr rest ...)
     (begin expr rest ...)))

  (defsyntax (do-while/c stx)
    (syntax-case stx ()
      ((_ ((var/c init step ...) ...)
          (test fini ...)
          body ...)
       (with-syntax (((var ...)
                      (map (lambda (b) (if (identifier? b) b (stx-car b)))
                           #'(var/c ...)))
                     ((bind ...)
                      (map (lambda (b i)
                             (if (identifier? b)
                               [b i]
                               (cons* (stx-car b) i (stx-cdr b))))
                           #'(var/c ...)
                           #'(init ...))))
         #'(let/c $loop (bind ...)
                  body ...
                  (if test
                    ($loop (do-loop-step var step ...) ...)
                    (do-loop-result fini ...)))))))

  (defsyntax (defmutable* stx)
    (syntax-case stx ()
      ((_ var value ~ . contract)
       (and (identifier? #'var)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':?)
                (free-identifier=? #'~ #':~)))
       (with-syntax ((__var (stx-identifier #'var "__" #'var))
                     (var-set! (stx-identifier #'var #'var "-set!")))
         #'(begin
             (def __var value)
             (def (var) __var)
             (def/c (var-set! (new-value ~ . contract))
               (set! __var new-value)))))
      ((_ var value)
       #'(defmutable* var value : :t))))


  (defsyntax (defmutable stx)
    (syntax-case stx ()
      ((_ var value ~ . contract)
       (and (identifier? #'var)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':?)
                (free-identifier=? #'~ #':~)))
       (with-syntax ((__var (stx-identifier #'var "__" #'var))
                     (var-set! (stx-identifier #'var #'var "-set!")))
         #'(begin
             (def __var value)
             (def/c (var-set! (new-value ~ . contract))
               (set! __var new-value))
             (defsyntax var
               (identifier-rules (set! %%set-dotted!)
                 ((set! the-var new-value)
                  (var-set! new-value))
                 ((%%set-dotted! the-var new-value)
                  (var-set! new-value))
                 (the-var
                  (identifier? #'the-var)
                  __var)
                 ((the-var arg (... ...))
                  (__var arg (... ...))))))))
      ((_ var value)
       #'(defmutable var value : :t)))))

(import TypedProc)
