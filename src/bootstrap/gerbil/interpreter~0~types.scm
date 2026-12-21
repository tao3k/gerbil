(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/interpreter[1]#_g478316_|
    (##structure
     gx#syntax-quote::t
     '::interpreter-calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478317_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj477640%_)
       (visit . _%visit477642%_)
       ($%visit477698 . _%$%visit477698477705%_)
       ($%visit477758 . _%$%visit477758477765%_)
       ($%guards477760 . _%$%guards477760477769%_)
       ($%record477759 . _%$%record477759477767%_)
       ($%guards477700 . _%$%guards477700477709%_)
       (guards . _%guards477717%_)
       ($%record477699 . _%$%record477699477707%_)
       (record . _%record477714%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gerbil/interpreter[1]#_g478318_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478317_|)
     #f))
  (define |gerbil/interpreter[1]#_g478319_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478320_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478321_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478322_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478323_|
    (##structure
     gx#syntax-quote::t
     'record
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478317_|)
     #f))
  (define |gerbil/interpreter[1]#_g478324_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478325_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478317_|)
     #f))
  (define |gerbil/interpreter[1]#_g478326_|
    (gx#core-deserialize-mark
     '(0 (self . _%self477621%_) (stx . _%stx477512%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gerbil/interpreter[1]#_g478327_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478326_|)
     #f))
  (define |gerbil/interpreter[1]#_g478328_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478329_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478326_|)
     #f))
  (define |gerbil/interpreter[1]#_g478330_|
    (##structure
     gx#syntax-quote::t
     '::interpreter-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478331_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj477142%_)
       ($%guards477197 . _%$%guards477197477203%_)
       ($%guards477247 . _%$%guards477247477253%_)
       (result . _%result477210%_)
       ($%result477198 . _%$%result477198477205%_)
       (guards . _%guards477144%_)
       ($%result477248 . _%$%result477248477255%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gerbil/interpreter[1]#_g478332_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478331_|)
     #f))
  (define |gerbil/interpreter[1]#_g478333_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/contract)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478334_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/contract)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478335_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478331_|)
     #f))
  (define |gerbil/interpreter[1]#_g478336_|
    (gx#core-deserialize-mark
     '(0 (self . _%self477123%_) (stx . _%stx477032%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gerbil/interpreter[1]#_g478337_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478336_|)
     #f))
  (define |gerbil/interpreter[1]#_g478338_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g478339_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g478336_|)
     #f))
  (begin
    (define gerbil/interpreter~0~types#::interpreter-calls?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       '#f
       '#f
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-record
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'record
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'visit
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-record-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'record
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'visit
       '#t
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-record
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'record
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'visit
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-record-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'record
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'visit
       '#f
       '#f))
    (define gerbil/interpreter~0~types#make-::interpreter-calls
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g478318_|
                                'visit)
                               |gerbil/interpreter[1]#_g478319_|
                               'visit:
                               (list |gerbil/interpreter[1]#_g478320_|
                                     (list |gerbil/interpreter[1]#_g478321_|
                                           (list |gerbil/interpreter[1]#_g478322_|
                                                 |gerbil/interpreter[1]#_g478322_|)
                                           |gerbil/interpreter[1]#_g478322_|)))
                         (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g478323_|
                                'record)
                               |gerbil/interpreter[1]#_g478324_|
                               'record:
                               '())
                         (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g478325_|
                                'guards)
                               |gerbil/interpreter[1]#_g478324_|
                               'guards:
                               '()))
                   |gerbil/interpreter[1]#_g478316_|))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#::interpreter-calls-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478316_|)
       'visit
       '#t
       '#t))
    (define gerbil/interpreter~0~types#collect-interpreter-calls
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g478327_|
                                'stx)
                               |gerbil/interpreter[1]#_g478319_|
                               '#f
                               '())
                         (list |gerbil/interpreter[1]#_g478328_|
                               |gerbil/interpreter[1]#_g478319_|
                               'visit:
                               (list |gerbil/interpreter[1]#_g478329_|
                                     (list |gerbil/interpreter[1]#_g478321_|
                                           (list |gerbil/interpreter[1]#_g478322_|
                                                 |gerbil/interpreter[1]#_g478322_|)
                                           |gerbil/interpreter[1]#_g478322_|)))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(record required record: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(guards required guards: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#record-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::interpreter-calls)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/interpreter~0~types#record-return%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::interpreter-calls)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/interpreter~0~types#::interpreter-guards?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       '#f
       '#f
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'result
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'result
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'result
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'result
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#make-::interpreter-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g478332_|
                                'guards)
                               |gerbil/interpreter[1]#_g478319_|
                               'guards:
                               (list |gerbil/interpreter[1]#_g478333_|
                                     |gerbil/interpreter[1]#_g478334_|))
                         (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g478335_|
                                'result)
                               |gerbil/interpreter[1]#_g478324_|
                               'result:
                               '()))
                   |gerbil/interpreter[1]#_g478330_|))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#::interpreter-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g478330_|)
       'guards
       '#t
       '#t))
    (define gerbil/interpreter~0~types#guard-interpreter-calls
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g478337_|
                                'stx)
                               |gerbil/interpreter[1]#_g478319_|
                               '#f
                               '())
                         (list |gerbil/interpreter[1]#_g478338_|
                               |gerbil/interpreter[1]#_g478319_|
                               'guards:
                               (list |gerbil/interpreter[1]#_g478339_|
                                     |gerbil/interpreter[1]#_g478334_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(result required result: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#guard-return%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::interpreter-guards)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
