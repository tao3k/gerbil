(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g466604_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/driver~0~types#ModuleDependencies?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'imports
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#ModuleDependencies-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'imports
       '#t
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'imports
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#&ModuleDependencies-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g466604_|)
       'imports
       '#f
       '#f))
    (define gerbil/compiler/driver~0~types#module-file-id
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f (: :symbol))) :symbol))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-source-file?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (: :string))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-source-changed?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ()) (file required #f (: :string))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-stale-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())
           (path required #f (: :string))
           (checked required #f ())
           (import-source required #f ()))
          (Maybe :string)))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-build-dependencies
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f (: :string)) (checked optional #f (: HashTable)))
          ModuleDependencies))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-dependencies->datum
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((dependencies required #f (: ModuleDependencies))) List))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-dependency-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((paths required #f (: List)) (opts optional #f ())) List))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-module-source
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((srcpath required #f (: :string)) (opts optional #f ())) List))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-module
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((srcpath required #f ()) (opts optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-exe
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((srcpath required #f ()) (opts optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#module-link-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((modules required #f (: List))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-ssxi-code
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f (:- module-context)) (records required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#compile-scm-file
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f ()) (code required #f ()) (phi? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gsc-link-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((phi? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gsc-cc-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((phi? optional #f ()) (static? optional static: ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#gsc-ld-options
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((phi? optional #f ()) (static? optional static: ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#execute-native-compile-job!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((job required #f ()) (run optional #f ())) :void))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#queue-native-compile-job!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((job required #f ())) :void))
       '#t
       'lambda))
    (define gerbil/compiler/driver~0~types#invoke
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((program required #f ())
           (args required #f ())
           (stdout-redirection optional stdout-redirection: ())
           (stderr-redirection optional stderr-redirection: ()))
          #f))
       '#t
       'lambda))))
