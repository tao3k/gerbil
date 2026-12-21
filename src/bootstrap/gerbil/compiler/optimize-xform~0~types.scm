(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g296297_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296298_|
    (gx#core-deserialize-mark
     '(0 (self . _%self296094%_) (stx . _%stx296087%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g296299_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g296298_|)
     #f))
  (define |gxc[1]#_g296300_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296301_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296302_|
    (gx#core-deserialize-mark
     '(0 (self . _%self296055%_) (stx . _%stx296050%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g296303_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g296302_|)
     #f))
  (define |gxc[1]#_g296304_|
    (##structure
     gx#syntax-quote::t
     '::inline-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296305_|
    (gx#core-deserialize-mark
     '(0 (self . _%self296020%_) (stx . _%stx296015%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g296306_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g296305_|)
     #f))
  (define |gxc[1]#_g296307_|
    (##structure
     gx#syntax-quote::t
     '::find-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296308_|
    (##structure
     gx#syntax-quote::t
     '::find-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296309_|
    (##structure
     gx#syntax-quote::t
     '::find-var-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296310_|
    (gx#core-deserialize-mark
     '(0 (self . _%self295977%_) (stx . _%stx295972%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g296311_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g296310_|)
     #f))
  (define |gxc[1]#_g296312_|
    (##structure
     gx#syntax-quote::t
     '::collect-runtime-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296313_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj295825%_)
       ($%table295880 . _%$%table295880295885%_)
       (table . _%table295827%_)
       ($%table295923 . _%$%table295923295928%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g296314_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g296313_|)
     #f))
  (define |gxc[1]#_g296315_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g296316_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g296317_|
    (gx#core-deserialize-mark
     '(0 (self . _%self295806%_) (stx . _%stx295727%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g296318_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g296317_|)
     #f))
  (define |gxc[1]#_g296319_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g296320_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g296317_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296297_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g296299_| 'stx)
                               |gxc[1]#_g296300_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296301_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296301_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296301_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296301_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296301_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst*
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g296303_| 'stx)
                               |gxc[1]#_g296300_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296304_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296304_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296304_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296304_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296304_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-inline-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g296306_| 'stx)
                               |gxc[1]#_g296300_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296307_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-code?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296308_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296309_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296309_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296309_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296309_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296309_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-find-var-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g296311_| 'stx)
                               |gxc[1]#_g296300_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296312_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296312_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296312_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296312_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296312_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#make-::collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g296314_| 'table)
                               |gxc[1]#_g296300_|
                               'table:
                               (list |gxc[1]#_g296315_| |gxc[1]#_g296316_|)))
                   |gxc[1]#_g296312_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g296312_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/optimize-xform~0~types#apply-collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g296318_| 'stx)
                               |gxc[1]#_g296300_|
                               '#f
                               '())
                         (list |gxc[1]#_g296319_|
                               |gxc[1]#_g296300_|
                               'table:
                               (list |gxc[1]#_g296320_| |gxc[1]#_g296316_|)))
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
