(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g256757_|
    (##structure
     gx#syntax-quote::t
     'symbol-table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g256758_|
    (##structure
     gx#syntax-quote::t
     'compile-budgets
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g256759_|
    (gx#core-deserialize-mark
     '(0
       (inference . _%inference255988%_)
       (fixpoint . _%fixpoint256045%_)
       ($%fixpoint256101 . _%$%fixpoint256101256108%_)
       ($%inference256102 . _%$%inference256102256110%_)
       ($%reported256168 . _%$%reported256168256177%_)
       ($%reported256103 . _%$%reported256103256112%_)
       (reported . _%reported256119%_)
       ($%fixpoint256166 . _%$%fixpoint256166256173%_)
       ($%inference256167 . _%$%inference256167256175%_)
       ($obj . _%$obj255986%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g256760_|
    (##structure
     gx#syntax-quote::t
     'fixpoint
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g256759_|)
     #f))
  (define |gxc[1]#_g256761_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g256762_|
    (##structure
     gx#syntax-quote::t
     'inference
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g256759_|)
     #f))
  (define |gxc[1]#_g256763_|
    (##structure
     gx#syntax-quote::t
     'reported
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g256759_|)
     #f))
  (define |gxc[1]#_g256764_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g256765_|
    (##structure
     gx#syntax-quote::t
     'CompilerBug
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/base~0~types#symbol-table?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-gensyms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'gensyms
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-bindings
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'bindings
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-phase-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'phase-resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'gensyms
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'bindings
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'phase-resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-gensyms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'gensyms
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-bindings
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'bindings
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-phase-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'phase-resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'gensyms
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'bindings
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'phase-resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'gensyms
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#symbol-table-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'bindings
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#symbol-table-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256757_|)
       'phase-resolutions
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#raise-compile-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ()) (stx required #f ()) (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-warning
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#report-compile-warning
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-budgets?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-fixpoint
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'fixpoint
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-inference
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'inference
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-reported
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'reported
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-unchecked-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'fixpoint
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-unchecked-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'inference
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-reported-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'reported
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-fixpoint
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'fixpoint
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-inference
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'inference
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-reported
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'reported
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-unchecked-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'fixpoint
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-unchecked-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'inference
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-reported-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'reported
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#make-compile-budgets
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g256760_| 'fixpoint)
                               |gxc[1]#_g256761_|
                               'fixpoint:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g256762_| 'inference)
                               |gxc[1]#_g256761_|
                               'inference:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g256763_| 'reported)
                               |gxc[1]#_g256764_|
                               'reported:
                               '()))
                   |gxc[1]#_g256758_|))
       '#f
       'lambda))
    (define gerbil/compiler/base~0~types#compile-budgets-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'fixpoint
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#compile-budgets-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256758_|)
       'inference
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#warn-budget-exhausted
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (limit required #f ())
           (stx required #f ())
           (message required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#CompilerBug?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'continuation
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'message
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'irritants
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'where
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'continuation
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'message
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'irritants
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'where
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'continuation
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'message
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'irritants
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'where
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'continuation
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'message
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'irritants
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g256765_|)
       'where
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#raise-compiler-bug
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((where required #f ())
           (origin required #f ())
           (message required #f (: :string))
           (irritants required #f (: List)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#verbose
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((args rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())) (Maybe binding)))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-syntax-local-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#generate-runtime-temporary
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((top optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#generate-runtime-gensym-reference
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((sym required #f ()) (quote? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#runtime-identifier-properties
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (encode-type optional #f ())
           (lift-type optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#add-compile-job!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f ()) (name optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#execute-pending-compile-jobs!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((cores optional #f ())) #f))
       '#t
       'lambda))))
