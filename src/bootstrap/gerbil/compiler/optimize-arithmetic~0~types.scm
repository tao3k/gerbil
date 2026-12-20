(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g414879_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414880_|
    (gx#core-deserialize-mark
     '(0
       (minimum . _%minimum413933%_)
       (guarded . _%guarded413695%_)
       ($obj . _%$obj413574%_)
       (domain . _%domain413814%_)
       (direct . _%direct413757%_)
       (operator . _%operator413990%_)
       (obligation . _%obligation413576%_)
       (maximum . _%maximum413871%_)
       (result . _%result413638%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414881_|
    (##structure
     gx#syntax-quote::t
     'operator
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414882_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414883_|
    (##structure
     gx#syntax-quote::t
     'minimum
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414884_|
    (##structure
     gx#syntax-quote::t
     'maximum
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414885_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414886_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414887_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414888_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414889_|
    (##structure
     gx#syntax-quote::t
     'direct
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414890_|
    (##structure
     gx#syntax-quote::t
     'guarded
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414891_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414892_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414893_|
    (##structure
     gx#syntax-quote::t
     'obligation
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414880_|)
     #f))
  (define |gxc[1]#_g414894_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414895_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj413412%_)
       (calls . _%calls413468%_)
       (domains . _%domains413523%_)
       (results . _%results413414%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414896_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414895_|)
     #f))
  (define |gxc[1]#_g414897_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414895_|)
     #f))
  (define |gxc[1]#_g414898_|
    (##structure
     gx#syntax-quote::t
     'domains
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414895_|)
     #f))
  (define |gxc[1]#_g414899_|
    (##structure
     gx#syntax-quote::t
     'arithmetic-loop
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414900_|
    (##structure
     gx#syntax-quote::t
     '::arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414901_|
    (gx#core-deserialize-mark
     '(0
       ($%loops413259 . _%$%loops413259413272%_)
       (table . _%table413199%_)
       (predicates . _%predicates413088%_)
       ($obj . _%$obj413086%_)
       ($%rules413337 . _%$%rules413337413347%_)
       ($%facts413339 . _%$%facts413339413351%_)
       ($%facts413258 . _%$%facts413258413270%_)
       (loops . _%loops413284%_)
       ($%predicates413338 . _%$%predicates413338413349%_)
       ($%table413336 . _%$%table413336413345%_)
       ($%loops413340 . _%$%loops413340413353%_)
       (facts . _%facts413281%_)
       ($%predicates413257 . _%$%predicates413257413268%_)
       (rules . _%rules413145%_)
       ($%table413255 . _%$%table413255413264%_)
       ($%rules413256 . _%$%rules413256413266%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414902_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414901_|)
     #f))
  (define |gxc[1]#_g414903_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414901_|)
     #f))
  (define |gxc[1]#_g414904_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414901_|)
     #f))
  (define |gxc[1]#_g414905_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414901_|)
     #f))
  (define |gxc[1]#_g414906_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414907_|
    (##structure
     gx#syntax-quote::t
     'loops
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414901_|)
     #f))
  (define |gxc[1]#_g414908_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx412926%_) (self . _%self413067%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g414909_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414908_|)
     #f))
  (define |gxc[1]#_g414910_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414911_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414908_|)
     #f))
  (define |gxc[1]#_g414912_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414913_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414914_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-operator
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'operator
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-minimum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'minimum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-maximum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'maximum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-direct
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'direct
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-guarded
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'guarded
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-obligation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'obligation
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'operator
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'minimum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'maximum
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'direct
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'guarded
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-unchecked-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'obligation
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-operator
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'operator
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-minimum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'minimum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-maximum
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'maximum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-direct
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'direct
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-guarded
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'guarded
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-obligation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'obligation
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'operator
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'minimum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'maximum
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'direct
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'guarded
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-entry-unchecked-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'obligation
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-arithmetic-entry
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414881_| 'operator)
                               |gxc[1]#_g414882_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g414883_| 'minimum)
                               |gxc[1]#_g414882_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g414884_| 'maximum)
                               |gxc[1]#_g414882_|
                               '#f
                               (list |gxc[1]#_g414885_|
                                     (list |gxc[1]#_g414886_|
                                           |gxc[1]#_g414887_|)))
                         (list (gx#datum->syntax |gxc[1]#_g414888_| 'domain)
                               |gxc[1]#_g414882_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g414889_| 'direct)
                               |gxc[1]#_g414882_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g414890_| 'guarded)
                               |gxc[1]#_g414882_|
                               '#f
                               (list |gxc[1]#_g414885_|
                                     (list |gxc[1]#_g414886_|
                                           |gxc[1]#_g414891_|)))
                         (list (gx#datum->syntax |gxc[1]#_g414892_| 'result)
                               |gxc[1]#_g414882_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414893_|
                                'obligation)
                               |gxc[1]#_g414882_|
                               '#f
                               (list |gxc[1]#_g414885_|
                                     (list |gxc[1]#_g414886_|
                                           |gxc[1]#_g414891_|))))
                   |gxc[1]#_g414879_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-operator-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'operator
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-minimum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'minimum
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-maximum-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'maximum
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'domain
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-direct-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'direct
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-guarded-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'guarded
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'result
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-entry-obligation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414879_|)
       'obligation
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-domains
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'domains
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-domains-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'domains
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-domains
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'domains
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-table-domains-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'domains
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-arithmetic-table
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414896_| 'calls)
                               |gxc[1]#_g414882_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g414897_| 'results)
                               |gxc[1]#_g414882_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g414898_| 'domains)
                               |gxc[1]#_g414882_|
                               '#f
                               '()))
                   |gxc[1]#_g414894_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-table-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414894_|)
       'results
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-assertions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'assertions
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#arithmetic-loop-assertions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'assertions
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-assertions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'assertions
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&arithmetic-loop-assertions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414899_|)
       'assertions
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#&::arithmetic-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-arithmetic~0~types#make-::arithmetic
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414902_| 'table)
                               |gxc[1]#_g414882_|
                               'table:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: arithmetic-table)))
                         (list (gx#datum->syntax |gxc[1]#_g414903_| 'rules)
                               |gxc[1]#_g414882_|
                               'rules:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414904_|
                                'predicates)
                               |gxc[1]#_g414882_|
                               'predicates:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) (Maybe List)))))
                         (list (gx#datum->syntax |gxc[1]#_g414905_| 'facts)
                               |gxc[1]#_g414906_|
                               'facts:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g414907_| 'loops)
                               |gxc[1]#_g414906_|
                               'loops:
                               '()))
                   |gxc[1]#_g414900_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#::arithmetic-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414900_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-arithmetic~0~types#apply-arithmetic
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414909_| 'stx)
                               |gxc[1]#_g414882_|
                               '#f
                               '())
                         (list |gxc[1]#_g414910_|
                               |gxc[1]#_g414882_|
                               'table:
                               (list |gxc[1]#_g414911_| |gxc[1]#_g414894_|))
                         (list |gxc[1]#_g414912_|
                               |gxc[1]#_g414882_|
                               'rules:
                               (list |gxc[1]#_g414911_| |gxc[1]#_g414913_|))
                         (list |gxc[1]#_g414914_|
                               |gxc[1]#_g414882_|
                               'predicates:
                               (list |gxc[1]#_g414911_|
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
