(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g453405_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453406_|
    (gx#core-deserialize-mark
     '(0
       ($%declarations449579 . _%$%declarations449579449587%_)
       ($obj . _%$obj449466%_)
       ($%sources449578 . _%$%sources449578449585%_)
       (declarations . _%declarations449538%_)
       ($%sources449521 . _%$%sources449521449528%_)
       ($%declarations449522 . _%$%declarations449522449530%_)
       ($%specializers449523 . _%$%specializers449523449532%_)
       ($%specializers449580 . _%$%specializers449580449589%_)
       (specializers . _%specializers449468%_)
       (sources . _%sources449535%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453407_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453406_|)
     #f))
  (define |gxc[1]#_g453408_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453409_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453406_|)
     #f))
  (define |gxc[1]#_g453410_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453406_|)
     #f))
  (define |gxc[1]#_g453411_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453412_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx449352%_) (self . _%self449447%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453413_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453412_|)
     #f))
  (define |gxc[1]#_g453414_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453415_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453412_|)
     #f))
  (define |gxc[1]#_g453416_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453417_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453418_|
    (gx#core-deserialize-mark
     '(0
       (projections . _%projections449152%_)
       ($obj . _%$obj449150%_)
       ($%projections449213 . _%$%projections449213449218%_)
       ($%projections449264 . _%$%projections449264449269%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453419_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453418_|)
     #f))
  (define |gxc[1]#_g453420_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453418_|)
     #f))
  (define |gxc[1]#_g453421_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453418_|)
     #f))
  (define |gxc[1]#_g453422_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx449036%_) (self . _%self449131%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453423_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453422_|)
     #f))
  (define |gxc[1]#_g453424_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453425_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453422_|)
     #f))
  (define |gxc[1]#_g453426_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453427_|
    (gx#core-deserialize-mark
     '(0
       ($%changed?447000 . _%$%changed?447000447008%_)
       ($obj . _%$obj446825%_)
       ($%widen?446935 . _%$%widen?446935446944%_)
       (widen? . _%widen?446954%_)
       (guards . _%guards446827%_)
       (changed? . _%changed?446951%_)
       ($%changed?446934 . _%$%changed?446934446942%_)
       ($%guards446937 . _%$%guards446937446948%_)
       ($%widen?447001 . _%$%widen?447001447010%_)
       ($%guards447003 . _%$%guards447003447014%_)
       ($%sources446936 . _%$%sources446936446946%_)
       ($%sources447002 . _%$%sources447002447012%_)
       (sources . _%sources446881%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453428_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453427_|)
     #f))
  (define |gxc[1]#_g453429_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453427_|)
     #f))
  (define |gxc[1]#_g453430_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453427_|)
     #f))
  (define |gxc[1]#_g453431_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453427_|)
     #f))
  (define |gxc[1]#_g453432_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx446698%_) (self . _%self446806%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453433_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453432_|)
     #f))
  (define |gxc[1]#_g453434_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453435_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453432_|)
     #f))
  (define |gxc[1]#_g453436_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453437_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453438_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj445011%_)
       (domain . _%domain445013%_)
       (arm . _%arm445072%_)
       (raw . _%raw445130%_)
       (stricter . _%stricter445136%_)
       (name . _%name445128%_)
       (bit . _%bit445134%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453439_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453438_|)
     #f))
  (define |gxc[1]#_g453440_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453438_|)
     #f))
  (define |gxc[1]#_g453441_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453438_|)
     #f))
  (define |gxc[1]#_g453442_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453438_|)
     #f))
  (define |gxc[1]#_g453443_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453438_|)
     #f))
  (define |gxc[1]#_g453444_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453438_|)
     #f))
  (define |gxc[1]#_g453445_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453446_|
    (gx#core-deserialize-mark
     '(0
       (projections . _%projections431673%_)
       ($obj . _%$obj431671%_)
       ($%expected431734 . _%$%expected431734431740%_)
       ($%projections431735 . _%$%projections431735431742%_)
       ($%projections431793 . _%$%projections431793431800%_)
       ($%expected431792 . _%$%expected431792431798%_)
       (expected . _%expected431745%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453447_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453446_|)
     #f))
  (define |gxc[1]#_g453448_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453446_|)
     #f))
  (define |gxc[1]#_g453449_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453446_|)
     #f))
  (define |gxc[1]#_g453450_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453446_|)
     #f))
  (define |gxc[1]#_g453451_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx431545%_) (self . _%self431652%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453452_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453451_|)
     #f))
  (define |gxc[1]#_g453453_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453451_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'declarations
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'specializers
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-specializers
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-declarations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'declarations
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::optimize-call-unchecked-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'specializers
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::optimize-call
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453407_| 'sources)
                               |gxc[1]#_g453408_|
                               'sources:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g453409_|
                                'declarations)
                               |gxc[1]#_g453408_|
                               'declarations:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g453410_|
                                'specializers)
                               |gxc[1]#_g453411_|
                               'specializers:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g453405_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::optimize-call-specializers-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453405_|)
       'specializers
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-optimize-call/method
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453413_| 'stx)
                               |gxc[1]#_g453411_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(declarations required declarations: ()))
                         (list |gxc[1]#_g453414_|
                               |gxc[1]#_g453411_|
                               'specializers:
                               (list |gxc[1]#_g453415_| |gxc[1]#_g453416_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453417_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453417_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453417_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453417_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::check-return-type-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453417_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::check-return-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g453419_|
                                'projections)
                               |gxc[1]#_g453411_|
                               'projections:
                               (list |gxc[1]#_g453420_|
                                     (list |gxc[1]#_g453421_|
                                           |gxc[1]#_g453416_|))))
                   |gxc[1]#_g453417_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::check-return-type-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453417_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#verify-return-types
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453423_| 'stx)
                               |gxc[1]#_g453411_|
                               '#f
                               '())
                         (list |gxc[1]#_g453424_|
                               |gxc[1]#_g453411_|
                               'projections:
                               (list |gxc[1]#_g453425_|
                                     (list |gxc[1]#_g453421_|
                                           |gxc[1]#_g453416_|))))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'widen?
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::collect-mutations-and-guards-widen?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'widen?
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453428_| 'changed?)
                               |gxc[1]#_g453408_|
                               'changed?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453429_| 'widen?)
                               |gxc[1]#_g453408_|
                               'widen?:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453430_| 'sources)
                               |gxc[1]#_g453411_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g453431_| 'guards)
                               |gxc[1]#_g453411_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g453426_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#::collect-mutations-and-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453426_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#collect-mutations-and-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453433_| 'stx)
                               |gxc[1]#_g453411_|
                               '#f
                               '())
                         (list |gxc[1]#_g453434_|
                               |gxc[1]#_g453411_|
                               'sources:
                               (list |gxc[1]#_g453435_| |gxc[1]#_g453416_|))
                         (list |gxc[1]#_g453436_|
                               |gxc[1]#_g453411_|
                               'guards:
                               (list |gxc[1]#_g453435_| |gxc[1]#_g453416_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'raw
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'domain
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'bit
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'stricter
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-domain
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-raw-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'raw
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-unchecked-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'domain
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-bit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'bit
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&call-specializer-stricter-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'stricter
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-call-specializer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453439_| 'name)
                               |gxc[1]#_g453411_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453440_| 'raw)
                               |gxc[1]#_g453411_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453441_| 'arm)
                               |gxc[1]#_g453411_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: !fn-arm)))
                         (list (gx#datum->syntax |gxc[1]#_g453442_| 'domain)
                               |gxc[1]#_g453411_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g453443_| 'bit)
                               |gxc[1]#_g453411_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g453444_| 'stricter)
                               |gxc[1]#_g453411_|
                               '#f
                               '()))
                   |gxc[1]#_g453437_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#call-specializer-domain-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453437_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'expected
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-expected-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'expected
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#&::contextual-result-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-call~0~types#make-::contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453447_| 'expected)
                               |gxc[1]#_g453408_|
                               'expected:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g453448_|
                                'projections)
                               |gxc[1]#_g453411_|
                               'projections:
                               (list |gxc[1]#_g453449_|
                                     (list |gxc[1]#_g453450_|
                                           |gxc[1]#_g453416_|))))
                   |gxc[1]#_g453445_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-call~0~types#::contextual-result-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g453445_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-call~0~types#apply-contextual-result
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g453452_| 'stx)
                               |gxc[1]#_g453411_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(expected required expected: ()))
                         (list |gxc[1]#_g453424_|
                               |gxc[1]#_g453411_|
                               'projections:
                               (list |gxc[1]#_g453453_|
                                     (list |gxc[1]#_g453450_|
                                           |gxc[1]#_g453416_|))))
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
