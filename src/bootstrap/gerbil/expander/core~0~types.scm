(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g237632_|
    (##structure
     gx#syntax-quote::t
     'expander-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237633_|
    (##structure
     gx#syntax-quote::t
     'root-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237634_|
    (##structure
     gx#syntax-quote::t
     'phi-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237635_|
    (##structure
     gx#syntax-quote::t
     'top-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237636_|
    (##structure
     gx#syntax-quote::t
     'module-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237637_|
    (##structure
     gx#syntax-quote::t
     'prelude-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237638_|
    (##structure
     gx#syntax-quote::t
     'local-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237639_|
    (##structure
     gx#syntax-quote::t
     'binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237640_|
    (##structure
     gx#syntax-quote::t
     'runtime-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237641_|
    (##structure
     gx#syntax-quote::t
     'local-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237642_|
    (##structure
     gx#syntax-quote::t
     'top-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237643_|
    (##structure
     gx#syntax-quote::t
     'module-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237644_|
    (##structure
     gx#syntax-quote::t
     'extern-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237645_|
    (##structure
     gx#syntax-quote::t
     'syntax-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237646_|
    (##structure
     gx#syntax-quote::t
     'import-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237647_|
    (##structure
     gx#syntax-quote::t
     'alias-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237648_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237649_|
    (##structure
     gx#syntax-quote::t
     'core-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237650_|
    (##structure
     gx#syntax-quote::t
     'expression-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237651_|
    (##structure
     gx#syntax-quote::t
     'special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237652_|
    (##structure
     gx#syntax-quote::t
     'definition-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237653_|
    (##structure
     gx#syntax-quote::t
     'top-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237654_|
    (##structure
     gx#syntax-quote::t
     'module-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237655_|
    (##structure
     gx#syntax-quote::t
     'feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237656_|
    (##structure
     gx#syntax-quote::t
     'private-feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237657_|
    (##structure
     gx#syntax-quote::t
     'reserved-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237658_|
    (##structure
     gx#syntax-quote::t
     'macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237659_|
    (##structure
     gx#syntax-quote::t
     'rename-macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237660_|
    (##structure
     gx#syntax-quote::t
     'user-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g237661_|
    (##structure
     gx#syntax-quote::t
     'expander-mark
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/core~0~types#expander-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237632_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237633_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#phi-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237634_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237635_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237636_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237637_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237638_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237639_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237640_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237641_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237642_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237643_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237644_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237645_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#import-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237646_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#alias-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237647_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237648_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237648_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237648_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237648_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237648_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237649_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237650_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237651_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237652_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237653_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237654_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237655_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237655_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237655_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237655_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237655_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237656_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237656_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237656_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237656_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237656_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237657_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237657_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237657_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237657_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237657_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237658_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237658_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237658_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237658_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237658_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237659_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237659_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237659_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237659_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237659_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237660_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'trace
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g237661_|)
       'trace
       '#f
       '#f))
    (define gerbil/expander/core~0~types#raise-syntax-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#eval-syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#eval-syntax+1
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand*
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (stop? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand-block
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expand-special required #f ())
           (begin-form optional #f ())
           (expand-e optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand-include%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (rpath optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-apply-expander
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((K required #f ()) (stx required #f ()) (method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-apply-user-expander
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ()) (stx required #f ()) (method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (phi optional #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#bind-identifier!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (val required #f ())
           (rebind? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (phi optional #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-bind!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ())
           (val required #f ())
           (rebind? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-top
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ()) (stop? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-root
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-rebind?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ()) (ignore rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-namespace
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#expander-binding?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((bind required #f ()) (is? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-bound-identifier?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (bound? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-quote-syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (src optional #f ())
           (ctx optional #f ())
           (marks optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((hd required #f ()) (rest rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-cons*
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((hd required #f ()) (rest rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-resolve-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx-path required #f ()) (rel optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-deserialize-mark
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((repr required #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-local-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-local-value
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))))
