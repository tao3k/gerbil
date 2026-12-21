(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g280555_|
    (##structure
     gx#syntax-quote::t
     '::collect-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280556_|
    (##structure
     gx#syntax-quote::t
     '::lift-modules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280557_|
    (gx#core-deserialize-mark
     '(0 (self . _%self278403%_) (stx . _%stx278398%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g280558_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280557_|)
     #f))
  (define |gxc[1]#_g280559_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280560_|
    (##structure
     gx#syntax-quote::t
     '::find-runtime-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280561_|
    (##structure
     gx#syntax-quote::t
     '::find-lambda-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280562_|
    (##structure
     gx#syntax-quote::t
     '::count-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280563_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-empty
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280564_|
    (##structure
     gx#syntax-quote::t
     '::generate-loader
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280565_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280566_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280567_|
    (##structure
     gx#syntax-quote::t
     '::collect-expression-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280568_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj278169%_)
       (table . _%table278171%_)
       ($%table278267 . _%$%table278267278272%_)
       ($%table278224 . _%$%table278224278229%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g280569_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280568_|)
     #f))
  (define |gxc[1]#_g280570_|
    (gx#core-deserialize-mark
     '(0 (self . _%self278150%_) (stx . _%stx278071%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g280571_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280570_|)
     #f))
  (define |gxc[1]#_g280572_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280573_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280570_|)
     #f))
  (define |gxc[1]#_g280574_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280575_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280576_|
    (gx#core-deserialize-mark
     '(0 (self . _%self277992%_) (stx . _%stx277987%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g280577_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280576_|)
     #f))
  (define |gxc[1]#_g280578_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280579_|
    (gx#core-deserialize-mark
     '(0 (self . _%self277908%_) (stx . _%stx277903%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g280580_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280579_|)
     #f))
  (define |gxc[1]#_g280581_|
    (##structure
     gx#syntax-quote::t
     'meta-state-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g280582_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj267212%_)
       (phi . _%phi267276%_)
       (n . _%n267214%_)
       (ctx . _%ctx267333%_)
       (code . _%code267392%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g280583_|
    (##structure
     gx#syntax-quote::t
     'ctx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280582_|)
     #f))
  (define |gxc[1]#_g280584_|
    (##structure
     gx#syntax-quote::t
     'phi
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280582_|)
     #f))
  (define |gxc[1]#_g280585_|
    (##structure
     gx#syntax-quote::t
     'n
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280582_|)
     #f))
  (define |gxc[1]#_g280586_|
    (##structure
     gx#syntax-quote::t
     'code
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g280582_|)
     #f))
  (define |gxc[1]#_g280587_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280555_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280556_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280556_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280556_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280556_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280556_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-lift-modules
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g280558_| 'stx)
                               |gxc[1]#_g280559_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280560_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::find-lambda-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280561_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::count-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280562_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-empty?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280563_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-loader?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280564_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280565_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-phi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280566_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280567_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280567_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280567_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280567_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280567_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-::collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g280569_| 'table)
                               |gxc[1]#_g280559_|
                               'table:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g280567_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280567_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#apply-collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g280571_| 'stx)
                               |gxc[1]#_g280559_|
                               '#f
                               '())
                         (list |gxc[1]#_g280572_|
                               |gxc[1]#_g280559_|
                               'table:
                               (list |gxc[1]#_g280573_| |gxc[1]#_g280574_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::generate-meta?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280575_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280575_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280575_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280575_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280575_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g280577_| 'stx)
                               |gxc[1]#_g280559_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280578_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280578_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280578_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280578_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280578_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta-phi
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g280580_| 'stx)
                               |gxc[1]#_g280559_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-meta-state-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g280583_| 'ctx)
                               |gxc[1]#_g280559_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: expander-context)))
                         (list (gx#datum->syntax |gxc[1]#_g280584_| 'phi)
                               |gxc[1]#_g280559_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g280585_| 'n)
                               |gxc[1]#_g280559_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (U :fixnum :string))))
                         (list (gx#datum->syntax |gxc[1]#_g280586_| 'code)
                               |gxc[1]#_g280559_|
                               '#f
                               '()))
                   |gxc[1]#_g280581_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'ctx
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'phi
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280581_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'src
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g280587_|)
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
