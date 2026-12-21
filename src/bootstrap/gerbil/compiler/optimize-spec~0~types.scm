(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g347317_|
    (##structure
     gx#syntax-quote::t
     '::generate-method-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347318_|
    (##structure
     gx#syntax-quote::t
     '::extract-receiver
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347319_|
    (##structure
     gx#syntax-quote::t
     '::collect-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347320_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj345553%_)
       ($%receiver345721 . _%$%receiver345721345728%_)
       ($%receiver345662 . _%$%receiver345662345669%_)
       ($%methods345663 . _%$%methods345663345671%_)
       (methods . _%methods345609%_)
       ($%slots345723 . _%$%slots345723345732%_)
       ($%methods345722 . _%$%methods345722345730%_)
       (receiver . _%receiver345676%_)
       (slots . _%slots345555%_)
       ($%slots345664 . _%$%slots345664345673%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g347321_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347320_|)
     #f))
  (define |gxc[1]#_g347322_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347323_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347320_|)
     #f))
  (define |gxc[1]#_g347324_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347325_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347320_|)
     #f))
  (define |gxc[1]#_g347326_|
    (gx#core-deserialize-mark
     '(0 (self . _%self345534%_) (stx . _%stx345422%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g347327_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347326_|)
     #f))
  (define |gxc[1]#_g347328_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347329_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347326_|)
     #f))
  (define |gxc[1]#_g347330_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347331_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347332_|
    (##structure
     gx#syntax-quote::t
     '::subst-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g347333_|
    (gx#core-deserialize-mark
     '(0
       ($%methods345266 . _%$%methods345266345277%_)
       ($obj . _%$obj345101%_)
       ($%klass345340 . _%$%klass345340345350%_)
       ($%classes345268 . _%$%classes345268345281%_)
       (methods . _%methods345211%_)
       (klass . _%klass345287%_)
       ($%receiver345339 . _%$%receiver345339345348%_)
       ($%slots345342 . _%$%slots345342345354%_)
       (classes . _%classes345103%_)
       (receiver . _%receiver345284%_)
       ($%methods345341 . _%$%methods345341345352%_)
       ($%slots345267 . _%$%slots345267345279%_)
       ($%classes345343 . _%$%classes345343345356%_)
       ($%receiver345264 . _%$%receiver345264345273%_)
       (slots . _%slots345157%_)
       ($%klass345265 . _%$%klass345265345275%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g347334_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347333_|)
     #f))
  (define |gxc[1]#_g347335_|
    (##structure
     gx#syntax-quote::t
     'klass
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347333_|)
     #f))
  (define |gxc[1]#_g347336_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347333_|)
     #f))
  (define |gxc[1]#_g347337_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347333_|)
     #f))
  (define |gxc[1]#_g347338_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347333_|)
     #f))
  (define |gxc[1]#_g347339_|
    (gx#core-deserialize-mark
     '(0 (self . _%self345082%_) (stx . _%stx344937%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g347340_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347339_|)
     #f))
  (define |gxc[1]#_g347341_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g347339_|)
     #f))
  (define |gxc[1]#_g347342_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-spec~0~types#::generate-method-specializers?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347317_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::extract-receiver?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347318_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g347321_| 'receiver)
                               |gxc[1]#_g347322_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g347323_| 'methods)
                               |gxc[1]#_g347324_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g347325_| 'slots)
                               |gxc[1]#_g347324_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g347319_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347319_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g347327_| 'stx)
                               |gxc[1]#_g347324_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (list |gxc[1]#_g347328_|
                               |gxc[1]#_g347324_|
                               'methods:
                               (list |gxc[1]#_g347329_| |gxc[1]#_g347330_|))
                         (list |gxc[1]#_g347331_|
                               |gxc[1]#_g347324_|
                               'slots:
                               (list |gxc[1]#_g347329_| |gxc[1]#_g347330_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g347334_| 'receiver)
                               |gxc[1]#_g347322_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g347335_| 'klass)
                               |gxc[1]#_g347322_|
                               'klass:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g347336_| 'methods)
                               |gxc[1]#_g347324_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g347337_| 'slots)
                               |gxc[1]#_g347324_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g347338_| 'classes)
                               |gxc[1]#_g347324_|
                               'classes:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g347332_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g347332_|)
       'classes
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g347340_| 'stx)
                               |gxc[1]#_g347324_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(klass required klass: ()))
                         (list |gxc[1]#_g347328_|
                               |gxc[1]#_g347324_|
                               'methods:
                               (list |gxc[1]#_g347341_| |gxc[1]#_g347330_|))
                         (list |gxc[1]#_g347331_|
                               |gxc[1]#_g347324_|
                               'slots:
                               (list |gxc[1]#_g347341_| |gxc[1]#_g347330_|))
                         (list |gxc[1]#_g347342_|
                               |gxc[1]#_g347324_|
                               'classes:
                               (list |gxc[1]#_g347341_| |gxc[1]#_g347330_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#collect-object-refs-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-object-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#subst-object-refs-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::subst-object-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
