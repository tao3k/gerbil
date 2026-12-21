(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g245962_|
    (##structure
     gx#syntax-quote::t
     'module-import
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245963_|
    (##structure
     gx#syntax-quote::t
     'module-export
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245964_|
    (##structure
     gx#syntax-quote::t
     'import-set
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245965_|
    (##structure
     gx#syntax-quote::t
     'export-set
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245966_|
    (##structure
     gx#syntax-quote::t
     'import-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245967_|
    (##structure
     gx#syntax-quote::t
     'export-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g245968_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-import-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&module-import-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245962_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-export?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-export-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&module-export-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245963_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-set?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'imports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'imports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'imports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245964_|)
       'imports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-set?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-exports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'exports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-exports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'exports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&export-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-exports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'exports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-exports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245965_|)
       'exports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245966_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245967_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g245968_|)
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
    (define gerbil/expander/module~0~types#core-resolve-library-module-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((libpath required #f ()) (fetch? optional #f ())) #f))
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
