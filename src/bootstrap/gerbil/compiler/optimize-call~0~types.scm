(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g454198_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454199_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj450259%_)
       (specializers . _%specializers450261%_)
       ($%sources450314 . _%$%sources450314450321%_)
       ($%declarations450315 . _%$%declarations450315450323%_)
       ($%specializers450316 . _%$%specializers450316450325%_)
       ($%sources450371 . _%$%sources450371450378%_)
       ($%declarations450372 . _%$%declarations450372450380%_)
       (declarations . _%declarations450331%_)
       ($%specializers450373 . _%$%specializers450373450382%_)
       (sources . _%sources450328%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454200_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454199_|)
     #f))
  (define |gxc[1]#_g454201_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454202_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454199_|)
     #f))
  (define |gxc[1]#_g454203_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454199_|)
     #f))
  (define |gxc[1]#_g454204_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454205_|
    (gx#core-deserialize-mark
     '(0 (self . _%self450240%_) (stx . _%stx450145%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454206_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454205_|)
     #f))
  (define |gxc[1]#_g454207_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454208_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454205_|)
     #f))
  (define |gxc[1]#_g454209_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454210_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454211_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj449943%_)
       ($%projections450006 . _%$%projections450006450011%_)
       ($%projections450057 . _%$%projections450057450062%_)
       (projections . _%projections449945%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454212_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454211_|)
     #f))
  (define |gxc[1]#_g454213_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454211_|)
     #f))
  (define |gxc[1]#_g454214_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454211_|)
     #f))
  (define |gxc[1]#_g454215_|
    (gx#core-deserialize-mark
     '(0 (self . _%self449924%_) (stx . _%stx449829%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454216_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454215_|)
     #f))
  (define |gxc[1]#_g454217_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454218_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454215_|)
     #f))
  (define |gxc[1]#_g454219_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454220_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj447618%_)
       ($%sources447795 . _%$%sources447795447805%_)
       ($%changed?447727 . _%$%changed?447727447735%_)
       ($%sources447729 . _%$%sources447729447739%_)
       ($%changed?447793 . _%$%changed?447793447801%_)
       ($%guards447730 . _%$%guards447730447741%_)
       (changed? . _%changed?447744%_)
       (widen? . _%widen?447747%_)
       (guards . _%guards447620%_)
       ($%widen?447728 . _%$%widen?447728447737%_)
       ($%widen?447794 . _%$%widen?447794447803%_)
       ($%guards447796 . _%$%guards447796447807%_)
       (sources . _%sources447674%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454221_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454220_|)
     #f))
  (define |gxc[1]#_g454222_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454220_|)
     #f))
  (define |gxc[1]#_g454223_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454220_|)
     #f))
  (define |gxc[1]#_g454224_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454220_|)
     #f))
  (define |gxc[1]#_g454225_|
    (gx#core-deserialize-mark
     '(0 (self . _%self447599%_) (stx . _%stx447491%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454226_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454225_|)
     #f))
  (define |gxc[1]#_g454227_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454228_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454225_|)
     #f))
  (define |gxc[1]#_g454229_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454230_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454231_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj445804%_)
       (arm . _%arm445865%_)
       (bit . _%bit445927%_)
       (raw . _%raw445923%_)
       (stricter . _%stricter445929%_)
       (name . _%name445921%_)
       (domain . _%domain445806%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454232_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454231_|)
     #f))
  (define |gxc[1]#_g454233_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454231_|)
     #f))
  (define |gxc[1]#_g454234_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454231_|)
     #f))
  (define |gxc[1]#_g454235_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454231_|)
     #f))
  (define |gxc[1]#_g454236_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454231_|)
     #f))
  (define |gxc[1]#_g454237_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454231_|)
     #f))
  (define |gxc[1]#_g454238_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454239_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj432464%_)
       ($%expected432527 . _%$%expected432527432533%_)
       (expected . _%expected432538%_)
       ($%expected432585 . _%$%expected432585432591%_)
       ($%projections432528 . _%$%projections432528432535%_)
       (projections . _%projections432466%_)
       ($%projections432586 . _%$%projections432586432593%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454240_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454239_|)
     #f))
  (define |gxc[1]#_g454241_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454239_|)
     #f))
  (define |gxc[1]#_g454242_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454239_|)
     #f))
  (define |gxc[1]#_g454243_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454239_|)
     #f))
  (define |gxc[1]#_g454244_|
    (gx#core-deserialize-mark
     '(0 (self . _%self432445%_) (stx . _%stx432338%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454245_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454244_|)
     #f))
  (define |gxc[1]#_g454246_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454244_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-call~0~types#apply-optimize-call
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (declarations optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::optimize-call
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454200_| 'sources)
                               |gxc[1]#_g454201_|
                               'sources:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g454202_|
                                'declarations)
                               |gxc[1]#_g454201_|
                               'declarations:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g454203_|
                                'specializers)
                               |gxc[1]#_g454204_|
                               'specializers:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g454198_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454198_|)
       'specializers
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-optimize-call/method
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454206_| 'stx)
                               |gxc[1]#_g454204_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(declarations required declarations: ()))
                         (list |gxc[1]#_g454207_|
                               |gxc[1]#_g454204_|
                               'specializers:
                               (list |gxc[1]#_g454208_| |gxc[1]#_g454209_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#apply-check-return-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (projections optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454210_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454210_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454210_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454210_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454210_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::check-return-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g454212_|
                                'projections)
                               |gxc[1]#_g454204_|
                               'projections:
                               (list |gxc[1]#_g454213_|
                                     (list |gxc[1]#_g454214_|
                                           |gxc[1]#_g454209_|))))
                   |gxc[1]#_g454210_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454210_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#verify-return-types
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454216_| 'stx)
                               |gxc[1]#_g454204_|
                               '#f
                               '())
                         (list |gxc[1]#_g454217_|
                               |gxc[1]#_g454204_|
                               'projections:
                               (list |gxc[1]#_g454218_|
                                     (list |gxc[1]#_g454214_|
                                           |gxc[1]#_g454209_|))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#procedure-argument-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#optimize-parallel-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#declared-value-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((expr required #f ())
           (sources required sources: ())
           (seen required seen: ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454221_| 'changed?)
                               |gxc[1]#_g454201_|
                               'changed?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g454222_| 'widen?)
                               |gxc[1]#_g454201_|
                               'widen?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g454223_| 'sources)
                               |gxc[1]#_g454204_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g454224_| 'guards)
                               |gxc[1]#_g454204_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g454219_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454219_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454226_| 'stx)
                               |gxc[1]#_g454204_|
                               '#f
                               '())
                         (list |gxc[1]#_g454227_|
                               |gxc[1]#_g454204_|
                               'sources:
                               (list |gxc[1]#_g454228_| |gxc[1]#_g454209_|))
                         (list |gxc[1]#_g454229_|
                               |gxc[1]#_g454204_|
                               'guards:
                               (list |gxc[1]#_g454228_| |gxc[1]#_g454209_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#collect-component-guard%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-mutations-and-guards))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#call-specializer?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-call-specializer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454232_| 'name)
                               |gxc[1]#_g454204_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g454233_| 'raw)
                               |gxc[1]#_g454204_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g454234_| 'arm)
                               |gxc[1]#_g454204_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: !fn-arm)))
                         (list (gx#datum->syntax |gxc[1]#_g454235_| 'domain)
                               |gxc[1]#_g454204_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g454236_| 'bit)
                               |gxc[1]#_g454204_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g454237_| 'stricter)
                               |gxc[1]#_g454204_|
                               '#f
                               '()))
                   |gxc[1]#_g454230_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454230_|)
       'domain
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#visible-call-specializers
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call))
           (stx required #f ())
           (name required #f ())
           (rules required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#select-procedure-specializer
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::optimize-call))
           (stx required #f ())
           (id required #f ())
           (args required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#primitive-initializer?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f (:- ::optimize-call)) (id required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#lambda-cast-arm
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((proc required #f (:- !lambda))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#cast-source-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (type required #f (:? !type))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#callable-cast-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f (:? !type))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#accepts-positional-arity?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((arm required #f (:- !fn-arm)) (n required #f (:- :fixnum))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#callable-cast-mismatch
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expected-arms required #f (:- List))
           (arms required #f (:- List))
           (require-proof? required #f (:- :boolean)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#quantified-cast-mismatch
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (target required #f (:- !forall))
           (source required #f (:- !forall)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#quantified-call-result
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (arm required #f (:- !fn-arm))
           (args required #f ())
           (tail? required #f ())
           (result required #f ())
           (context required #f ())
           (operand-type required #f ())
           (domain? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#quantified-application-type
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (type required #f (:- !forall))
           (args required #f ())
           (tail? required #f ())
           (expected optional #f ())
           (infer-operand optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#instantiate-method-implementation
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (source required #f (:- !forall))
           (call required #f (:- !fn-arm)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#check-callable-cast!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expr required #f ())
           (expected-arms required #f (:- List))
           (union optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#fn-union?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f (:? !type))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#check-fn-union-call!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (type required #f (:- !type))
           (args required #f (:- List)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#apply-check-return-type-begin-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::check-return-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454240_| 'expected)
                               |gxc[1]#_g454201_|
                               'expected:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g454241_|
                                'projections)
                               |gxc[1]#_g454204_|
                               'projections:
                               (list |gxc[1]#_g454242_|
                                     (list |gxc[1]#_g454243_|
                                           |gxc[1]#_g454209_|))))
                   |gxc[1]#_g454238_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g454238_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g454245_| 'stx)
                               |gxc[1]#_g454204_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(expected required expected: ()))
                         (list |gxc[1]#_g454217_|
                               |gxc[1]#_g454204_|
                               'projections:
                               (list |gxc[1]#_g454246_|
                                     (list |gxc[1]#_g454243_|
                                           |gxc[1]#_g454209_|))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#contextual-result-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::contextual-result)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#contextual-result-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::contextual-result)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#check-return-type!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expr required #f ())
           (type required #f ())
           (projections optional #f ()))
          #f))
       '#t
       'lambda))))
