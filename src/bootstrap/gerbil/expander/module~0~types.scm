(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g245179_|
    (##structure
     gx#syntax-quote::t
     'module-import
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245180_|
    (##structure
     gx#syntax-quote::t
     'module-export
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245181_|
    (##structure
     gx#syntax-quote::t
     'import-set
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245182_|
    (##structure
     gx#syntax-quote::t
     'export-set
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245183_|
    (##structure
     gx#syntax-quote::t
     'import-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245184_|
    (##structure
     gx#syntax-quote::t
     'export-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245185_|
    (##structure
     gx#syntax-quote::t
     'import-export-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/module~0~types#module-import?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-import-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&module-import-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245179_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-export?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-export-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&module-export-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245180_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-set?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'imports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'imports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'imports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245181_|)
       'imports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-set?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-exports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'exports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-exports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'exports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&export-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-exports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'exports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-exports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245182_|)
       'exports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245183_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245184_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245185_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-module
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f ())
           (reload? optional #f ())
           (eval? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-context-prelude
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-import-module
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rpath required #f ()) (reload? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-resolve-module-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx-path required #f ()) (rel optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-library-package-plist
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((dir required #f ()) (exists? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-bind-import!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((in required #f ())
           (ctx optional #f ())
           (force-weak? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-bind-weak-import!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((in required #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-module-export->import
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((out required #f ()) (rename optional #f ()) (dphi optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-expand-import%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (internal-expand? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-expand-export%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (internal-expand? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-bind-feature!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (private? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))))
