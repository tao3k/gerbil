(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g236863_|
    (##structure
     gx#syntax-quote::t
     'expander-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236864_|
    (##structure
     gx#syntax-quote::t
     'root-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236865_|
    (##structure
     gx#syntax-quote::t
     'phi-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236866_|
    (##structure
     gx#syntax-quote::t
     'top-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236867_|
    (##structure
     gx#syntax-quote::t
     'module-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236868_|
    (##structure
     gx#syntax-quote::t
     'prelude-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236869_|
    (##structure
     gx#syntax-quote::t
     'local-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236870_|
    (##structure
     gx#syntax-quote::t
     'binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236871_|
    (##structure
     gx#syntax-quote::t
     'runtime-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236872_|
    (##structure
     gx#syntax-quote::t
     'local-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236873_|
    (##structure
     gx#syntax-quote::t
     'top-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236874_|
    (##structure
     gx#syntax-quote::t
     'module-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236875_|
    (##structure
     gx#syntax-quote::t
     'extern-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236876_|
    (##structure
     gx#syntax-quote::t
     'syntax-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236877_|
    (##structure
     gx#syntax-quote::t
     'import-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236878_|
    (##structure
     gx#syntax-quote::t
     'alias-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236879_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236880_|
    (##structure
     gx#syntax-quote::t
     'core-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236881_|
    (##structure
     gx#syntax-quote::t
     'expression-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236882_|
    (##structure
     gx#syntax-quote::t
     'special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236883_|
    (##structure
     gx#syntax-quote::t
     'definition-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236884_|
    (##structure
     gx#syntax-quote::t
     'top-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236885_|
    (##structure
     gx#syntax-quote::t
     'module-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236886_|
    (##structure
     gx#syntax-quote::t
     'feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236887_|
    (##structure
     gx#syntax-quote::t
     'private-feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236888_|
    (##structure
     gx#syntax-quote::t
     'reserved-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236889_|
    (##structure
     gx#syntax-quote::t
     'macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236890_|
    (##structure
     gx#syntax-quote::t
     'rename-macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236891_|
    (##structure
     gx#syntax-quote::t
     'user-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g236892_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236863_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236864_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#phi-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236865_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236866_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236867_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236868_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236869_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236870_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236871_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236872_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236873_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236874_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236875_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236876_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#import-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236877_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#alias-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236878_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236879_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236879_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236879_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236879_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236879_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236880_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236881_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236882_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236883_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236884_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236885_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236886_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236886_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236886_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236886_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236886_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236887_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236887_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236887_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236887_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236887_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236888_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236888_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236888_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236888_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236888_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236889_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236889_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236889_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236889_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236889_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236890_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236890_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236890_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236890_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236890_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236891_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'trace
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g236892_|)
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
