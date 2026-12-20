(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g202415_|
    (##structure
     gx#syntax-quote::t
     'Exception
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202416_|
    (##structure
     gx#syntax-quote::t
     'StackTrace
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202417_|
    (##structure
     gx#syntax-quote::t
     'Error
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202418_|
    (##structure
     gx#syntax-quote::t
     'ContractViolation
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202419_|
    (##structure
     gx#syntax-quote::t
     'RuntimeException
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202420_|
    (##structure
     gx#syntax-quote::t
     'H
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202421_|
    (##structure
     gx#syntax-quote::t
     'R
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/runtime/error~0~types#Exception?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202415_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202416_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202416_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202416_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&StackTrace-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202416_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&StackTrace-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202416_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#Error?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#Error-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&Error-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202417_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202418_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-exception
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'exception
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-exception-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'exception
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-exception
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'exception
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-exception-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'exception
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202419_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ()) (irritants rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/error~0~types#__raise-contract-violation-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ())
           (ctx optional context: ())
           (contract-expr optional contract: ())
           (value optional value: ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/error~0~types#__with-exception-handler
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g202420_| |[1]#_g202421_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#with-exception-handler
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g202420_| |[1]#_g202421_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#__with-catch
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g202420_| |[1]#_g202421_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#with-catch
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g202420_| |[1]#_g202421_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#display-exception
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((e required #f ()) (port optional #f ())) #f))
       '#t
       'lambda))))
