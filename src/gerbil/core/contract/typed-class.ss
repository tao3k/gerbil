;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: typed class and struct definitions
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
        "typed-proc"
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
        (import: TypedClass))

(module TypedClass
  (import TypeCast Using ContractRules TypeReference Interface TypedProc
          (phi: +1 InterfaceInfo TypeEnv ClassMeta))
  (export #t (phi: +1 #t))

  (begin-syntax
    ;; Returns [pred-expr nullable? val-contract-datum] iff `contract` is a
    ;; directly resolved class-type-info? (: T) or (:? T) contract. Excludes
    ;; forward type-reference? (avoids eager unbound read), coercing
    ;; interface-info? (preserves inline cast), and arbitrary (:~ pred).
    (def (simple-class-slot-contract contract)
      (syntax-case contract (: :?)
        ((: T)
         (identifier? #'T)
         (let (meta (syntax-local-value #'T false))
           (and (class-type-info? meta)
                (let ((pred (!class-type-predicate meta))
                      (tid (!class-type-id meta)))
                  [(if (eq? tid 't) #'#f pred)
                   #'#f
                   (with-syntax ((pred pred)) #'(quote pred))]))))
        ((:? T)
         (identifier? #'T)
         (let (meta (syntax-local-value #'T false))
           (and (class-type-info? meta)
                (let ((pred (!class-type-predicate meta))
                      (tid (!class-type-id meta)))
                  [(if (eq? tid 't) #'#f pred)
                   #'#t
                   (with-syntax ((pred pred)) #'(quote (? (or not pred))))]))))
        (_ #f))))

  (defsyntax (defchecked-slot-mutator stx)
    (syntax-case stx ()
      ((_ setf type type::t type? slot usetf slot-spec)
       (with-syntax* ((checked-macro (stx-identifier #'setf "@" #'setf))
                      ($obj (if (eq? (stx-e #'slot) '$obj) #'$receiver #'$obj))
                      (sig #'(($obj : type) slot-spec))
                      (src-ctx (expander-context-id (core-context-top)))
                      (def-macro
                        #'(defdispatch-rule (checked-macro $obj slot)
                            lift: setf
                            (using (($obj : type) slot-spec)
                              (usetf $obj slot)))))
         (cond
          ((simple-class-slot-contract (stx-cdr #'slot-spec))
           => (lambda (spec)
                (with-syntax (((pred-expr nullable? val-contract) spec)
                              (lambda-signature
                                (make-procedure-lambda-signature stx #'sig #':void #'usetf)))
                  (syntax/loc stx
                    (begin
                      def-macro
                      (define-values (setf)
                        (begin-annotation (@mop.checked-mutator 2 . lambda-signature)
                          (__make-class-slot-checked-mutator
                           type::t 'slot 'type? usetf pred-expr nullable? val-contract 'src-ctx))
                        macro: checked-macro))))))
          (else
           (syntax/loc stx
             (begin
               def-macro
               (define-values (setf)
                 (lambda ($obj slot)
                   (with-procedure-signature (sig :void usetf)
                     (begin-annotation (@type void::t)
                       (with-procedure-contract sig
                         (usetf $obj slot)))))
                 macro: checked-macro)))))))))

  (defsyntax (defchecked-struct-constructor stx)
    (syntax-case stx ()
      ((_ make-type type type::t (ordered-slot ...) contract)
       (let loop ((rest (syntax->list #'contract)) (rev-items []))
         (cond
          ((null? rest)
           (with-syntax* ((unchecked-make (stx-identifier #'make-type "__" #'make-type))
                          (checked-macro  (stx-identifier #'make-type "@" #'make-type))
                          (arity (length (syntax->list #'(ordered-slot ...))))
                          (src-ctx (expander-context-id (core-context-top)))
                          ((spec-item ...) (reverse rev-items))
                          (lambda-signature
                            (make-procedure-lambda-signature stx #'contract #'type #'unchecked-make))
                          (type::t-q (core-quote-syntax #'type::t))
                          (using-contract (make-procedure-contract stx #'contract #t)))
             (syntax/loc stx
               (begin
                 (defdispatch-rule (checked-macro ordered-slot ...)
                   lift: make-type
                   (using using-contract
                     (unchecked-make ordered-slot ...)))
                 (define-values (unchecked-make)
                   (lambda (ordered-slot ...)
                     (with-procedure-signature (#f type #f)
                       (begin-annotation (@type type::t-q)
                         (begin-annotation (@type.return type::t-q)
                           (with-procedure-unchecked-contract contract
                             (begin-annotation (@type type::t-q)
                               (##structure type::t ordered-slot ...))))))))
                 (define-values (make-type)
                   (begin-annotation (@mop.checked-constructor arity . lambda-signature)
                     (__make-struct-checked-constructor
                      type::t 'src-ctx (##vector spec-item ...)))
                   macro: checked-macro)))))
          ((identifier? (car rest))
           (loop (cdr rest) (cons* #'#f #'#f #'#f rev-items)))
          ((simple-class-slot-contract (stx-cdr (car rest)))
           => (lambda (spec)
                (loop (cdr rest)
                      (cons* (caddr spec) (cadr spec) (car spec) rev-items))))
          (else
           (with-syntax ((type::t-q (core-quote-syntax #'type::t)))
             (syntax/loc stx
               (def/c (make-type . contract) => type
                 (begin-annotation (@type type::t-q)
                   (##structure type::t ordered-slot ...)))))))))))

  (defsyntax (defclass/c stx)
    (def (generate hd slots body)
      (syntax-case hd ()
        ((id super ...)
         (and (identifier? #'id)
              (andmap syntax-local-class-type-info? #'(super ...)))
         (generate-defclass #'id #'(super ...) slots body))
        (id
         (identifier? #'id)
         (generate-defclass #'id [] slots body))
        (_ (raise-syntax-error #f "bad class head" stx hd))))

    (def (check-typedef-body! body)
      (def (body-opt? key)
        (memq (stx-e key)
              '(id: struct: name: constructor: transparent: final: print: equal: metaclass: acyclic:)))
      (unless (stx-plist? body body-opt?)
        (raise-syntax-error #f "invalid defclass body" stx body)))

    (def (slot-name slot-spec)
      (stx-e
       (if (identifier? slot-spec)
         slot-spec
         (stx-car slot-spec))))

    (def (slot-contract slot-spec)
      (syntax-case slot-spec ()
        (id (identifier? #'id) #f)
        ((id defult) #f)
        ((id . contract) #'contract)))

    (def (slot-contract-normalize slot-spec)
      (alet (contract (slot-contract slot-spec))
        (contract-normalize contract)))

    (def (contract-normalize contract)
      (syntax-case contract (:~ :? := :-)
        ((pre ... := _)
         (contract-normalize #'(pre ...)))
        ((:~ pred :? type)
         #'(:~ (? (or not pred)) :? type))
        ((:- type) #f)
        (_ contract)))

    (def (slot-contract-type slot-spec)
      (alet (contract (slot-contract slot-spec))
        (contract-type contract)))

    (def (contract-type contract)
      (syntax-case contract (:~)
        ((~ type . maybe-default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':?)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)))
         #'type)
        ((:~ pred ~ type . maybe-default)
         (and (identifier? #'~)
              (or (free-identifier=? #'~ #':)
                  (free-identifier=? #'~ #':?)
                  (free-identifier=? #'~ #':-)
                  (free-identifier=? #'~ #'::-)))
         #'type)
        (_ #f)))

    (def (slot-contract-predicate slot-spec)
      (alet (contract (slot-contract slot-spec))
        (contract-predicate contract)))

    (def (contract-predicate contract)
      (syntax-case contract (:~)
        ((:~ pred . contract-rest)
         #'pred)
        (_ #f)))

    (def (slot-default slot-spec)
      (syntax-case slot-spec (:=)
        ((id default) #'default)
        ((id ... := default) #'default)
        (_ absent-value)))

    (def (infer-slot-type slot type-a type-b)
      (cond
       ((not type-a) type-b)
       ((not type-b) type-a)
       ((free-identifier=? type-a type-b) type-a)
       (else
        (let again ((type-a type-a)
                    (type-b type-b)
                    (klass-a (syntax-local-value type-a))
                    (klass-b (syntax-local-value type-b))
                    (seen-a [])
                    (seen-b []))
          (cond
           ((eq? klass-a klass-b) type-a)
           ((class-type-info? klass-a)
            (cond
             ((class-type-info? klass-b)
              (cond
               ((eq? (!class-type-id klass-a) (!class-type-id klass-b))
                type-a)
               ((member type-a (!class-precedence-list klass-b) free-identifier=?)
                type-b)
               ((member type-b (!class-precedence-list klass-a) free-identifier=?)
                type-a)
               (else
                (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
             ((type-reference? klass-b)
              (when (memq klass-b seen-b)
                (raise-syntax-error #f "cyclic type reference" stx slot type-b))
              (let ((next-b (type-reference-identifier klass-b)))
                (cond
                 ((syntax-local-value next-b false)
                  => (lambda (kb) (again type-a next-b klass-a kb seen-a (cons klass-b seen-b))))
                 ((free-identifier=? type-a next-b)
                  type-a)
                 (else
                  (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b)))))
             (else
              (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
           ((interface-info? klass-a)
            (cond
             ((interface-info? klass-b)
              (cond
               ((member type-a (interface-info-interface-precedence-list klass-b)
                        free-identifier=?)
                type-b)
               ((member type-b (interface-info-interface-precedence-list klass-a)
                        free-identifier=?)
                type-a)
               (else
                (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
             ((type-reference? klass-b)
              (when (memq klass-b seen-b)
                (raise-syntax-error #f "cyclic type reference" stx slot type-b))
              (let ((next-b (type-reference-identifier klass-b)))
                (cond
                 ((syntax-local-value next-b false)
                  => (lambda (kb) (again type-a next-b klass-a kb seen-a (cons klass-b seen-b))))
                 ((free-identifier=? type-a next-b)
                  type-a)
                 (else
                  (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b)))))
             (else
              (raise-syntax-error #f "incompatible slot types" stx slot type-a type-b))))
           ((type-reference? klass-a)
            (when (memq klass-a seen-a)
              (raise-syntax-error #f "cyclic type reference" stx slot type-a))
            (let ((next-a (type-reference-identifier klass-a)))
              (cond
               ((syntax-local-value next-a false)
                => (lambda (ka) (again next-a type-b ka klass-b (cons klass-a seen-a) seen-b)))
               ((type-reference? klass-b)
                (when (memq klass-b seen-b)
                  (raise-syntax-error #f "cyclic type reference" stx slot type-b))
                (let ((next-b (type-reference-identifier klass-b)))
                  (cond
                   ((syntax-local-value next-b false)
                    => (lambda (kb) (again type-a next-b klass-a kb seen-a (cons klass-b seen-b))))
                   ((free-identifier=? next-a next-b)
                    type-a)
                   (else
                    (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b)))))
               ((free-identifier=? type-b next-a)
                type-b)
               (else
                (raise-syntax-error #f "cannot resolve type reference to determine slot type compatibility" stx slot type-a type-b)))))
           (else
            (raise-syntax-error #f "unexpected slot type" stx slot type-a klass-a)))))))

    ;; super list => (values slots {hash slot -> type})
    (def (get-mixin-slots super)
      (def tab (make-hash-table-eq))
      (def visited (make-hash-table-eq))
      (let loop ((rest super) (result []))
        (match rest
          ([type-id . rest]
           (let ((klass (resolve-type stx type-id)))
             (if (hash-get visited klass)
               (loop rest result)
               (begin
                 (hash-put! visited klass #t)
                 (let loop-inner ((rest-slots (!class-type-slots klass)) (result result))
                   (match rest-slots
                     ([slot . rest-slots]
                      (let (slot-type (hash-ref tab slot absent-value))
                        (cond
                         ((eq? slot-type absent-value)
                          (hash-put! tab slot (!class-slot-type klass slot))
                          (loop-inner rest-slots (cons slot result)))
                         ((not slot-type)
                          ;; it's there, but we don't have a type
                          (hash-put! tab slot (!class-slot-type klass slot))
                          (loop-inner rest-slots result))
                         (else
                          (let (other-slot-type (!class-slot-type klass slot))
                            (let (slot-type (infer-slot-type slot other-slot-type slot-type))
                              (hash-put! tab slot slot-type)
                              (loop-inner rest-slots result)))))))
                     (else
                      (loop (append (!class-type-super klass) rest) result))))))))
          (else (values (reverse! result) tab)))))

    (def (get-slot-table slots mixin-slots super contract-e getf mixf (absent #f))
      (def tab (make-hash-table-eq))
      (for-each
        (lambda (slot)
          (for-each
            (lambda (super-type)
              (let ((klass (syntax-local-value super-type))
                    (cur (hash-ref tab slot absent))
                    (val (getf (syntax-local-value super-type) slot)))
                (unless (eq? val absent)
                  (if (eq? cur absent)
                    (hash-put! tab slot val)
                    (hash-put! tab slot (mixf slot cur val))))))
            super))
        mixin-slots)
      (for-each
        (lambda (slot-spec)
          (let ((slot (slot-name slot-spec))
                (a (contract-e slot-spec)))
            (unless (eq? a absent)
              (let ((b (hash-ref tab slot absent)))
                (if (eq? b absent)
                  (hash-put! tab slot a)
                  (hash-put! tab slot (mixf slot a b)))))))
        slots)
      tab)

    (def (get-slot-contracts slots mixin-slots super slot-type-table)
      (get-slot-table slots mixin-slots super
                      slot-contract-normalize
                      !class-slot-contract
                      (lambda (slot a b)
                        (defrule (incompatible-contracts!)
                          (raise-syntax-error #f "incompatible slot contracts" stx slot a b))
                        (syntax-case a (: :? :- ::- :~)
                          ((: . _)
                           (syntax-case b (:? :~)
                             ((~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-)
                                  (free-identifier=? #'~ #'::-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(: type)))
                             ((:~ pred . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred : type)))))
                          ((::- . _)
                           (syntax-case b (:~)
                             ((~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-)
                                  (free-identifier=? #'~ #'::-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                (if (free-identifier=? #'~ #':)
                                  #'(: type)
                                  #'(::- type))))
                             ((:~ pred . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred ::- type)))))
                          ((:? . _)
                           (syntax-case b (: :~ :?)
                             ((: . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(: type)))
                             ((:? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:? type)))
                             ((:~ pred :? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred :? type)))
                             (_ (incompatible-contracts!))))
                          ((:- . _)
                           (syntax-case b (:~)
                             ((~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-)
                                  (free-identifier=? #'~ #'::-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:- type)))
                             ((:~ pred . rest)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred :- type)))))
                          ((:~ pred-a : . _)
                           (syntax-case b (:~)
                             ((:~ pred-b . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) : type)))
                             (_ (with-syntax ((type (hash-ref slot-type-table slot)))
                                  #'(:~ pred-a : type)))))
                          ((:~ pred-a :? . _)
                           (syntax-case b (:? :~)
                             ((:? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred-a :? type)))
                             ((:~ pred-b :? . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) :? type)))
                             ((:~ pred-b . _)
                              (incompatible-contracts!))
                             (_ (incompatible-contracts!))))
                          ((:~ pred-a :- . _)
                           (syntax-case b (:~)
                             ((~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ pred-a :- type)))
                             ((:~ pred-b . _)
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) :- type)))))
                          ((:~ pred-a . _)
                           (syntax-case b (: :? :- :~)
                             ((:~ pred-b ~ . _)
                              (or (free-identifier=? #'~ #':)
                                  (free-identifier=? #'~ #':?)
                                  (free-identifier=? #'~ #':-))
                              (with-syntax ((type (hash-ref slot-type-table slot)))
                                #'(:~ (? (and pred-a pred-b)) : type)))
                             ((:~ pred-b . _)
                              (cond
                               ((hash-get slot-type-table slot)
                                => (lambda (type)
                                     (with-syntax ((type type))
                                       #'(:~ (? (and pred-a pred-b)) : type))))
                               (else
                                #'(:~ (? (and pred-a pred-b))))))
                             (_
                              (cond
                               ((hash-get slot-type-table slot)
                                => (lambda (type)
                                     (with-syntax ((type type))
                                       #'(:~ pred-a : type))))
                               (else
                                #'(:~ pred-a))))))))))

    (def (get-slot-defaults slots mixin-slots super)
      (get-slot-table slots mixin-slots super
                      slot-default
                      !class-slot-default
                      (lambda (slot a b) a)
                      absent-value))

    (def (update-slot-types! slots slot-type-table)
      (for-each
        (lambda (slot-spec)
          (let (slot (slot-name slot-spec))
            (alet (slot-type (slot-contract-type slot-spec))
              (cond
               ((hash-get slot-type-table slot)
                => (lambda (other-slot-type)
                     (let (slot-type (infer-slot-type slot other-slot-type slot-type))
                       (hash-put! slot-type-table slot slot-type))))
               (else
                (hash-put! slot-type-table slot slot-type))))))
        slots))


    (def (syntax-local-value/context id)
      (syntax-local-value
       id
       (lambda (id) (raise-syntax-error #f "not a class meta type binding" stx id))))

    (def (cached-ordered-slots klass)
      (or (with-lock __class-meta-mutex
            (lambda () (!class-type-ordered-slots klass)))
          (let (ordered
                (order-slots (!class-type-slots klass)
                             (!class-type-super klass)))
            (with-lock __class-meta-mutex
              (lambda ()
                (or (!class-type-ordered-slots klass)
                    (begin
                      (set! (!class-type-ordered-slots klass) ordered)
                      ordered)))))))

    ;; TODO this has to become a base utility in :gerbil/runtime/c4
    (def (order-slots slots super)
      (let* (((values precedence-list base-struct)
              (c4-linearize [] super
                            get-precedence-list:
                            (lambda (klass-id)
                              (cons klass-id
                                    (!class-precedence-list (syntax-local-value/context klass-id))))
                            struct:
                            (lambda (klass-id)
                              (!class-type-struct? (syntax-local-value/context klass-id)))
                            eq: free-identifier=?
                            get-name: stx-e))
             (base-fields
              (if base-struct
                (cached-ordered-slots (syntax-local-value base-struct))
                []))
             (r-fields (reverse base-fields))
             (seen-slots
              (let (tab (make-hash-table-eq))
                (for-each (cut hash-put! tab <> #t) base-fields)
                tab))
             (process-slot
              (lambda (slot)
                (unless (hash-get seen-slots slot)
                  (hash-put! seen-slots slot #t)
                  (set! r-fields (cons slot r-fields))))))
        ;; Match runtime c4-compute-class-slots (runtime/c3.ss): least-specific
        ;; ancestor first over each mixin's direct slots, then direct slots.
        (for-each
          (lambda (mixin)
            (let (klass (syntax-local-value mixin))
              (unless (!class-type-struct? klass)
                (for-each process-slot (!class-type-slots klass)))))
          (reverse precedence-list))
        (for-each process-slot slots)
        (reverse r-fields)))

    (def (wrap e-stx)
      (stx-wrap-source e-stx (stx-source stx)))

    (def (generate-defclass id super-ref slots body)
      (def (make-id . args)
        (apply stx-identifier id args))
      (check-duplicate-identifiers (map slot-name slots) stx)
      (check-signature-spec! stx slots keywords: #f ordered-optionals?: #f)
      (check-typedef-body! body)
      (let* (((values mixin-slots slot-type-table)
              (get-mixin-slots super-ref))
             (_ (update-slot-types! slots slot-type-table))
             (slot-contract-table (get-slot-contracts slots mixin-slots super-ref slot-type-table))
             (slot-default-table  (get-slot-defaults slots mixin-slots super-ref))
             (ordered-slots (order-slots (map slot-name slots) super-ref)))

        (with-syntax* (((values slots)
                        (map slot-name slots))
                       ((values mixin-slots)
                        (filter (lambda (slot) (not (memq slot slots)))
                                mixin-slots))
                       ((values name)
                        (symbol->string (stx-e id)))
                       ((values super)
                        (map syntax-local-value super-ref))
                       ((values struct?)
                        (stx-getq struct: body))
                       (type id)
                       (type::t   (make-id name "::t"))
                       (make-type (make-id "make-" name))
                       (type?     (make-id name "?"))
                       (type-super
                        (map !class-type-descriptor super))
                       ((slot ...)
                        slots)
                       ((ordered-slot ...) ordered-slots)
                       ((getf ...)      ; no contract
                        (stx-map (cut make-id name "-" <>) slots))
                       ((setf ...)      ; with contract, if any
                        (stx-map (cut make-id name "-" <> "-set!") slots))
                       ((rawsetf ...) ; without contract, defclass-type
                        (stx-map (cut make-id name "-unchecked-" <> "-set!") slots))
                       ((mixin-slot ...)
                        mixin-slots)
                       ((mixin-getf ...)
                        (stx-map (cut make-id name "-" <>) mixin-slots))
                       ((mixin-setf ...)
                        (stx-map (cut make-id name "-" <> "-set!") mixin-slots))
                       ((mixin-rawsetf ...)
                        (stx-map (cut make-id name "-unchecked-" <> "-set!") mixin-slots))
                       ((ugetf ...)
                        (stx-map (cut make-id "&" <>) #'(getf ...)))
                       ((usetf ...)
                        (stx-map (cut make-id "&" <>) #'(setf ...)))
                       ((mixin-ugetf ...)
                        (stx-map (cut make-id "&" <>) #'(mixin-getf ...)))
                       ((mixin-usetf ...)
                        (stx-map (cut make-id "&" <>) #'(mixin-setf ...)))
                       ((values type-slots)
                        (cond
                         ((stx-null? slots) [])
                         (else
                          [slots:
                           (map (lambda (slot getf setf rawsetf)
                                  (with-syntax ((slot slot)
                                                (getf getf)
                                                (setf setf)
                                                (rawsetf rawsetf))
                                    (if (hash-get slot-contract-table (stx-e #'slot))
                                      (with-syntax ((usetf (stx-identifier #'rawsetf "&" #'rawsetf)))
                                        #'(slot getf #f usetf))
                                      #'(slot getf setf))))
                                #'(slot ...)
                                #'(getf ...)
                                #'(setf ...)
                                #'(rawsetf ...))])))
                       ((values type-mixin-slots)
                        (cond
                         ((stx-null? mixin-slots) [])
                         (else
                          [mixin:
                           (map
                             (lambda (slot getf setf rawsetf)
                               (with-syntax ((slot slot)
                                             (getf getf)
                                             (setf setf)
                                             (rawsetf rawsetf))
                                 (if (hash-get slot-contract-table (stx-e #'slot))
                                   (with-syntax ((usetf (stx-identifier #'rawsetf "&" #'rawsetf)))
                                     #'(slot getf #f usetf))
                                   #'(slot getf setf))))
                             #'(mixin-slot ...)
                             #'(mixin-getf ...)
                             #'(mixin-setf ...)
                             #'(mixin-rawsetf ...))])))
                       ((values type-name)
                        [name: (or (stx-getq name: body) id)])
                       ((values type-id)
                        [id: (or (stx-getq id: body) (make-class-type-id #'type))])
                       ((values type-constructor)
                        (or (alet (e (or (stx-getq constructor: body)
                                         (ormap !class-type-constructor-method super)))
                              [constructor: e])
                            []))
                       ((values properties)
                        (let* ((properties
                                (cond
                                 ((stx-plist-assq transparent: body)
                                  => (lambda (a) [a]))
                                 (else [])))
                               (properties
                                (cond
                                 ((stx-plist-assq print: body)
                                  => (lambda (a) [a . properties]))
                                 (else properties)))
                               (properties
                                (cond
                                 ((stx-plist-assq equal: body)
                                  => (lambda (a) [a . properties]))
                                 (else properties)))
                               (properties
                                (cond
                                 ((stx-plist-assq acyclic: body)
                                  => (lambda (a) [a . properties]))
                                 (else properties))))
                          properties))
                       ((values type-properties)
                        (if (null? properties)
                          []
                          (with-syntax ((properties properties))
                            [properties: #'(quote properties)])))
                       ((values metaclass)
                        (cond
                         ((stx-getq metaclass: body)
                          => (lambda (metaclass)
                               (and (identifier? metaclass) metaclass)))
                         (else #f)))
                       ((values final?)
                        (stx-e (stx-getq final: body)))
                       ((values type-struct)
                        [struct: struct?])
                       ((values type-final)
                        [final: final?])
                       ((values type-metaclass)
                        (if metaclass
                          ['metaclass: metaclass]
                          []))
                       ((type-body ...)
                        [type-id ...
                                 type-name ...
                                 type-constructor ...
                                 type-struct ...
                                 type-final ...
                                 type-metaclass ...
                                 type-properties ...
                                 type-slots ...
                                 type-mixin-slots ...])
                       (raw-make
                        (if (or (not (null? type-constructor))
                                (and (zero? (hash-length slot-contract-table))
                                     (zero? (hash-length slot-default-table)))
                                metaclass)
                          #'make-type
                          #f))
                       (defklass
                         (wrap
                          #'(defclass-type type::t type-super
                              raw-make type?
                              type-body ...)))
                       (meta-type-id
                        (with-syntax (((id: id) type-id))
                          #'(quote id)))
                       (meta-type-name
                        (with-syntax ((type-name (stx-car (stx-cdr type-name))))
                          #'(quote type-name)))
                       (meta-type-super
                        (with-syntax (((super-id ...) super-ref))
                          #'[(quote-syntax super-id) ...]))
                       (meta-type-slots #'(quote (slot ...)))
                       (meta-type-ordered-slots #'(quote (ordered-slot ...)))
                       (meta-type-slot-types
                        (with-syntax ((((slot . type) ...)
                                       (list-sort
                                        (lambda (a b)
                                          (string<? (symbol->string (stx-e (car a)))
                                                    (symbol->string (stx-e (car b)))))
                                        (filter (lambda (st) (cdr st))
                                                (hash->list slot-type-table)))))
                          #'[['slot :: (quote-syntax type)] ...]))
                       (meta-type-slot-contracts
                        (with-syntax ((((slot . contract) ...)
                                       (list-sort
                                        (lambda (a b)
                                          (string<? (symbol->string (stx-e (car a)))
                                                    (symbol->string (stx-e (car b)))))
                                        (hash->list slot-contract-table))))
                          #'[['slot :: 'contract] ...]))
                       (meta-type-slot-defaults
                        (with-syntax ((((slot . default) ...)
                                       (list-sort
                                        (lambda (a b)
                                          (string<? (symbol->string (stx-e (car a)))
                                                    (symbol->string (stx-e (car b)))))
                                        (hash->list slot-default-table))))
                          #'[['slot :: 'default] ...]))
                       (meta-type-struct? struct?)
                       (meta-type-final? final?)
                       (meta-type-metaclass
                        (if metaclass
                          (with-syntax ((metaclass metaclass))
                            #'(quote-syntax metaclass))
                          #f))
                       (meta-type-constructor-method
                        (if (null? type-constructor)
                          #f
                          (with-syntax (((constructor: kons) type-constructor))
                            #'(quote kons))))
                       (meta-type-descriptor #'(quote-syntax type::t))
                       (meta-type-constructor #'(quote-syntax make-type))
                       (meta-type-predicate #'(quote-syntax type?))
                       (meta-type-accessors
                        #'[['slot :: (quote-syntax getf)] ...
                           ['mixin-slot :: (quote-syntax mixin-getf)]...])
                       (meta-type-unchecked-accessors
                        #'[['slot :: (quote-syntax ugetf)] ...
                           ['mixin-slot :: (quote-syntax mixin-ugetf)]...])
                       (meta-type-mutators
                        #'[['slot :: (quote-syntax setf)] ...
                           ['mixin-slot :: (quote-syntax mixin-setf)]...])
                       ((values map-slot-usetf)
                        (lambda (slot setf rawsetf)
                          ['cons `(quote ,slot)
                                 (if (hash-get slot-contract-table (stx-e slot))
                                   `(quote-syntax ,(stx-identifier rawsetf "&" rawsetf))
                                   `(quote-syntax ,setf))]))
                       (meta-type-unchecked-mutators
                        (with-syntax (((slot-usetf ...)
                                       (map map-slot-usetf
                                            #'(slot ...)
                                            #'(usetf ...)
                                            #'(rawsetf ...)))
                                      ((mixin-slot-usetf ...)
                                       (map map-slot-usetf
                                            #'(mixin-slot ...)
                                            #'(mixin-usetf ...)
                                            #'(mixin-rawsetf ...))))
                          #'[slot-usetf ... mixin-slot-usetf ...]))
                       (defmeta
                         (wrap
                          #'(defsyntax type
                              (make-class-type-info
                               id: meta-type-id
                               name: meta-type-name
                               slots: meta-type-slots
                               ordered-slots: meta-type-ordered-slots
                               super: meta-type-super
                               struct?: meta-type-struct?
                               final?: meta-type-final?
                               metaclass: meta-type-metaclass
                               constructor-method: meta-type-constructor-method
                               type-descriptor: meta-type-descriptor
                               constructor: meta-type-constructor
                               predicate: meta-type-predicate
                               accessors: meta-type-accessors
                               mutators: meta-type-mutators
                               unchecked-accessors: meta-type-unchecked-accessors
                               unchecked-mutators: meta-type-unchecked-mutators
                               slot-types: meta-type-slot-types
                               slot-contracts: meta-type-slot-contracts
                               slot-defaults: meta-type-slot-defaults))))
                       (defmake
                         (cond
                          ((or (not (null? type-constructor))
                               (and (zero? (hash-length slot-contract-table))
                                    (zero? (hash-length slot-default-table)))
                               metaclass)
                           ;; use the raw constructor from defclass-type
                           #'(begin))
                          ;; synthesize struct constructor procedure
                          ((and struct? (zero? (hash-length slot-default-table)))
                           ;; no defaults -- define plain struct constructor
                           (with-syntax ((contract
                                          (foldr
                                            (lambda (slot r)
                                              (cond
                                               ((hash-get slot-contract-table (stx-e slot))
                                                => (lambda (contract)
                                                     (with-syntax ((slot slot)
                                                                   ((contract ...) contract))
                                                       (cons #'(slot contract ... )
                                                             r))))
                                               (else
                                                (cons slot r))))
                                            []
                                            #'(ordered-slot ...))))
                             (wrap
                              #'(defchecked-struct-constructor
                                  make-type type type::t (ordered-slot ...) contract))))
                          (else
                           ;; define keyword constructor
                           (with-syntax ((contract
                                          (foldr
                                            (lambda (slot r)
                                              (let (default (hash-ref slot-default-table (stx-e slot) absent-value))
                                                (cond
                                                 ((hash-get slot-contract-table (stx-e slot))
                                                  => (lambda (contract)
                                                       (with-syntax ((slot slot)
                                                                     ((contract ...) contract)
                                                                     ((default ...)
                                                                      (if (eq? default absent-value)
                                                                        []
                                                                        [':= default])))
                                                         (cons* (symbol->keyword (stx-e #'slot))
                                                                #'(slot contract ... default ...)
                                                                r))))
                                                 (else
                                                  (cons* (symbol->keyword (stx-e slot))
                                                         [slot (if (eq? default absent-value) #f default)]
                                                         r)))))
                                            []
                                            #'(ordered-slot ...)))
                                         (type::t (core-quote-syntax #'type::t)))
                             (wrap
                              #'(def/c (make-type . contract) => type
                                  (begin-annotation (@type type::t)
                                    (##structure type::t ordered-slot ...))))))))
                       ((defsetf ...)
                        (filter
                         identity
                         (map
                           (lambda (slot setf rawsetf)
                             (alet (contract (hash-get slot-contract-table (stx-e slot)))
                               (with-syntax ((slot-spec (cons slot contract))
                                             (slot slot)
                                             (setf setf)
                                             (usetf (stx-identifier rawsetf "&" rawsetf)))
                                 (wrap
                                  #'(defchecked-slot-mutator
                                      setf type type::t type? slot usetf slot-spec)))))
                           #'(slot ... mixin-slot ...)
                           #'(setf ... mixin-setf ...)
                           #'(rawsetf ... mixin-rawsetf ...)))))
          #'(begin defklass defmeta defmake defsetf ...))))

    (syntax-case stx ()
      ((_ hd (slot ...) . body)
       (generate #'hd #'(slot ...) #'body))))

  (defrule (defstruct/c hd slots . body)
    (defclass/c hd slots struct: #t . body)))

(import TypedClass)
