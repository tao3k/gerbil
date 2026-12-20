(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g407868_|
    (##structure
     gx#syntax-quote::t
     '::lower-proofs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407869_|
    (gx#core-deserialize-mark
     '(0
       ($%predicates404587 . _%$%predicates404587404614%_)
       ($%split404390 . _%$%split404390404415%_)
       ($%tuple-changed?404592 . _%$%tuple-changed?404592404624%_)
       (projections . _%projections404150%_)
       (predicates . _%predicates403868%_)
       ($%rules404582 . _%$%rules404582404604%_)
       ($%indexed404586 . _%$%indexed404586404612%_)
       ($obj . _%$obj403755%_)
       ($%entries404396 . _%$%entries404396404427%_)
       ($%effects404389 . _%$%effects404389404413%_)
       ($%tuple-changed?404397 . _%$%tuple-changed?404397404429%_)
       (traversals . _%traversals404465%_)
       ($%rewrite?404388 . _%$%rewrite?404388404411%_)
       ($%projections404581 . _%$%projections404581404602%_)
       ($%traversals404398 . _%$%traversals404398404431%_)
       (split . _%split403982%_)
       (refinement . _%refinement404204%_)
       (nominal-predicates . _%nominal-predicates403757%_)
       (entries . _%entries404261%_)
       (tuple-changed? . _%tuple-changed?404462%_)
       ($%operations404588 . _%$%operations404588404616%_)
       ($%nominal-predicates404589 . _%$%nominal-predicates404589404618%_)
       ($%refinement404580 . _%$%refinement404580404600%_)
       ($%rules404387 . _%$%rules404387404409%_)
       (operations . _%operations403814%_)
       (indexed . _%indexed403925%_)
       ($%operations404393 . _%$%operations404393404421%_)
       (facts . _%facts404434%_)
       ($%facts404579 . _%$%facts404579404598%_)
       ($%predicates404392 . _%$%predicates404392404419%_)
       (effects . _%effects404445%_)
       ($%entries404591 . _%$%entries404591404622%_)
       (rewrite? . _%rewrite?404039%_)
       ($%arithmetic404395 . _%$%arithmetic404395404425%_)
       (arithmetic . _%arithmetic404323%_)
       ($%split404585 . _%$%split404585404610%_)
       ($%facts404384 . _%$%facts404384404403%_)
       ($%rewrite?404583 . _%$%rewrite?404583404606%_)
       ($%traversals404593 . _%$%traversals404593404626%_)
       ($%nominal-predicates404394 . _%$%nominal-predicates404394404423%_)
       ($%refinement404385 . _%$%refinement404385404405%_)
       (rules . _%rules404096%_)
       ($%arithmetic404590 . _%$%arithmetic404590404620%_)
       ($%projections404386 . _%$%projections404386404407%_)
       ($%indexed404391 . _%$%indexed404391404417%_)
       ($%effects404584 . _%$%effects404584404608%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407870_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407871_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407872_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407873_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407874_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407875_|
    (##structure
     gx#syntax-quote::t
     '::refine-type-info
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407876_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407877_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407878_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407879_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407880_|
    (##structure
     gx#syntax-quote::t
     ':boolean
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407881_|
    (##structure
     gx#syntax-quote::t
     'effects
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407882_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407883_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407884_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407885_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407886_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407887_|
    (##structure
     gx#syntax-quote::t
     'Values
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407888_|
    (##structure
     gx#syntax-quote::t
     'ProofPath
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407889_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407890_|
    (##structure
     gx#syntax-quote::t
     'indexed-operations
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407891_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407892_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407893_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407894_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407895_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407896_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407897_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407898_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407899_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407900_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407901_|
    (##structure
     gx#syntax-quote::t
     'tuple-changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407902_|
    (##structure
     gx#syntax-quote::t
     'traversals
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407869_|)
     #f))
  (define |gxc[1]#_g407903_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx403377%_) (self . _%self403736%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407904_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407903_|)
     #f))
  (define |gxc[1]#_g407905_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407906_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407903_|)
     #f))
  (define |gxc[1]#_g407907_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407908_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407909_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407910_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407911_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407912_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407913_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407914_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407915_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407916_|
    (##structure
     gx#syntax-quote::t
     'local-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407917_|
    (##structure
     gx#syntax-quote::t
     '::local-references
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407918_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj402735%_)
       (entries . _%entries402794%_)
       ($%join402848 . _%$%join402848402855%_)
       ($%join402903 . _%$%join402903402910%_)
       ($%entries402847 . _%$%entries402847402853%_)
       (join . _%join402737%_)
       ($%entries402902 . _%$%entries402902402908%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407919_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407918_|)
     #f))
  (define |gxc[1]#_g407920_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407918_|)
     #f))
  (define |gxc[1]#_g407921_|
    (##structure
     gx#syntax-quote::t
     '::local-paths
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407922_|
    (gx#core-deserialize-mark
     '(0
       (bound . _%bound402476%_)
       ($%facts402448 . _%$%facts402448402463%_)
       ($obj . _%$obj402331%_)
       ($%facts402531 . _%$%facts402531402546%_)
       (context . _%context402470%_)
       (entries . _%entries402390%_)
       ($%join402527 . _%$%join402527402538%_)
       ($%entries402526 . _%$%entries402526402536%_)
       ($%entries402443 . _%$%entries402443402453%_)
       ($%refs402446 . _%$%refs402446402459%_)
       ($%bound402447 . _%$%bound402447402461%_)
       ($%context402445 . _%$%context402445402457%_)
       (facts . _%facts402479%_)
       ($%refs402529 . _%$%refs402529402542%_)
       (refs . _%refs402473%_)
       ($%bound402530 . _%$%bound402530402544%_)
       ($%context402528 . _%$%context402528402540%_)
       (join . _%join402333%_)
       ($%join402444 . _%$%join402444402455%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407923_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407922_|)
     #f))
  (define |gxc[1]#_g407924_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407922_|)
     #f))
  (define |gxc[1]#_g407925_|
    (##structure
     gx#syntax-quote::t
     'context
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407922_|)
     #f))
  (define |gxc[1]#_g407926_|
    (##structure
     gx#syntax-quote::t
     'refs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407922_|)
     #f))
  (define |gxc[1]#_g407927_|
    (##structure
     gx#syntax-quote::t
     'bound
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407922_|)
     #f))
  (define |gxc[1]#_g407928_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407922_|)
     #f))
  (define |gxc[1]#_g407929_|
    (##structure
     gx#syntax-quote::t
     '::local-index
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407930_|
    (gx#core-deserialize-mark
     '(0
       ($%calls401185 . _%$%calls401185401190%_)
       ($obj . _%$obj401130%_)
       (calls . _%calls401132%_)
       ($%calls401228 . _%$%calls401228401233%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407931_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407930_|)
     #f))
  (define |gxc[1]#_g407932_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx401032%_) (self . _%self401111%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407933_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407932_|)
     #f))
  (define |gxc[1]#_g407934_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407935_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407932_|)
     #f))
  (define |gxc[1]#_g407936_|
    (##structure
     gx#syntax-quote::t
     '::repeating-scan
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407937_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx397528%_) (self . _%self397535%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407938_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407937_|)
     #f))
  (define |gxc[1]#_g407939_|
    (##structure
     gx#syntax-quote::t
     '::unproved-store
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407940_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx395117%_) (self . _%self395126%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407941_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407940_|)
     #f))
  (define |gxc[1]#_g407942_|
    (##structure
     gx#syntax-quote::t
     '::union-result-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407943_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx394306%_) (self . _%self394311%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407944_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407943_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407870_| 'facts)
                               |gxc[1]#_g407871_|
                               'facts:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g407872_|
                                'refinement)
                               |gxc[1]#_g407873_|
                               'refinement:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407875_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407876_|
                                'projections)
                               |gxc[1]#_g407873_|
                               'projections:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407877_|))
                         (list (gx#datum->syntax |gxc[1]#_g407878_| 'rules)
                               |gxc[1]#_g407873_|
                               'rules:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407877_|))
                         (list (gx#datum->syntax |gxc[1]#_g407879_| 'rewrite?)
                               |gxc[1]#_g407873_|
                               'rewrite?:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407880_|))
                         (list (gx#datum->syntax |gxc[1]#_g407881_| 'effects)
                               |gxc[1]#_g407871_|
                               'effects:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407882_| 'split)
                               |gxc[1]#_g407873_|
                               'split:
                               (list |gxc[1]#_g407874_|
                                     (list |gxc[1]#_g407883_|
                                           (list |gxc[1]#_g407884_|
                                                 (list |gxc[1]#_g407885_|
                                                       |gxc[1]#_g407886_|))
                                           (list |gxc[1]#_g407887_|
                                                 |gxc[1]#_g407888_|
                                                 |gxc[1]#_g407888_|))))
                         (list (gx#datum->syntax |gxc[1]#_g407889_| 'indexed)
                               |gxc[1]#_g407873_|
                               'indexed:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407890_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407891_|
                                'predicates)
                               |gxc[1]#_g407873_|
                               'predicates:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407892_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407893_|
                                'operations)
                               |gxc[1]#_g407873_|
                               'operations:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407877_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407894_|
                                'nominal-predicates)
                               |gxc[1]#_g407873_|
                               'nominal-predicates:
                               (list |gxc[1]#_g407874_| |gxc[1]#_g407892_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407895_|
                                'arithmetic)
                               |gxc[1]#_g407873_|
                               'arithmetic:
                               (list |gxc[1]#_g407896_|
                                     (list |gxc[1]#_g407897_|
                                           |gxc[1]#_g407898_|)))
                         (list (gx#datum->syntax |gxc[1]#_g407899_| 'entries)
                               |gxc[1]#_g407871_|
                               'entries:
                               (list |gxc[1]#_g407896_|
                                     (list |gxc[1]#_g407897_|
                                           |gxc[1]#_g407900_|)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407901_|
                                'tuple-changed?)
                               |gxc[1]#_g407871_|
                               'tuple-changed?:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g407902_|
                                'traversals)
                               |gxc[1]#_g407871_|
                               'traversals:
                               '()))
                   |gxc[1]#_g407868_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'arithmetic
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'refinement
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'rewrite?
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'split
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'indexed
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407868_|)
       'nominal-predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#apply-lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407904_| 'stx)
                               |gxc[1]#_g407873_|
                               '#f
                               '())
                         (list |gxc[1]#_g407905_|
                               |gxc[1]#_g407873_|
                               'rules:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407877_|))
                         (list |gxc[1]#_g407907_|
                               |gxc[1]#_g407873_|
                               'rewrite?:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407880_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(effects required effects: ()))
                         (list |gxc[1]#_g407908_|
                               |gxc[1]#_g407873_|
                               'split:
                               (list |gxc[1]#_g407906_|
                                     (list |gxc[1]#_g407883_|
                                           (list |gxc[1]#_g407884_|
                                                 (list |gxc[1]#_g407885_|
                                                       |gxc[1]#_g407886_|))
                                           (list |gxc[1]#_g407887_|
                                                 |gxc[1]#_g407888_|
                                                 |gxc[1]#_g407888_|))))
                         (list |gxc[1]#_g407909_|
                               |gxc[1]#_g407873_|
                               'indexed:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407890_|))
                         (list |gxc[1]#_g407910_|
                               |gxc[1]#_g407873_|
                               'refinement:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407875_|))
                         (list |gxc[1]#_g407911_|
                               |gxc[1]#_g407873_|
                               'projections:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407877_|))
                         (list |gxc[1]#_g407912_|
                               |gxc[1]#_g407873_|
                               'arithmetic:
                               (list |gxc[1]#_g407906_|
                                     (list |gxc[1]#_g407897_|
                                           |gxc[1]#_g407898_|)))
                         (list |gxc[1]#_g407913_|
                               |gxc[1]#_g407873_|
                               'predicates:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407892_|))
                         (list |gxc[1]#_g407914_|
                               |gxc[1]#_g407873_|
                               'operations:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407877_|))
                         (list |gxc[1]#_g407915_|
                               |gxc[1]#_g407873_|
                               'nominal-predicates:
                               (list |gxc[1]#_g407906_| |gxc[1]#_g407892_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-definition%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-entry?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407916_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-call-facts
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((context required #f (:- ::proof-context))
           (bound required #f ())
           (formals required #f ())
           (args required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-references
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407919_| 'entries)
                               |gxc[1]#_g407873_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g407920_| 'join)
                               |gxc[1]#_g407873_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g407917_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407917_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#local-reference%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-references)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-paths
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407923_| 'entries)
                               |gxc[1]#_g407873_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g407924_| 'join)
                               |gxc[1]#_g407873_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure)))
                         (list (gx#datum->syntax |gxc[1]#_g407925_| 'context)
                               |gxc[1]#_g407871_|
                               'context:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407926_| 'refs)
                               |gxc[1]#_g407871_|
                               'refs:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407927_| 'bound)
                               |gxc[1]#_g407871_|
                               'bound:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407928_| 'facts)
                               |gxc[1]#_g407871_|
                               'facts:
                               '()))
                   |gxc[1]#_g407921_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407921_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#local-opaque%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-visit
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths))
           (stx required #f ())
           (facts required #f ())
           (bound optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-begin%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407929_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407929_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407929_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407929_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407929_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407931_| 'calls)
                               |gxc[1]#_g407873_|
                               'calls:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g407929_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407929_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#find-local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407933_| 'stx)
                               |gxc[1]#_g407873_|
                               '#f
                               '())
                         (list |gxc[1]#_g407934_|
                               |gxc[1]#_g407873_|
                               'calls:
                               (list |gxc[1]#_g407935_| |gxc[1]#_g407900_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-index-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-index)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#infer-local-entries
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((context required #f (:- ::proof-context))
           (bindings required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-lambda%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-begin%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#known-proof-test?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (test required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-region%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#assume-predicate-checks
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (checks required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-site
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-expression
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-template-argument
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (body required #f ())
           (family required #f ())
           (index required #f ())
           (mutator optional #f ())
           (result? optional #f ())
           (slot-type optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-spine-traversal
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-loop
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#with-loop-parameters
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407936_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-repeating-scan
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407938_| 'stx)
                               |gxc[1]#_g407873_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(loop required loop: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(site required site: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#repeating-scan-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::repeating-scan)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#repeating-scan-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::repeating-scan)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#warn-repeated-traversal
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (target required #f ())
           (value required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407939_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-unproved-store
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407941_| 'stx)
                               |gxc[1]#_g407873_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(id required id: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(setters required setters: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(element required element: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#unproved-store-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::unproved-store)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#unproved-store-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::unproved-store)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407942_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407942_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407942_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407942_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407942_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#apply-union-result-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407944_| 'stx)
                               |gxc[1]#_g407873_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(target required target: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#union-result-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::union-result-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-structural-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-result-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#operand-evaluation-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (operands required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#check-argument-predicates!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (args required #f ())
           (checks required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-element-arguments
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (id required #f ())
           (args required #f ())
           (rule required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-immediate-thunk
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (args required #f ())
           (rule required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-values-call
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (op required #f ())
           (args required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-letrec%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#infer-source-checks
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (rules required #f (: HashTable))
           (rewrite? required #f ())
           (call-atoms required #f (: (Fn (List) (Maybe List))))
           (refinement required #f ())
           (projections required #f ())
           (arithmetic required #f ()))
          #f))
       '#t
       'lambda))))
