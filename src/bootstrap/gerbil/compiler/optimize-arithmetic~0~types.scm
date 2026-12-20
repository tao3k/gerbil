(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g414679_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414680_|
    (gx#core-deserialize-mark
     '(0
       (domain . _%domain413614%_)
       (operator . _%operator413790%_)
       (guarded . _%guarded413495%_)
       (obligation . _%obligation413376%_)
       (direct . _%direct413557%_)
       (minimum . _%minimum413733%_)
       (result . _%result413438%_)
       (maximum . _%maximum413671%_)
       ($obj . _%$obj413374%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414681_|
    (##structure
     gx#syntax-quote::t
     'operator
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414682_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414683_|
    (##structure
     gx#syntax-quote::t
     'minimum
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414684_|
    (##structure
     gx#syntax-quote::t
     'maximum
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414685_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414686_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414687_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414688_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414689_|
    (##structure
     gx#syntax-quote::t
     'direct
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414690_|
    (##structure
     gx#syntax-quote::t
     'guarded
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414691_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414692_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414693_|
    (##structure
     gx#syntax-quote::t
     'obligation
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414680_|)
     #f))
  (define |gxc[1]#_g414694_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414695_|
    (gx#core-deserialize-mark
     '(0
       (domains . _%domains413323%_)
       (results . _%results413214%_)
       (calls . _%calls413268%_)
       ($obj . _%$obj413212%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414696_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414695_|)
     #f))
  (define |gxc[1]#_g414697_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414695_|)
     #f))
  (define |gxc[1]#_g414698_|
    (##structure
     gx#syntax-quote::t
     'domains
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414695_|)
     #f))
  (define |gxc[1]#_g414699_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-loop
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414700_|
    (##structure
     gx#syntax-quote::t
     '::arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414701_|
    (gx#core-deserialize-mark
     '(0
       ($%predicates413138 . _%$%predicates413138413149%_)
       ($obj . _%$obj412886%_)
       ($%rules413056 . _%$%rules413056413066%_)
       (rules . _%rules412945%_)
       ($%facts413139 . _%$%facts413139413151%_)
       (facts . _%facts413081%_)
       ($%table413136 . _%$%table413136413145%_)
       ($%predicates413057 . _%$%predicates413057413068%_)
       (predicates . _%predicates412888%_)
       ($%loops413140 . _%$%loops413140413153%_)
       (loops . _%loops413084%_)
       ($%table413055 . _%$%table413055413064%_)
       ($%loops413059 . _%$%loops413059413072%_)
       (table . _%table412999%_)
       ($%facts413058 . _%$%facts413058413070%_)
       ($%rules413137 . _%$%rules413137413147%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414702_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414701_|)
     #f))
  (define |gxc[1]#_g414703_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414701_|)
     #f))
  (define |gxc[1]#_g414704_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414701_|)
     #f))
  (define |gxc[1]#_g414705_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414701_|)
     #f))
  (define |gxc[1]#_g414706_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414707_|
    (##structure
     gx#syntax-quote::t
     'loops
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414701_|)
     #f))
  (define |gxc[1]#_g414708_|
    (gx#core-deserialize-mark
     '(0 (self . _%self412867%_) (stx . _%stx412726%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g414709_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414708_|)
     #f))
  (define |gxc[1]#_g414710_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414711_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414708_|)
     #f))
  (define |gxc[1]#_g414712_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414713_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414714_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-operator
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'operator
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-minimum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'minimum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-maximum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'maximum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-direct
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'direct
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-guarded
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'guarded
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-obligation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'obligation
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'operator
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'minimum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'maximum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'direct
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'guarded
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'obligation
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-operator
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'operator
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-minimum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'minimum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-maximum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'maximum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-direct
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'direct
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-guarded
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'guarded
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-obligation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'obligation
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'operator
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'minimum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'maximum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'direct
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'guarded
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'obligation
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-arithmetic-entry
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414681_| 'operator)
                               |gxc[1]#_g414682_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g414683_| 'minimum)
                               |gxc[1]#_g414682_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g414684_| 'maximum)
                               |gxc[1]#_g414682_|
                               '#f
                               (list |gxc[1]#_g414685_|
                                     (list |gxc[1]#_g414686_|
                                           |gxc[1]#_g414687_|)))
                         (list (gx#datum->syntax |gxc[1]#_g414688_| 'domain)
                               |gxc[1]#_g414682_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g414689_| 'direct)
                               |gxc[1]#_g414682_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g414690_| 'guarded)
                               |gxc[1]#_g414682_|
                               '#f
                               (list |gxc[1]#_g414685_|
                                     (list |gxc[1]#_g414686_|
                                           |gxc[1]#_g414691_|)))
                         (list (gx#datum->syntax |gxc[1]#_g414692_| 'result)
                               |gxc[1]#_g414682_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414693_|
                                'obligation)
                               |gxc[1]#_g414682_|
                               '#f
                               (list |gxc[1]#_g414685_|
                                     (list |gxc[1]#_g414686_|
                                           |gxc[1]#_g414691_|))))
                   |gxc[1]#_g414679_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'operator
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'minimum
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'maximum
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'domain
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'direct
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'guarded
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'result
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414679_|)
       'obligation
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-domains
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'domains
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-domains-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'domains
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-domains
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'domains
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-domains-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'domains
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-arithmetic-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414696_| 'calls)
                               |gxc[1]#_g414682_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g414697_| 'results)
                               |gxc[1]#_g414682_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g414698_| 'domains)
                               |gxc[1]#_g414682_|
                               '#f
                               '()))
                   |gxc[1]#_g414694_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414694_|)
       'results
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-assertions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'assertions
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-assertions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'assertions
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-assertions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'assertions
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-assertions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414699_|)
       'assertions
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-::arithmetic
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414702_| 'table)
                               |gxc[1]#_g414682_|
                               'table:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: arithmetic-table)))
                         (list (gx#datum->syntax |gxc[1]#_g414703_| 'rules)
                               |gxc[1]#_g414682_|
                               'rules:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414704_|
                                'predicates)
                               |gxc[1]#_g414682_|
                               'predicates:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) (Maybe List)))))
                         (list (gx#datum->syntax |gxc[1]#_g414705_| 'facts)
                               |gxc[1]#_g414706_|
                               'facts:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g414707_| 'loops)
                               |gxc[1]#_g414706_|
                               'loops:
                               '()))
                   |gxc[1]#_g414700_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414700_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#apply-arithmetic
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414709_| 'stx)
                               |gxc[1]#_g414682_|
                               '#f
                               '())
                         (list |gxc[1]#_g414710_|
                               |gxc[1]#_g414682_|
                               'table:
                               (list |gxc[1]#_g414711_| |gxc[1]#_g414694_|))
                         (list |gxc[1]#_g414712_|
                               |gxc[1]#_g414682_|
                               'rules:
                               (list |gxc[1]#_g414711_| |gxc[1]#_g414713_|))
                         (list |gxc[1]#_g414714_|
                               |gxc[1]#_g414682_|
                               'predicates:
                               (list |gxc[1]#_g414711_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (List) (Maybe List))))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-arithmetic-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable)) (predicates required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#optimize-arithmetic
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (rules required #f ())
           (predicates required #f ())
           (pass optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-domain
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#computed-bound-facts
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (test required #f ())
           (edge required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-true-facts
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (test required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-false-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic)) (test required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#proved-binary-result?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (entry required #f ())
           (x required #f ())
           (y required #f ())
           (stx required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-accepts?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((entry required #f (:- arithmetic-entry)) (count required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-fold-steps
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (stx required #f ())
           (entry required #f (:- arithmetic-entry))
           (operands required #f ())
           (asserted required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#emit-arithmetic-fold
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (operands required #f ())
           (steps required #f ())
           (entry required #f (:- arithmetic-entry)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-result-domain
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((entry required #f (:- arithmetic-entry)) (steps required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-source-domain
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (expr required #f ())
           (asserted required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-expression
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (stx required #f ())
           (asserted required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#loop-for
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic)) (id required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#infer-arithmetic-loop-facts
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (stx required #f ())
           (id required #f ())
           (formals required #f ())
           (assertions required #f ())
           (init required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-named-let
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::arithmetic))
           (stx required #f ())
           (operator required #f ())
           (lambda-expr required #f ())
           (id required #f ())
           (formals required #f ())
           (body required #f ())
           (init required #f ()))
          #f))
       '#t
       'lambda))))
