(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g279768_|
    (##structure
     gx#syntax-quote::t
     '::collect-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279769_|
    (##structure
     gx#syntax-quote::t
     '::lift-modules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279770_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx277611%_) (self . _%self277616%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g279771_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279770_|)
     #f))
  (define |gxc[1]#_g279772_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279773_|
    (##structure
     gx#syntax-quote::t
     '::find-runtime-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279774_|
    (##structure
     gx#syntax-quote::t
     '::find-lambda-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279775_|
    (##structure
     gx#syntax-quote::t
     '::count-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279776_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-empty
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279777_|
    (##structure
     gx#syntax-quote::t
     '::generate-loader
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279778_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279779_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279780_|
    (##structure
     gx#syntax-quote::t
     '::collect-expression-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279781_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj277382%_)
       ($%table277437 . _%$%table277437277442%_)
       (table . _%table277384%_)
       ($%table277480 . _%$%table277480277485%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g279782_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279781_|)
     #f))
  (define |gxc[1]#_g279783_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx277284%_) (self . _%self277363%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g279784_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279783_|)
     #f))
  (define |gxc[1]#_g279785_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279786_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279783_|)
     #f))
  (define |gxc[1]#_g279787_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279788_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279789_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx277200%_) (self . _%self277205%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g279790_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279789_|)
     #f))
  (define |gxc[1]#_g279791_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279792_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx277116%_) (self . _%self277121%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g279793_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279792_|)
     #f))
  (define |gxc[1]#_g279794_|
    (##structure
     gx#syntax-quote::t
     'meta-state-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g279795_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj266425%_)
       (ctx . _%ctx266546%_)
       (n . _%n266427%_)
       (phi . _%phi266489%_)
       (code . _%code266605%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g279796_|
    (##structure
     gx#syntax-quote::t
     'ctx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279795_|)
     #f))
  (define |gxc[1]#_g279797_|
    (##structure
     gx#syntax-quote::t
     'phi
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279795_|)
     #f))
  (define |gxc[1]#_g279798_|
    (##structure
     gx#syntax-quote::t
     'n
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279795_|)
     #f))
  (define |gxc[1]#_g279799_|
    (##structure
     gx#syntax-quote::t
     'code
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g279795_|)
     #f))
  (define |gxc[1]#_g279800_|
    (##structure
     gx#syntax-quote::t
     'meta-state
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/compile~0~types#::collect-bindings?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279768_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279769_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279769_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279769_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279769_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279769_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-lift-modules
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g279771_| 'stx)
                               |gxc[1]#_g279772_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(modules required modules: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::find-runtime-code?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279773_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::find-lambda-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279774_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::count-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279775_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-empty?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279776_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-loader?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279777_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279778_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-phi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279779_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279780_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279780_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279780_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279780_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279780_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-::collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g279782_| 'table)
                               |gxc[1]#_g279772_|
                               'table:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g279780_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279780_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#apply-collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g279784_| 'stx)
                               |gxc[1]#_g279772_|
                               '#f
                               '())
                         (list |gxc[1]#_g279785_|
                               |gxc[1]#_g279772_|
                               'table:
                               (list |gxc[1]#_g279786_| |gxc[1]#_g279787_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::generate-meta?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279788_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279788_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279788_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279788_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279788_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g279790_| 'stx)
                               |gxc[1]#_g279772_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(state required state: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279791_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279791_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279791_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279791_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279791_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta-phi
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g279793_| 'stx)
                               |gxc[1]#_g279772_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(state required state: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#lift-modules-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lift-modules)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-check-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((vals required #f ())
           (hd required #f ())
           (expr required #f ())
           (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-values-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((var required #f ())
           (i required #f ())
           (rest required #f ())
           (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-values->list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((var required #f ()) (i required #f ()) (count optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ())
           (stx required #f ())
           (compiled-body? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-let-values-bind
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((vals required #f ()) (hd required #f ()) (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-letrec-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ())
           (stx required #f ())
           (compiled-body? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-import%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-provide%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-type-repr
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((expr required #f ()) (in-type-section? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-phi-define-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta-phi)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-phi-expr
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta-phi)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-block?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-meta-state-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g279796_| 'ctx)
                               |gxc[1]#_g279772_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: expander-context)))
                         (list (gx#datum->syntax |gxc[1]#_g279797_| 'phi)
                               |gxc[1]#_g279772_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g279798_| 'n)
                               |gxc[1]#_g279772_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (U :fixnum :string))))
                         (list (gx#datum->syntax |gxc[1]#_g279799_| 'code)
                               |gxc[1]#_g279772_|
                               '#f
                               '()))
                   |gxc[1]#_g279794_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'ctx
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'phi
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279794_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'src
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g279800_|)
       'open
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#generate-meta-type-section
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((state required #f (: meta-state))
           (generate required #f (: :procedure)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-begin-phi!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((state required #f (: meta-state)) (phi required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#collect-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-expression-refs))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#collect-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-expression-refs))
           (stx required #f ()))
          #f))
       '#t
       'lambda))))
