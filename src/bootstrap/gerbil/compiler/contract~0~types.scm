(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g265101_|
    (##structure
     gx#syntax-quote::t
     '::declared-value-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g265102_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj264646%_)
       ($%sources264701 . _%$%sources264701264709%_)
       ($%results264704 . _%$%results264704264715%_)
       ($%seen264702 . _%$%seen264702264711%_)
       ($%lookup264767 . _%$%lookup264767264777%_)
       ($%seen264766 . _%$%seen264766264775%_)
       ($%results264768 . _%$%results264768264779%_)
       (lookup . _%lookup264723%_)
       (results . _%results264726%_)
       (seen . _%seen264720%_)
       ($%sources264765 . _%$%sources264765264773%_)
       (sources . _%sources264648%_)
       ($%lookup264703 . _%$%lookup264703264713%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g265103_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265102_|)
     #f))
  (define |gxc[1]#_g265104_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g265105_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265102_|)
     #f))
  (define |gxc[1]#_g265106_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g265107_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265102_|)
     #f))
  (define |gxc[1]#_g265108_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265102_|)
     #f))
  (define |gxc[1]#_g265109_|
    (gx#core-deserialize-mark
     '(0 (self . _%self264627%_) (stx . _%stx264512%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g265110_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265109_|)
     #f))
  (define |gxc[1]#_g265111_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g265112_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265109_|)
     #f))
  (define |gxc[1]#_g265113_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g265114_|
    (##structure
     gx#syntax-quote::t
     '::component-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g265115_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj263456%_)
       ($%guards263554 . _%$%guards263554263559%_)
       (guards . _%guards263458%_)
       ($%guards263511 . _%$%guards263511263516%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g265116_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265115_|)
     #f))
  (define |gxc[1]#_g265117_|
    (gx#core-deserialize-mark
     '(0 (self . _%self263437%_) (stx . _%stx263358%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g265118_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265117_|)
     #f))
  (define |gxc[1]#_g265119_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g265120_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g265117_|)
     #f))
  (begin
    (define gerbil/compiler/contract~0~types#::declared-value-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::declared-value-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g265103_| 'sources)
                               |gxc[1]#_g265104_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g265105_| 'seen)
                               |gxc[1]#_g265106_|
                               'seen:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g265107_| 'lookup)
                               |gxc[1]#_g265106_|
                               'lookup:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g265108_| 'results)
                               |gxc[1]#_g265106_|
                               'results:
                               '()))
                   |gxc[1]#_g265101_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265101_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#query-declared-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g265110_| 'stx)
                               |gxc[1]#_g265104_|
                               '#f
                               '())
                         (list |gxc[1]#_g265111_|
                               |gxc[1]#_g265104_|
                               'sources:
                               (list |gxc[1]#_g265112_| |gxc[1]#_g265113_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(seen required seen: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(lookup required lookup: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(results required results: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#declared-value-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#declared-value-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#query-declared-call-result
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#::component-guards?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265114_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265114_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265114_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265114_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265114_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g265116_| 'guards)
                               |gxc[1]#_g265104_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g265114_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::component-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g265114_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#apply-component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g265118_| 'stx)
                               |gxc[1]#_g265104_|
                               '#f
                               '())
                         (list |gxc[1]#_g265119_|
                               |gxc[1]#_g265104_|
                               'guards:
                               (list |gxc[1]#_g265120_| |gxc[1]#_g265113_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#guard-component-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::component-guards)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
