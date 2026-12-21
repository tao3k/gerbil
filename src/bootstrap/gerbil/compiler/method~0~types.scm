(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g262789_|
    (##structure
     gx#syntax-quote::t
     '::void-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262790_|
    (##structure
     gx#syntax-quote::t
     '::void-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262791_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262792_|
    (##structure
     gx#syntax-quote::t
     '::walk-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262793_|
    (##structure
     gx#syntax-quote::t
     '::false-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262794_|
    (##structure
     gx#syntax-quote::t
     '::false-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262795_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262796_|
    (##structure
     gx#syntax-quote::t
     '::identity-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262797_|
    (##structure
     gx#syntax-quote::t
     '::identity-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262798_|
    (##structure
     gx#syntax-quote::t
     '::identity
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262799_|
    (##structure
     gx#syntax-quote::t
     '::module-proof-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262800_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj262143%_)
       (visit . _%visit262145%_)
       ($%visit262201 . _%$%visit262201262206%_)
       ($%visit262247 . _%$%visit262247262252%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g262801_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262800_|)
     #f))
  (define |gxc[1]#_g262802_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262803_|
    (gx#core-deserialize-mark
     '(0 (self . _%self262124%_) (stx . _%stx262039%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g262804_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262803_|)
     #f))
  (define |gxc[1]#_g262805_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262806_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262803_|)
     #f))
  (define |gxc[1]#_g262807_|
    (##structure
     gx#syntax-quote::t
     '::collect-proof-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262808_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj261658%_)
       ($%visit261762 . _%$%visit261762261767%_)
       (visit . _%visit261660%_)
       ($%visit261716 . _%$%visit261716261721%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g262809_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262808_|)
     #f))
  (define |gxc[1]#_g262810_|
    (gx#core-deserialize-mark
     '(0 (self . _%self261639%_) (stx . _%stx261554%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g262811_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262810_|)
     #f))
  (define |gxc[1]#_g262812_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262810_|)
     #f))
  (define |gxc[1]#_g262813_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262814_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/method~0~types#compile-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) #f)
         (((self required #f ()) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::void-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262789_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262790_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262791_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::walk-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262792_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262793_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262794_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262795_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262796_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262797_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262798_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262799_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262799_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262799_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262799_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262799_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262801_| 'visit)
                               |gxc[1]#_g262802_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g262799_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262799_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262804_| 'stx)
                               |gxc[1]#_g262802_|
                               '#f
                               '())
                         (list |gxc[1]#_g262805_|
                               |gxc[1]#_g262802_|
                               'visit:
                               (list |gxc[1]#_g262806_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:t :t) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#visit-proof-define-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::module-proof-definitions))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#visit-proof-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::module-proof-definitions))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262807_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262807_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262807_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262807_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262807_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262809_| 'visit)
                               |gxc[1]#_g262802_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g262807_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262807_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262811_| 'stx)
                               |gxc[1]#_g262802_|
                               '#f
                               '())
                         (list |gxc[1]#_g262805_|
                               |gxc[1]#_g262802_|
                               'visit:
                               (list |gxc[1]#_g262812_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:t :t) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#collect-proof-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-proof-bindings))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::basic-xform-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262813_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::basic-xform?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262814_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#xform-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ()) (stx required #f ()) (inner optional #f ()))
          #f))
       '#t
       'lambda))))
