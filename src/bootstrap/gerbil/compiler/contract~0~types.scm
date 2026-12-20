(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g264314_|
    (##structure
     gx#syntax-quote::t
     '::declared-value-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g264315_|
    (gx#core-deserialize-mark
     '(0
       ($%sources263914 . _%$%sources263914263922%_)
       ($%lookup263980 . _%$%lookup263980263990%_)
       ($obj . _%$obj263859%_)
       ($%results263981 . _%$%results263981263992%_)
       (seen . _%seen263933%_)
       (lookup . _%lookup263936%_)
       ($%results263917 . _%$%results263917263928%_)
       ($%lookup263916 . _%$%lookup263916263926%_)
       ($%seen263915 . _%$%seen263915263924%_)
       ($%seen263979 . _%$%seen263979263988%_)
       (results . _%results263939%_)
       ($%sources263978 . _%$%sources263978263986%_)
       (sources . _%sources263861%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g264316_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264315_|)
     #f))
  (define |gxc[1]#_g264317_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g264318_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264315_|)
     #f))
  (define |gxc[1]#_g264319_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g264320_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264315_|)
     #f))
  (define |gxc[1]#_g264321_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264315_|)
     #f))
  (define |gxc[1]#_g264322_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx263725%_) (self . _%self263840%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g264323_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264322_|)
     #f))
  (define |gxc[1]#_g264324_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g264325_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264322_|)
     #f))
  (define |gxc[1]#_g264326_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g264327_|
    (##structure
     gx#syntax-quote::t
     '::component-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g264328_|
    (gx#core-deserialize-mark
     '(0
       ($%guards262724 . _%$%guards262724262729%_)
       ($obj . _%$obj262669%_)
       (guards . _%guards262671%_)
       ($%guards262767 . _%$%guards262767262772%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g264329_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264328_|)
     #f))
  (define |gxc[1]#_g264330_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx262571%_) (self . _%self262650%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g264331_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264330_|)
     #f))
  (define |gxc[1]#_g264332_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g264333_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g264330_|)
     #f))
  (begin
    (define gerbil/compiler/contract~0~types#::declared-value-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::declared-value-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g264316_| 'sources)
                               |gxc[1]#_g264317_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g264318_| 'seen)
                               |gxc[1]#_g264319_|
                               'seen:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g264320_| 'lookup)
                               |gxc[1]#_g264319_|
                               'lookup:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g264321_| 'results)
                               |gxc[1]#_g264319_|
                               'results:
                               '()))
                   |gxc[1]#_g264314_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264314_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#query-declared-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g264323_| 'stx)
                               |gxc[1]#_g264317_|
                               '#f
                               '())
                         (list |gxc[1]#_g264324_|
                               |gxc[1]#_g264317_|
                               'sources:
                               (list |gxc[1]#_g264325_| |gxc[1]#_g264326_|))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264327_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264327_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264327_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264327_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264327_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g264329_| 'guards)
                               |gxc[1]#_g264317_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g264327_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::component-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g264327_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#apply-component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g264331_| 'stx)
                               |gxc[1]#_g264317_|
                               '#f
                               '())
                         (list |gxc[1]#_g264332_|
                               |gxc[1]#_g264317_|
                               'guards:
                               (list |gxc[1]#_g264333_| |gxc[1]#_g264326_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#guard-component-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::component-guards)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
