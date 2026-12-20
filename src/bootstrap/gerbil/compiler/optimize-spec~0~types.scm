(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g346524_|
    (##structure
     gx#syntax-quote::t
     '::generate-method-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346525_|
    (##structure
     gx#syntax-quote::t
     '::extract-receiver
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346526_|
    (##structure
     gx#syntax-quote::t
     '::collect-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346527_|
    (gx#core-deserialize-mark
     '(0
       ($%methods344929 . _%$%methods344929344937%_)
       ($obj . _%$obj344760%_)
       ($%slots344871 . _%$%slots344871344880%_)
       (slots . _%slots344762%_)
       (receiver . _%receiver344883%_)
       ($%methods344870 . _%$%methods344870344878%_)
       ($%receiver344869 . _%$%receiver344869344876%_)
       ($%receiver344928 . _%$%receiver344928344935%_)
       (methods . _%methods344816%_)
       ($%slots344930 . _%$%slots344930344939%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g346528_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346527_|)
     #f))
  (define |gxc[1]#_g346529_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346530_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346527_|)
     #f))
  (define |gxc[1]#_g346531_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346532_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346527_|)
     #f))
  (define |gxc[1]#_g346533_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx344629%_) (self . _%self344741%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g346534_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346533_|)
     #f))
  (define |gxc[1]#_g346535_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346536_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346533_|)
     #f))
  (define |gxc[1]#_g346537_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346538_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346539_|
    (##structure
     gx#syntax-quote::t
     '::subst-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g346540_|
    (gx#core-deserialize-mark
     '(0
       ($%methods344473 . _%$%methods344473344484%_)
       ($obj . _%$obj344308%_)
       (klass . _%klass344494%_)
       ($%receiver344471 . _%$%receiver344471344480%_)
       ($%klass344472 . _%$%klass344472344482%_)
       (slots . _%slots344364%_)
       ($%classes344475 . _%$%classes344475344488%_)
       ($%slots344549 . _%$%slots344549344561%_)
       (receiver . _%receiver344491%_)
       ($%classes344550 . _%$%classes344550344563%_)
       ($%klass344547 . _%$%klass344547344557%_)
       ($%methods344548 . _%$%methods344548344559%_)
       (classes . _%classes344310%_)
       (methods . _%methods344418%_)
       ($%receiver344546 . _%$%receiver344546344555%_)
       ($%slots344474 . _%$%slots344474344486%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g346541_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346540_|)
     #f))
  (define |gxc[1]#_g346542_|
    (##structure
     gx#syntax-quote::t
     'klass
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346540_|)
     #f))
  (define |gxc[1]#_g346543_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346540_|)
     #f))
  (define |gxc[1]#_g346544_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346540_|)
     #f))
  (define |gxc[1]#_g346545_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346540_|)
     #f))
  (define |gxc[1]#_g346546_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx344144%_) (self . _%self344289%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g346547_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346546_|)
     #f))
  (define |gxc[1]#_g346548_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g346546_|)
     #f))
  (define |gxc[1]#_g346549_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346524_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::extract-receiver?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346525_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346528_| 'receiver)
                               |gxc[1]#_g346529_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g346530_| 'methods)
                               |gxc[1]#_g346531_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g346532_| 'slots)
                               |gxc[1]#_g346531_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g346526_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346526_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346534_| 'stx)
                               |gxc[1]#_g346531_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (list |gxc[1]#_g346535_|
                               |gxc[1]#_g346531_|
                               'methods:
                               (list |gxc[1]#_g346536_| |gxc[1]#_g346537_|))
                         (list |gxc[1]#_g346538_|
                               |gxc[1]#_g346531_|
                               'slots:
                               (list |gxc[1]#_g346536_| |gxc[1]#_g346537_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346541_| 'receiver)
                               |gxc[1]#_g346529_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g346542_| 'klass)
                               |gxc[1]#_g346529_|
                               'klass:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g346543_| 'methods)
                               |gxc[1]#_g346531_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g346544_| 'slots)
                               |gxc[1]#_g346531_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g346545_| 'classes)
                               |gxc[1]#_g346531_|
                               'classes:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g346539_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g346539_|)
       'classes
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g346547_| 'stx)
                               |gxc[1]#_g346531_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(klass required klass: ()))
                         (list |gxc[1]#_g346535_|
                               |gxc[1]#_g346531_|
                               'methods:
                               (list |gxc[1]#_g346548_| |gxc[1]#_g346537_|))
                         (list |gxc[1]#_g346538_|
                               |gxc[1]#_g346531_|
                               'slots:
                               (list |gxc[1]#_g346548_| |gxc[1]#_g346537_|))
                         (list |gxc[1]#_g346549_|
                               |gxc[1]#_g346531_|
                               'classes:
                               (list |gxc[1]#_g346548_| |gxc[1]#_g346537_|)))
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
