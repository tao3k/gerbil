;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: contract using bindings and predicate rules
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
        (import: Using ContractRules))

(module Using
  (import TypeCast TypeReference (phi: +1 InterfaceInfo TypeEnv))
  (export #t (phi: +1 #t))

  (defsyntax (using stx)
    (syntax-case stx (:~)
      ((_ (id sigil Type flag) body ...)
       (and (identifier? #'sigil)
            (free-identifier=? #'sigil #':?)
            (eq? (stx-e #'flag) 'unchecked:))
       (if (interface-info? (resolve-type stx #'Type))
         #'(with-interface (id :? Type unchecked:) body ...)
         #'(with-class (id :? Type unchecked:) body ...)))
      ((_ (id expr ~ contract) body ...)
       (and (identifier? #'id)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':~)
                (free-identifier=? #'~ #':?)))
       #'(let (id expr)
           (using (id ~ contract)
             body ...)))
      ((_ (id expr :~ contract ~ Type) body ...)
       (and (identifier? #'id)
            (identifier? #'Type)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':?)))
       #'(let (id expr)
           (using (id :~ contract)
             (using (id ~ Type)
               body ...))))
      ((_ (id ~ Type) body ...)
       (and (identifier? #'id)
            (identifier? #'Type)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':?)))
       (let (meta (resolve-type stx #'Type))
         (cond
          ((interface-info? meta)
           #'(with-interface (id ~ Type) body ...))
          ((class-type-info? meta)
           #'(with-class (id ~ Type) body ...))
          (else
           (raise-syntax-error #f "unexpected type; must be a class type or interface" stx #'Type meta)))))
      ((_ (id :~ pred) body ...)
       (identifier? #'id)
       #'(with-contract (id :~ pred) body ...))
      ((_ (id :~ pred ~ Type) body ...)
       (and (identifier? #'id)
            (identifier? #'Type)
            (identifier? #'~)
            (or (free-identifier=? #'~ #':)
                (free-identifier=? #'~ #':-)
                (free-identifier=? #'~ #'::-)
                (free-identifier=? #'~ #':?)))
       #'(using (id :~ pred)
           (using (id ~ Type)
             body ...)))
      ((_ ((hd . contract) . rest) body ...)
       (identifier? #'hd)
       #'(using (hd . contract) (using rest body ...)))
      ((_ () body ...)
       #'(let () body ...))))

  (defrules with-contract (:~)
    ((_ (id :~ predicate-expr) body ...)
     (identifier? #'id)
     (if (predicate-expr id)
       (let () body ...)
       (contract-violation! id predicate-expr id))))

  (begin-syntax
    (def (!class-slot-type klass slot)
      (cond
       ((!class-type-slot-types klass)
        => (lambda (slot-types)
             (agetq slot slot-types)))
       (else #f)))

    (def (!class-slot-default klass slot)
      (cond
       ((!class-type-slot-defaults klass)
        => (lambda (slot-defaults)
             (cond
              ((assq slot slot-defaults)
               => (lambda (pair) (syntax-local-introduce (cdr pair))))
              (else absent-value))))
       (else absent-value)))

    (def (!class-slot-contract klass slot)
      (cond
       ((!class-type-slot-contracts klass)
        => (lambda (slot-contracts)
             (cond
              ((agetq slot slot-contracts) => syntax-local-introduce)
              (else #f))))
       (else #f)))

    (def (!class-slot-checked-method-contract? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (syntax-case contract (:~ : :- ::- :?)
          ((~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr ~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr)
           #f))))

    (def (!class-slot-nullable? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (stx-ormap (lambda (x)
                    (and (identifier? x) (free-identifier=? x #':?)))
                  contract)))

    (def (!class-slot-checked-mutator-contract? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (syntax-case contract (:~ : :- ::- :?)
          ((~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr ~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           #t)
          ((:~ pred-expr)
           #t))))

    (def (dotted-identifier? id)
      (and (identifier? id)
           (let* ((str (symbol->string (stx-e id)))
                  (len (string-length str)))
             (and (fx> len 2)
                  (let lp ((i 0) (saw-dot? #f))
                    (if (fx< i len)
                      (if (char=? (string-ref str i) #\.)
                        (if (or (fx= i 0)
                                (fx= (fx+ i 1) len)
                                (char=? (string-ref str (fx+ i 1)) #\.))
                          #f
                          (lp (fx+ i 1) #t))
                        (lp (fx+ i 1) saw-dot?))
                      saw-dot?))))))

    (def (split-dotted-identifier stx id)
      (let (parts (string-split (symbol->string (stx-e id)) #\.))
        (if (find string-empty? parts)
          (raise-syntax-error #f "bad dotted identifier" stx id)
          (cons (stx-identifier id (car parts))
                (map string->symbol (cdr parts))))))

    (def (get-slot-accessor stx klass-or-id slot (checked? #f))
      (let* ((klass (if (identifier? klass-or-id)
                      (resolve-type stx klass-or-id)
                      klass-or-id)))
        (cond
         ((agetq slot (if checked?
                       (!class-type-accessors klass)
                       (!class-type-unchecked-accessors klass))))
         ((agetq slot (or (!class-type-slot-offsets klass) []))
          => (lambda (offset)
               (with-syntax ((rtd (!runtime-type-descriptor klass))
                             (slot slot)
                             (offset offset)
                             (predicate (!class-type-predicate klass)))
                 ;; System classes have shadow descriptors, so check with their
                 ;; predicate rather than Gambit's structure type-id check.
                 (with-syntax ((object (if checked? #'(:~ $obj predicate) #'$obj)))
                   (syntax/loc stx
                     (lambda ($obj)
                       (##unchecked-structure-ref object offset rtd 'slot)))))))
         (else
          (raise-syntax-error #f "no accessor for slot" stx klass slot)))))

    (def (get-slot-mutator stx klass-or-id slot checked?)
      (let* ((klass (if (identifier? klass-or-id)
                      (resolve-type stx klass-or-id)
                      klass-or-id))
             (mutators (if checked?
                         (!class-type-mutators klass)
                         (!class-type-unchecked-mutators klass))))
        (cond
         ((agetq slot mutators))
         ((agetq slot (or (!class-type-slot-offsets klass) []))
          => (lambda (offset)
               (with-syntax ((rtd (!runtime-type-descriptor klass))
                             (slot slot)
                             (offset offset)
                             (predicate (!class-type-predicate klass)))
                 (with-syntax ((object (if checked? #'(:~ $obj predicate) #'$obj)))
                   (syntax/loc stx
                     (lambda ($obj $val)
                       (##unchecked-structure-set! object $val offset rtd 'slot)))))))
         (else
          (raise-syntax-error #f "no mutator for slot" stx klass slot))))))

  (defsyntax (with-class stx)
    (def (expand-body klass var Type body checked? maybe?)
      (with-syntax ((@@type (syntax-local-introduce '@@type))
                    (Type::t (if maybe?
                              ['nullable (!class-type-descriptor klass)]
                              (!class-type-descriptor klass)))
                    (var var)
                    (klass klass)
                    (checked? checked?)
                    (nullable? maybe?)
                    (cte (current-type-env))
                    ((body ...) body))
        #'(let (var (begin-annotation (@type Type::t) var))
            (let-syntax ((@@type
                          (make-type-env (quote-syntax var)
                                         'klass
                                         checked?
                                         nullable?
                                         'cte)))
              (let () body ...)))))

    (def (expand var Type body checked? checked-mutators? maybe?)
      (let* ((klass (syntax-local-value Type false))
             (expr-body (expand-body klass var Type body (or checked? checked-mutators?) maybe?)))
        (if checked?
          (with-syntax ((predicate
                         (let (instance? (!class-type-predicate klass))
                           (if maybe?
                             `(? (or not ,instance?))
                             instance?)))
                        (var var)
                        (expr-body expr-body))
            #'(with-contract (var :~ predicate)
                expr-body))
          expr-body)))

    (syntax-case stx (: :? :- ::-)
      ((_ (var :? Type flag) body ...)
       (eq? (stx-e #'flag) 'unchecked:)
       (expand #'var (resolve-type->identifier stx #'Type) #'(body ...) #f #t #t))
      ((_ (var ~ @Type) body ...)
       (type-reference? (syntax-local-value #'@Type false))
       (with-syntax ((Type (resolve-type->identifier stx #'@Type)))
         #'(with-class (var ~ Type) body ...)))
      ((_ (var : Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #t #t #f))
      ((_ (var :? Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #t #t #t))
      ((_ (var :- Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #f #f #f))
      ((_ (var ::- Type) body ...)
       (syntax-local-class-type-info? #'Type)
       (expand #'var #'Type #'(body ...) #f #t #f))))

  (defsyntax (with-interface stx)
    (def (expand-body var Interface body checked? maybe?)
      (let (type (resolve-type stx Interface))
        (with-syntax ((@@type (syntax-local-introduce '@@type))
                      (type type)
                      (Instance::t (if maybe?
                                    ['nullable (!runtime-type-descriptor type)]
                                    (!runtime-type-descriptor type)))
                      (var var)
                      (checked? checked?)
                      (nullable? maybe?)
                      (cte (current-type-env))
                      ((body ...) body))
          #'(let (var (begin-annotation (@type Instance::t) var))
              (let-syntax ((@@type
                            (make-type-env (quote-syntax var)
                                           'type
                                           checked?
                                           nullable?
                                           'cte)))
                (let () body ...))))))

    (def (expand var Interface body checked? checked-methods? maybe?)
      (with-syntax ((expr-body (expand-body var Interface body (or checked? checked-methods?) maybe?)))

        (if checked?
          (if maybe?
            (with-syntax ((var var)
                          (Interface Interface))
              #'(let (var (and var (Interface var)))
                  expr-body))
            (with-syntax ((var var) (Interface Interface))
              #'(let (var (Interface var))
                  expr-body)))
          #'expr-body)))

    (syntax-case stx (: :? :- ::-)
      ((_ (var :? Interface flag) body ...)
       (eq? (stx-e #'flag) 'unchecked:)
       (expand #'var (resolve-type->identifier stx #'Interface) #'(body ...) #f #t #t))
      ((_ (var ~ @Type) body ...)
       (type-reference? (syntax-local-value #'@Type false))
       (with-syntax ((Type (resolve-type->identifier stx #'@Type)))
         #'(with-interface (var ~ Type) body ...)))
      ((_ (var : Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #t #t #f))
      ((_ (var :? Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #t #t #t))
      ((_ (var :- Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #f #f #f))
      ((_ (var ::- Interface) body ...)
       (and (identifier? #'var)
            (syntax-local-interface-info? #'Interface))
       (expand #'var #'Interface #'(body ...) #f #t #f))))

  (defsyntax (%%app-dotted stx)
    (def (expand-dotted-app id-stx rands-stx)
      (if (dotted-identifier? id-stx)
        (with ([var . parts] (split-dotted-identifier stx id-stx))
          (cond
           ((type-env-lookup var)
            => (lambda (te)
                 (with-syntax (((rand ...) rands-stx))
                   (let loop ((parts parts)
                              (type (type-env-type te))
                              (object var)
                              (checked-method? (type-env-checked? te))
                              (checked-receiver? (type-env-nullable? te))
                              (nil-check? #f))
                     (match parts
                       ([part . rest]
                        (cond
                         ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                          (let (str (symbol->string part))
                            (loop (cons (string->symbol
                                         (substring str 1 (string-length str)))
                                        rest)
                                  type object checked-method? checked-receiver? #t)))
                         ((class-type-info? type)
                          (with-syntax ((object
                                         (if nil-check?
                                           ['check-nil! object]
                                           object))
                                        (accessor (get-slot-accessor stx type part checked-receiver?)))
                            (cond
                             ((null? rest)
                              #'(%%app (accessor object) rand ...))
                             ((!class-slot-type type part)
                              => (lambda (slot-type)
                                   (let (slot-type (resolve-type stx slot-type))
                                     (loop rest slot-type
                                           #'(accessor object)
                                           (!class-slot-checked-method-contract? type part)
                                           (!class-slot-nullable? type part)
                                           #f))))
                             (else
                              (raise-syntax-error #f "unresolved dotted reference value; unknown type for slot" stx id-stx part)))))
                         ((interface-info? type)
                          (if (null? rest)
                            (with-syntax ((object
                                           (if nil-check?
                                             ['check-nil! object]
                                             object))
                                          (method
                                           (stx-identifier id-stx
                                             (if checked-method? "" "&")
                                             (interface-info-name type)
                                             "-" part)))
                              #'(method object rand ...))
                            (raise-syntax-error #f "illegal dotted reference; interface has no slots" stx id-stx part)))
                         (else
                          (raise-syntax-error #f "unexpected type" stx type))))
                       (else
                        (with-syntax ((rator object))
                          #'(%%app rator rand ...))))))))
           (else
            ;; no type info for base of dots, dispatch to %%app
            (with-syntax ((id id-stx) ((rand ...) rands-stx))
              #'(%%app id rand ...)))))
        (with-syntax ((id id-stx) ((rand ...) rands-stx))
          #'(%%app id rand ...))))
    ;; Zero-splice fast path for ordinary non-dotted calls `(f arg ...)`:
    ;; avoids `syntax-split-splice`, `with-syntax`, and `foldr` list rebuilds while
    ;; rejecting improper argument lists and preserving dotted / `%%ref-dotted` forms.
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let* ((tail (cdr e))
               (te (syntax-e tail)))
          (if (and (pair? te)
                   (identifier? (car te))
                   (not (dotted-identifier? (car te)))
                   (stx-list? (cdr te)))
            (cons #'%%app tail)
            (syntax-case stx (%%ref-dotted)
              ((_ id rand ...)
               (identifier? #'id)
               (expand-dotted-app #'id #'(rand ...)))
              ((_ (%%ref-dotted id) rand ...)
               (expand-dotted-app #'id #'(rand ...)))
              ((_ arg ...)
               #'(%%app arg ...)))))
        (syntax-case stx (%%ref-dotted)
          ((_ id rand ...)
           (identifier? #'id)
           (expand-dotted-app #'id #'(rand ...)))
          ((_ (%%ref-dotted id) rand ...)
           (expand-dotted-app #'id #'(rand ...)))
          ((_ arg ...)
           #'(%%app arg ...))))))

  (defsyntax (%%ref-dotted stx)
    (syntax-case stx ()
      ((_ id)
       (dotted-identifier? #'id)
       (with ([var . parts] (split-dotted-identifier stx #'id))
         (cond
          ((type-env-lookup var)
           => (lambda (te)
                (let loop ((parts parts) (type (type-env-type te)) (object var)
                           (checked-receiver? (type-env-nullable? te)) (nil-check? #f))
                  (match parts
                    ([part . rest]
                     (cond
                      ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                       (let (str (symbol->string part))
                         (loop (cons (string->symbol
                                      (substring str 1 (string-length str)))
                                     rest)
                               type object checked-receiver? #t)))
                      ((class-type-info? type)
                       (with-syntax ((object
                                      (if nil-check?
                                        `(check-nil! ,object)
                                        object))
                                     (accessor (get-slot-accessor stx type part checked-receiver?)))
                         (cond
                          ((null? rest)
                           (cond
                            ((!class-slot-type type part)
                             => (lambda (slot-type)
                                   (with-syntax ((slot-type
                                                  (let (descriptor (resolve-type->type-descriptor stx slot-type))
                                                    (if (!class-slot-nullable? type part)
                                                      ['nullable descriptor]
                                                      descriptor))))
                                    #'(begin-annotation (@type slot-type)
                                        (accessor object)))))
                            (else
                             #'(accessor object))))
                          ((!class-slot-type type part)
                           => (lambda (next-type)
                                (loop rest (resolve-type stx next-type)
                                      #'(accessor object)
                                      (!class-slot-nullable? type part)
                                      #f)))
                          (else
                           (raise-syntax-error #f "unresolved dotted reference; unknown type for slot" stx #'id part)))))
                      ((interface-info? type)
                       (raise-syntax-error #f "illegal dotted reference; interface has no slots" stx #'id))
                      (else
                       (raise-syntax-error #f "unexpected type" stx type))))
                    (else object)))))
          (else
           ;; no type info for base of dots, dispatch to %%ref
           #'(%%ref id)))))
      ((_ id)
       #'(%%ref id))))

  (defsyntax (%%set-dotted! stx)
    (syntax-case stx ()
      ((_ id value)
       (dotted-identifier? #'id)
       (with ([var . parts] (split-dotted-identifier stx #'id))
         (cond
          ((type-env-lookup var)
           => (lambda (te)
                (let loop ((parts parts)
                           (type (type-env-type te))
                           (object var)
                           (checked-mutator? (type-env-checked? te))
                           (checked-receiver? (type-env-nullable? te))
                           (nil-check? #f))
                  (match parts
                    ([part . rest]
                     (cond
                      ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                       (let (str (symbol->string part))
                         (loop (cons (string->symbol
                                      (substring str 1 (string-length str)))
                                     rest)
                               type object checked-mutator? checked-receiver? #t)))
                      ((class-type-info? type)
                       (cond
                        ((null? rest)
                         (with-syntax ((object object)
                                       (mutator
                                        (get-slot-mutator
                                         stx type part
                                         ;; Check nullable receivers even for slots
                                         ;; without a value contract.
                                         (or checked-receiver?
                                             (and checked-mutator?
                                                  (!class-slot-contract type part))))))
                           (if nil-check?
                             #'(mutator (check-nil! object) value)
                             #'(mutator object value))))
                        ((!class-slot-type type part)
                         => (lambda (next-type)
                              (let (next-type (resolve-type stx next-type))
                                (with-syntax ((object
                                               (if nil-check?
                                                 `(check-nil! ,object)
                                                 object))
                                              (accessor (get-slot-accessor stx type part checked-receiver?)))
                                  (loop rest next-type
                                        #'(accessor object)
                                        (!class-slot-checked-mutator-contract? type part)
                                        (!class-slot-nullable? type part)
                                        #f)))))
                        (else
                         (raise-syntax-error #f "unresolved dotted setter; unknown type for slot" stx #'id part))))
                      ((interface-info? type)
                       (raise-syntax-error #f "illegal dotted setter; interface has no slots" stx #'id))
                      (else
                       (raise-syntax-error #f "unexpected type" stx type))))))))
          (else
           ;; no type info for base of dots, dispatch to set!
           (expand-set! stx)))))
      ((_ target value)
       (expand-set! stx)))))

(module ContractRules
  (export #t)

  (defrule (maybe pred)
    (? (or not pred)))

  (defrule (in-range? start end)
    (lambda (o)
      (and (fixnum? o)
           (fx>= o start)
           (fx< o end))))

  (defrule (in-range-inclusive? start end)
    (lambda (o)
      (and (fixnum? o)
           (fx<= start o end))))

  (defrule (list-of? pred)
    (lambda (o)
      (and (list? o)
           (andmap pred o))))

  (defrule (one-of val ...)
    (lambda (o)
      (or (eq? o `val) ...))))


(import Using ContractRules)
