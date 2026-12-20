(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g346328_|
    (##structure
     gx#syntax-quote::t
     '::generate-method-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346329_|
    (##structure
     gx#syntax-quote::t
     '::extract-receiver
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346330_|
    (##structure
     gx#syntax-quote::t
     '::collect-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346331_|
    (gx#core-deserialize-mark
     '(0
       ($%slots344675 . _%$%slots344675344684%_)
       ($%receiver344732 . _%$%receiver344732344739%_)
       (methods . _%methods344620%_)
       ($%receiver344673 . _%$%receiver344673344680%_)
       ($%slots344734 . _%$%slots344734344743%_)
       ($%methods344674 . _%$%methods344674344682%_)
       (slots . _%slots344566%_)
       ($%methods344733 . _%$%methods344733344741%_)
       (receiver . _%receiver344687%_)
       ($obj . _%$obj344564%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g346332_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346331_|)
     #f))
  (define |gxc[1]#_g346333_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346334_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346331_|)
     #f))
  (define |gxc[1]#_g346335_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346336_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346331_|)
     #f))
  (define |gxc[1]#_g346337_|
    (gx#core-deserialize-mark
     '(0 (self . _%self344545%_) (stx . _%stx344433%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g346338_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346337_|)
     #f))
  (define |gxc[1]#_g346339_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346340_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346337_|)
     #f))
  (define |gxc[1]#_g346341_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346342_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346343_|
    (##structure
     gx#syntax-quote::t
     '::subst-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346344_|
    (gx#core-deserialize-mark
     '(0
       (klass . _%klass344298%_)
       ($%receiver344350 . _%$%receiver344350344359%_)
       ($%classes344354 . _%$%classes344354344367%_)
       (methods . _%methods344222%_)
       ($%slots344278 . _%$%slots344278344290%_)
       ($%klass344351 . _%$%klass344351344361%_)
       ($%methods344352 . _%$%methods344352344363%_)
       ($%receiver344275 . _%$%receiver344275344284%_)
       (classes . _%classes344114%_)
       (slots . _%slots344168%_)
       ($%classes344279 . _%$%classes344279344292%_)
       ($%slots344353 . _%$%slots344353344365%_)
       (receiver . _%receiver344295%_)
       ($%methods344277 . _%$%methods344277344288%_)
       ($obj . _%$obj344112%_)
       ($%klass344276 . _%$%klass344276344286%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g346345_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346344_|)
     #f))
  (define |gxc[1]#_g346346_|
    (##structure
     gx#syntax-quote::t
     'klass
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346344_|)
     #f))
  (define |gxc[1]#_g346347_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346344_|)
     #f))
  (define |gxc[1]#_g346348_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346344_|)
     #f))
  (define |gxc[1]#_g346349_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346344_|)
     #f))
  (define |gxc[1]#_g346350_|
    (gx#core-deserialize-mark
     '(0 (self . _%self344093%_) (stx . _%stx343948%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g346351_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346350_|)
     #f))
  (define |gxc[1]#_g346352_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346350_|)
     #f))
  (define |gxc[1]#_g346353_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346328_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::extract-receiver?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346329_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346332_| 'receiver)
                               |gxc[1]#_g346333_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g346334_| 'methods)
                               |gxc[1]#_g346335_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g346336_| 'slots)
                               |gxc[1]#_g346335_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g346330_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346330_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346338_| 'stx)
                               |gxc[1]#_g346335_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (list |gxc[1]#_g346339_|
                               |gxc[1]#_g346335_|
                               'methods:
                               (list |gxc[1]#_g346340_| |gxc[1]#_g346341_|))
                         (list |gxc[1]#_g346342_|
                               |gxc[1]#_g346335_|
                               'slots:
                               (list |gxc[1]#_g346340_| |gxc[1]#_g346341_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346345_| 'receiver)
                               |gxc[1]#_g346333_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g346346_| 'klass)
                               |gxc[1]#_g346333_|
                               'klass:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g346347_| 'methods)
                               |gxc[1]#_g346335_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g346348_| 'slots)
                               |gxc[1]#_g346335_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g346349_| 'classes)
                               |gxc[1]#_g346335_|
                               'classes:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g346343_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346343_|)
       'classes
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346351_| 'stx)
                               |gxc[1]#_g346335_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(klass required klass: ()))
                         (list |gxc[1]#_g346339_|
                               |gxc[1]#_g346335_|
                               'methods:
                               (list |gxc[1]#_g346352_| |gxc[1]#_g346341_|))
                         (list |gxc[1]#_g346342_|
                               |gxc[1]#_g346335_|
                               'slots:
                               (list |gxc[1]#_g346352_| |gxc[1]#_g346341_|))
                         (list |gxc[1]#_g346353_|
                               |gxc[1]#_g346335_|
                               'classes:
                               (list |gxc[1]#_g346352_| |gxc[1]#_g346341_|)))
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
