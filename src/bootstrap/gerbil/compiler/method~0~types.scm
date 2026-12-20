(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g262002_|
    (##structure
     gx#syntax-quote::t
     '::void-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262003_|
    (##structure
     gx#syntax-quote::t
     '::void-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262004_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262005_|
    (##structure
     gx#syntax-quote::t
     '::walk-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262006_|
    (##structure
     gx#syntax-quote::t
     '::false-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262007_|
    (##structure
     gx#syntax-quote::t
     '::false-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262008_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262009_|
    (##structure
     gx#syntax-quote::t
     '::identity-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262010_|
    (##structure
     gx#syntax-quote::t
     '::identity-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262011_|
    (##structure
     gx#syntax-quote::t
     '::identity
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262012_|
    (##structure
     gx#syntax-quote::t
     '::module-proof-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262013_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj261356%_)
       ($%visit261460 . _%$%visit261460261465%_)
       ($%visit261414 . _%$%visit261414261419%_)
       (visit . _%visit261358%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g262014_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262013_|)
     #f))
  (define |gxc[1]#_g262015_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262016_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx261252%_) (self . _%self261337%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g262017_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262016_|)
     #f))
  (define |gxc[1]#_g262018_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262019_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262016_|)
     #f))
  (define |gxc[1]#_g262020_|
    (##structure
     gx#syntax-quote::t
     '::collect-proof-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262021_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj260871%_)
       ($%visit260929 . _%$%visit260929260934%_)
       ($%visit260975 . _%$%visit260975260980%_)
       (visit . _%visit260873%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g262022_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262021_|)
     #f))
  (define |gxc[1]#_g262023_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx260767%_) (self . _%self260852%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g262024_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262023_|)
     #f))
  (define |gxc[1]#_g262025_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g262023_|)
     #f))
  (define |gxc[1]#_g262026_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g262027_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262002_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262003_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262004_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::walk-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262005_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262006_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262007_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262008_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262009_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262010_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262011_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262012_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262012_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262012_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262012_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262012_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262014_| 'visit)
                               |gxc[1]#_g262015_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g262012_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262012_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262017_| 'stx)
                               |gxc[1]#_g262015_|
                               '#f
                               '())
                         (list |gxc[1]#_g262018_|
                               |gxc[1]#_g262015_|
                               'visit:
                               (list |gxc[1]#_g262019_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262020_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262020_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262020_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262020_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262020_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262022_| 'visit)
                               |gxc[1]#_g262015_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g262020_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262020_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g262024_| 'stx)
                               |gxc[1]#_g262015_|
                               '#f
                               '())
                         (list |gxc[1]#_g262018_|
                               |gxc[1]#_g262015_|
                               'visit:
                               (list |gxc[1]#_g262025_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262026_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::basic-xform?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g262027_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#xform-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ()) (stx required #f ()) (inner optional #f ()))
          #f))
       '#t
       'lambda))))
