(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g453064_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453065_|
    (gx#core-deserialize-mark
     '(0
       ($%declarations449241 . _%$%declarations449241449249%_)
       ($%specializers449242 . _%$%specializers449242449251%_)
       (sources . _%sources449197%_)
       (specializers . _%specializers449130%_)
       ($%sources449240 . _%$%sources449240449247%_)
       ($%sources449183 . _%$%sources449183449190%_)
       ($%declarations449184 . _%$%declarations449184449192%_)
       ($%specializers449185 . _%$%specializers449185449194%_)
       ($obj . _%$obj449128%_)
       (declarations . _%declarations449200%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453066_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453065_|)
     #f))
  (define |gxc[1]#_g453067_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453068_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453065_|)
     #f))
  (define |gxc[1]#_g453069_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453065_|)
     #f))
  (define |gxc[1]#_g453070_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453071_|
    (gx#core-deserialize-mark
     '(0 (self . _%self449109%_) (stx . _%stx449014%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453072_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453071_|)
     #f))
  (define |gxc[1]#_g453073_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453074_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453071_|)
     #f))
  (define |gxc[1]#_g453075_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453076_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453077_|
    (gx#core-deserialize-mark
     '(0
       (projections . _%projections448814%_)
       ($%projections448875 . _%$%projections448875448880%_)
       ($%projections448926 . _%$%projections448926448931%_)
       ($obj . _%$obj448812%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453078_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453077_|)
     #f))
  (define |gxc[1]#_g453079_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453077_|)
     #f))
  (define |gxc[1]#_g453080_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453077_|)
     #f))
  (define |gxc[1]#_g453081_|
    (gx#core-deserialize-mark
     '(0 (self . _%self448793%_) (stx . _%stx448698%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453082_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453081_|)
     #f))
  (define |gxc[1]#_g453083_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453084_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453081_|)
     #f))
  (define |gxc[1]#_g453085_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453086_|
    (gx#core-deserialize-mark
     '(0
       ($%widen?446597 . _%$%widen?446597446606%_)
       ($%widen?446663 . _%$%widen?446663446672%_)
       ($%changed?446662 . _%$%changed?446662446670%_)
       (widen? . _%widen?446616%_)
       (changed? . _%changed?446613%_)
       ($%guards446599 . _%$%guards446599446610%_)
       ($%sources446598 . _%$%sources446598446608%_)
       (sources . _%sources446543%_)
       ($%sources446664 . _%$%sources446664446674%_)
       ($%changed?446596 . _%$%changed?446596446604%_)
       (guards . _%guards446489%_)
       ($obj . _%$obj446487%_)
       ($%guards446665 . _%$%guards446665446676%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453087_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453086_|)
     #f))
  (define |gxc[1]#_g453088_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453086_|)
     #f))
  (define |gxc[1]#_g453089_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453086_|)
     #f))
  (define |gxc[1]#_g453090_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453086_|)
     #f))
  (define |gxc[1]#_g453091_|
    (gx#core-deserialize-mark
     '(0 (self . _%self446468%_) (stx . _%stx446360%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453092_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453091_|)
     #f))
  (define |gxc[1]#_g453093_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453094_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453091_|)
     #f))
  (define |gxc[1]#_g453095_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453096_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453097_|
    (gx#core-deserialize-mark
     '(0
       (arm . _%arm444734%_)
       (domain . _%domain444675%_)
       (name . _%name444790%_)
       (raw . _%raw444792%_)
       (bit . _%bit444796%_)
       (stricter . _%stricter444798%_)
       ($obj . _%$obj444673%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453098_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453097_|)
     #f))
  (define |gxc[1]#_g453099_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453097_|)
     #f))
  (define |gxc[1]#_g453100_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453097_|)
     #f))
  (define |gxc[1]#_g453101_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453097_|)
     #f))
  (define |gxc[1]#_g453102_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453097_|)
     #f))
  (define |gxc[1]#_g453103_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453097_|)
     #f))
  (define |gxc[1]#_g453104_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453105_|
    (gx#core-deserialize-mark
     '(0
       ($%projections431397 . _%$%projections431397431404%_)
       (projections . _%projections431335%_)
       ($%expected431454 . _%$%expected431454431460%_)
       (expected . _%expected431407%_)
       ($%projections431455 . _%$%projections431455431462%_)
       ($obj . _%$obj431333%_)
       ($%expected431396 . _%$%expected431396431402%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453106_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453105_|)
     #f))
  (define |gxc[1]#_g453107_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453105_|)
     #f))
  (define |gxc[1]#_g453108_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453105_|)
     #f))
  (define |gxc[1]#_g453109_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453105_|)
     #f))
  (define |gxc[1]#_g453110_|
    (gx#core-deserialize-mark
     '(0 (self . _%self431314%_) (stx . _%stx431207%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453111_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453110_|)
     #f))
  (define |gxc[1]#_g453112_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453110_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::optimize-call
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453066_| 'sources)
                               |gxc[1]#_g453067_|
                               'sources:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g453068_|
                                'declarations)
                               |gxc[1]#_g453067_|
                               'declarations:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g453069_|
                                'specializers)
                               |gxc[1]#_g453070_|
                               'specializers:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g453064_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453064_|)
       'specializers
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-optimize-call/method
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453072_| 'stx)
                               |gxc[1]#_g453070_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(declarations required declarations: ()))
                         (list |gxc[1]#_g453073_|
                               |gxc[1]#_g453070_|
                               'specializers:
                               (list |gxc[1]#_g453074_| |gxc[1]#_g453075_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453076_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453076_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453076_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453076_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453076_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::check-return-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g453078_|
                                'projections)
                               |gxc[1]#_g453070_|
                               'projections:
                               (list |gxc[1]#_g453079_|
                                     (list |gxc[1]#_g453080_|
                                           |gxc[1]#_g453075_|))))
                   |gxc[1]#_g453076_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453076_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#verify-return-types
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453082_| 'stx)
                               |gxc[1]#_g453070_|
                               '#f
                               '())
                         (list |gxc[1]#_g453083_|
                               |gxc[1]#_g453070_|
                               'projections:
                               (list |gxc[1]#_g453084_|
                                     (list |gxc[1]#_g453080_|
                                           |gxc[1]#_g453075_|))))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453087_| 'changed?)
                               |gxc[1]#_g453067_|
                               'changed?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453088_| 'widen?)
                               |gxc[1]#_g453067_|
                               'widen?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453089_| 'sources)
                               |gxc[1]#_g453070_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g453090_| 'guards)
                               |gxc[1]#_g453070_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g453085_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453085_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453092_| 'stx)
                               |gxc[1]#_g453070_|
                               '#f
                               '())
                         (list |gxc[1]#_g453093_|
                               |gxc[1]#_g453070_|
                               'sources:
                               (list |gxc[1]#_g453094_| |gxc[1]#_g453075_|))
                         (list |gxc[1]#_g453095_|
                               |gxc[1]#_g453070_|
                               'guards:
                               (list |gxc[1]#_g453094_| |gxc[1]#_g453075_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-call-specializer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453098_| 'name)
                               |gxc[1]#_g453070_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453099_| 'raw)
                               |gxc[1]#_g453070_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453100_| 'arm)
                               |gxc[1]#_g453070_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: !fn-arm)))
                         (list (gx#datum->syntax |gxc[1]#_g453101_| 'domain)
                               |gxc[1]#_g453070_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g453102_| 'bit)
                               |gxc[1]#_g453070_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453103_| 'stricter)
                               |gxc[1]#_g453070_|
                               '#f
                               '()))
                   |gxc[1]#_g453096_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453096_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453106_| 'expected)
                               |gxc[1]#_g453067_|
                               'expected:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g453107_|
                                'projections)
                               |gxc[1]#_g453070_|
                               'projections:
                               (list |gxc[1]#_g453108_|
                                     (list |gxc[1]#_g453109_|
                                           |gxc[1]#_g453075_|))))
                   |gxc[1]#_g453104_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453104_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453111_| 'stx)
                               |gxc[1]#_g453070_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(expected required expected: ()))
                         (list |gxc[1]#_g453083_|
                               |gxc[1]#_g453070_|
                               'projections:
                               (list |gxc[1]#_g453112_|
                                     (list |gxc[1]#_g453109_|
                                           |gxc[1]#_g453075_|))))
                   '#f))
       '#f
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
