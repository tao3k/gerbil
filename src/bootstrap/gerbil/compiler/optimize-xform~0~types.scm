(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g295510_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295511_|
    (gx#core-deserialize-mark
     '(0 (self . _%self295307%_) (stx . _%stx295300%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g295512_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g295511_|)
     #f))
  (define |gxc[1]#_g295513_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295514_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295515_|
    (gx#core-deserialize-mark
     '(0 (self . _%self295268%_) (stx . _%stx295263%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g295516_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g295515_|)
     #f))
  (define |gxc[1]#_g295517_|
    (##structure
     gx#syntax-quote::t
     '::inline-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295518_|
    (gx#core-deserialize-mark
     '(0 (self . _%self295233%_) (stx . _%stx295228%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g295519_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g295518_|)
     #f))
  (define |gxc[1]#_g295520_|
    (##structure
     gx#syntax-quote::t
     '::find-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295521_|
    (##structure
     gx#syntax-quote::t
     '::find-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295522_|
    (##structure
     gx#syntax-quote::t
     '::find-var-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295523_|
    (gx#core-deserialize-mark
     '(0 (self . _%self295190%_) (stx . _%stx295185%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g295524_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g295523_|)
     #f))
  (define |gxc[1]#_g295525_|
    (##structure
     gx#syntax-quote::t
     '::collect-runtime-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295526_|
    (gx#core-deserialize-mark
     '(0
       ($%table295136 . _%$%table295136295141%_)
       (table . _%table295040%_)
       ($obj . _%$obj295038%_)
       ($%table295093 . _%$%table295093295098%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g295527_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g295526_|)
     #f))
  (define |gxc[1]#_g295528_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g295529_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g295530_|
    (gx#core-deserialize-mark
     '(0 (self . _%self295019%_) (stx . _%stx294940%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g295531_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g295530_|)
     #f))
  (define |gxc[1]#_g295532_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g295533_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g295530_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295510_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g295512_| 'stx)
                               |gxc[1]#_g295513_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(id required id: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(new-id required new-id: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295514_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295514_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295514_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295514_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295514_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst*
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g295516_| 'stx)
                               |gxc[1]#_g295513_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(subst required subst: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295517_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295517_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295517_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295517_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295517_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-inline-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g295519_| 'stx)
                               |gxc[1]#_g295513_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(subst required subst: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::find-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295520_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-code?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295521_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295522_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295522_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295522_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295522_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295522_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-find-var-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g295524_| 'stx)
                               |gxc[1]#_g295513_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(ids required ids: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295525_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295525_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295525_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295525_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295525_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#make-::collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g295527_| 'table)
                               |gxc[1]#_g295513_|
                               'table:
                               (list |gxc[1]#_g295528_| |gxc[1]#_g295529_|)))
                   |gxc[1]#_g295525_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g295525_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/optimize-xform~0~types#apply-collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g295531_| 'stx)
                               |gxc[1]#_g295513_|
                               '#f
                               '())
                         (list |gxc[1]#_g295532_|
                               |gxc[1]#_g295513_|
                               'table:
                               (list |gxc[1]#_g295533_| |gxc[1]#_g295529_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst*-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst*)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst*-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst*)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#inline-subst-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::inline-subst)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#inline-subst-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::inline-subst)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#collect-runtime-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-runtime-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#collect-runtime-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-runtime-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#find-var-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::find-var-refs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#find-var-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::find-var-refs)) (stx required #f ())) #f))
       '#t
       'lambda))))
