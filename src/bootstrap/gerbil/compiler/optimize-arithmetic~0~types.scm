(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g415672_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415673_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj414367%_)
       (minimum . _%minimum414726%_)
       (direct . _%direct414550%_)
       (guarded . _%guarded414488%_)
       (obligation . _%obligation414369%_)
       (maximum . _%maximum414664%_)
       (result . _%result414431%_)
       (operator . _%operator414783%_)
       (domain . _%domain414607%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g415674_|
    (##structure
     gx#syntax-quote::t
     'operator
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415675_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415676_|
    (##structure
     gx#syntax-quote::t
     'minimum
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415677_|
    (##structure
     gx#syntax-quote::t
     'maximum
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415678_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415679_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415680_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415681_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415682_|
    (##structure
     gx#syntax-quote::t
     'direct
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415683_|
    (##structure
     gx#syntax-quote::t
     'guarded
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415684_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415685_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415686_|
    (##structure
     gx#syntax-quote::t
     'obligation
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415673_|)
     #f))
  (define |gxc[1]#_g415687_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415688_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj414205%_)
       (domains . _%domains414316%_)
       (results . _%results414207%_)
       (calls . _%calls414261%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g415689_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415688_|)
     #f))
  (define |gxc[1]#_g415690_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415688_|)
     #f))
  (define |gxc[1]#_g415691_|
    (##structure
     gx#syntax-quote::t
     'domains
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415688_|)
     #f))
  (define |gxc[1]#_g415692_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-loop
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415693_|
    (##structure
     gx#syntax-quote::t
     '::arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415694_|
    (gx#core-deserialize-mark
     '(0
       ($%loops414052 . _%$%loops414052414065%_)
       ($obj . _%$obj413879%_)
       ($%facts414051 . _%$%facts414051414063%_)
       (loops . _%loops414077%_)
       (rules . _%rules413938%_)
       ($%rules414130 . _%$%rules414130414140%_)
       (predicates . _%predicates413881%_)
       ($%loops414133 . _%$%loops414133414146%_)
       ($%predicates414050 . _%$%predicates414050414061%_)
       ($%table414129 . _%$%table414129414138%_)
       (table . _%table413992%_)
       ($%rules414049 . _%$%rules414049414059%_)
       ($%predicates414131 . _%$%predicates414131414142%_)
       ($%facts414132 . _%$%facts414132414144%_)
       ($%table414048 . _%$%table414048414057%_)
       (facts . _%facts414074%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g415695_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415694_|)
     #f))
  (define |gxc[1]#_g415696_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415694_|)
     #f))
  (define |gxc[1]#_g415697_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415694_|)
     #f))
  (define |gxc[1]#_g415698_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415694_|)
     #f))
  (define |gxc[1]#_g415699_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415700_|
    (##structure
     gx#syntax-quote::t
     'loops
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415694_|)
     #f))
  (define |gxc[1]#_g415701_|
    (gx#core-deserialize-mark
     '(0 (self . _%self413860%_) (stx . _%stx413719%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g415702_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415701_|)
     #f))
  (define |gxc[1]#_g415703_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415704_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g415701_|)
     #f))
  (define |gxc[1]#_g415705_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415706_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g415707_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-operator
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'operator
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-minimum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'minimum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-maximum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'maximum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-direct
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'direct
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-guarded
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'guarded
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-obligation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'obligation
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'operator
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'minimum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'maximum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'direct
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'guarded
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'obligation
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-operator
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'operator
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-minimum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'minimum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-maximum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'maximum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-direct
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'direct
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-guarded
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'guarded
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-obligation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'obligation
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'operator
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'minimum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'maximum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'direct
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'guarded
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'obligation
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-arithmetic-entry
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g415674_| 'operator)
                               |gxc[1]#_g415675_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g415676_| 'minimum)
                               |gxc[1]#_g415675_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g415677_| 'maximum)
                               |gxc[1]#_g415675_|
                               '#f
                               (list |gxc[1]#_g415678_|
                                     (list |gxc[1]#_g415679_|
                                           |gxc[1]#_g415680_|)))
                         (list (gx#datum->syntax |gxc[1]#_g415681_| 'domain)
                               |gxc[1]#_g415675_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g415682_| 'direct)
                               |gxc[1]#_g415675_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g415683_| 'guarded)
                               |gxc[1]#_g415675_|
                               '#f
                               (list |gxc[1]#_g415678_|
                                     (list |gxc[1]#_g415679_|
                                           |gxc[1]#_g415684_|)))
                         (list (gx#datum->syntax |gxc[1]#_g415685_| 'result)
                               |gxc[1]#_g415675_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g415686_|
                                'obligation)
                               |gxc[1]#_g415675_|
                               '#f
                               (list |gxc[1]#_g415678_|
                                     (list |gxc[1]#_g415679_|
                                           |gxc[1]#_g415684_|))))
                   |gxc[1]#_g415672_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'operator
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'minimum
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'maximum
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'domain
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'direct
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'guarded
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'result
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415672_|)
       'obligation
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-domains
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'domains
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-domains-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'domains
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-domains
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'domains
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-domains-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'domains
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-arithmetic-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g415689_| 'calls)
                               |gxc[1]#_g415675_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g415690_| 'results)
                               |gxc[1]#_g415675_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g415691_| 'domains)
                               |gxc[1]#_g415675_|
                               '#f
                               '()))
                   |gxc[1]#_g415687_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415687_|)
       'results
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-assertions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'assertions
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-assertions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'assertions
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-assertions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'assertions
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-assertions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415692_|)
       'assertions
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-::arithmetic
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g415695_| 'table)
                               |gxc[1]#_g415675_|
                               'table:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: arithmetic-table)))
                         (list (gx#datum->syntax |gxc[1]#_g415696_| 'rules)
                               |gxc[1]#_g415675_|
                               'rules:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g415697_|
                                'predicates)
                               |gxc[1]#_g415675_|
                               'predicates:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) (Maybe List)))))
                         (list (gx#datum->syntax |gxc[1]#_g415698_| 'facts)
                               |gxc[1]#_g415699_|
                               'facts:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g415700_| 'loops)
                               |gxc[1]#_g415699_|
                               'loops:
                               '()))
                   |gxc[1]#_g415693_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g415693_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#apply-arithmetic
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g415702_| 'stx)
                               |gxc[1]#_g415675_|
                               '#f
                               '())
                         (list |gxc[1]#_g415703_|
                               |gxc[1]#_g415675_|
                               'table:
                               (list |gxc[1]#_g415704_| |gxc[1]#_g415687_|))
                         (list |gxc[1]#_g415705_|
                               |gxc[1]#_g415675_|
                               'rules:
                               (list |gxc[1]#_g415704_| |gxc[1]#_g415706_|))
                         (list |gxc[1]#_g415707_|
                               |gxc[1]#_g415675_|
                               'predicates:
                               (list |gxc[1]#_g415704_|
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
