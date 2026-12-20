(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g461712_|
    (##structure
     gx#syntax-quote::t
     '::generate-ssxi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g461713_|
    (##structure
     gx#syntax-quote::t
     '::method-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g461714_|
    (gx#core-deserialize-mark
     '(0
       ($%emit457616 . _%$%emit457616457621%_)
       (emit . _%emit457514%_)
       ($obj . _%$obj457512%_)
       ($%emit457570 . _%$%emit457570457575%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g461715_|
    (##structure
     gx#syntax-quote::t
     'emit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g461714_|)
     #f))
  (define |gxc[1]#_g461716_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g461717_|
    (gx#core-deserialize-mark
     '(0 (self . _%self457493%_) (stx . _%stx457408%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g461718_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g461717_|)
     #f))
  (define |gxc[1]#_g461719_|
    (##structure
     gx#syntax-quote::t
     'emit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g461720_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g461717_|)
     #f))
  (define |gxc[1]#_g461721_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize~0~types#optimize!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())
           (rewrite? optional #f ())
           (method-modules optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#load-adjacent-ssxi!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((provider required #f (:- :string)) (id required #f (:- :symbol)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#read-ssxi!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (:- :string)) (id required #f (:- :symbol))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#write-ssxi
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f (:- :symbol))
           (records required #f ())
           (port required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#check-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (generate-specializers? required #f ())
           (sources optional #f ())
           (emit-method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#optimize-checked-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (sources optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize~0~types#::generate-ssxi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g461712_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g461713_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations-emit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g461713_|)
       'emit
       '#t
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations-unchecked-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g461713_|)
       'emit
       '#t
       '#f))
    (define gerbil/compiler/optimize~0~types#&::method-declarations-emit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g461713_|)
       'emit
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#&::method-declarations-unchecked-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g461713_|)
       'emit
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#make-::method-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g461715_| 'emit)
                               |gxc[1]#_g461716_|
                               'emit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g461713_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize~0~types#::method-declarations-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g461713_|)
       'emit
       '#t
       '#t))
    (define gerbil/compiler/optimize~0~types#collect-method-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g461718_| 'stx)
                               |gxc[1]#_g461716_|
                               '#f
                               '())
                         (list |gxc[1]#_g461719_|
                               |gxc[1]#_g461716_|
                               'emit:
                               (list |gxc[1]#_g461720_| |gxc[1]#_g461721_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize~0~types#collect-method-declaration%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::method-declarations)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
