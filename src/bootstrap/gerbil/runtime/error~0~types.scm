(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g202666_|
    (##structure
     gx#syntax-quote::t
     'Exception
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202667_|
    (##structure
     gx#syntax-quote::t
     'StackTrace
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202668_|
    (##structure
     gx#syntax-quote::t
     'Error
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202669_|
    (##structure
     gx#syntax-quote::t
     'ContractViolation
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202670_|
    (##structure
     gx#syntax-quote::t
     'RuntimeException
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202671_|
    (##structure
     gx#syntax-quote::t
     'H
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g202672_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202666_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202667_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202667_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202667_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&StackTrace-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202667_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&StackTrace-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202667_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#Error?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#Error-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&Error-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202668_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202669_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-exception
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       'exception
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-exception-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       'exception
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-exception
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       'exception
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-exception-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
       'exception
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g202670_|)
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
       (list |[1]#_g202671_| |[1]#_g202672_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#with-exception-handler
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g202671_| |[1]#_g202672_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#__with-catch
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g202671_| |[1]#_g202672_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#with-catch
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g202671_| |[1]#_g202672_|)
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
