(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g462056_|
    (##structure
     gx#syntax-quote::t
     '::generate-ssxi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g462057_|
    (##structure
     gx#syntax-quote::t
     '::method-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g462058_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj457856%_)
       ($%emit457914 . _%$%emit457914457919%_)
       ($%emit457960 . _%$%emit457960457965%_)
       (emit . _%emit457858%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g462059_|
    (##structure
     gx#syntax-quote::t
     'emit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g462058_|)
     #f))
  (define |gxc[1]#_g462060_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g462061_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx457752%_) (self . _%self457837%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g462062_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g462061_|)
     #f))
  (define |gxc[1]#_g462063_|
    (##structure
     gx#syntax-quote::t
     'emit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g462064_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g462061_|)
     #f))
  (define |gxc[1]#_g462065_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g462056_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g462057_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations-emit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g462057_|)
       'emit
       '#t
       '#f))
    (define gerbil/compiler/optimize~0~types#::method-declarations-unchecked-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g462057_|)
       'emit
       '#t
       '#f))
    (define gerbil/compiler/optimize~0~types#&::method-declarations-emit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g462057_|)
       'emit
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#&::method-declarations-unchecked-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g462057_|)
       'emit
       '#f
       '#f))
    (define gerbil/compiler/optimize~0~types#make-::method-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g462059_| 'emit)
                               |gxc[1]#_g462060_|
                               'emit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g462057_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize~0~types#::method-declarations-emit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g462057_|)
       'emit
       '#t
       '#t))
    (define gerbil/compiler/optimize~0~types#collect-method-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g462062_| 'stx)
                               |gxc[1]#_g462060_|
                               '#f
                               '())
                         (list |gxc[1]#_g462063_|
                               |gxc[1]#_g462060_|
                               'emit:
                               (list |gxc[1]#_g462064_| |gxc[1]#_g462065_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize~0~types#collect-method-declaration%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::method-declarations)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
