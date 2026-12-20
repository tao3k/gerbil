(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g407668_|
    (##structure
     gx#syntax-quote::t
     '::lower-proofs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407669_|
    (gx#core-deserialize-mark
     '(0
       ($%operations404388 . _%$%operations404388404416%_)
       (effects . _%effects404245%_)
       ($%effects404189 . _%$%effects404189404213%_)
       (projections . _%projections403950%_)
       (traversals . _%traversals404265%_)
       ($%entries404391 . _%$%entries404391404422%_)
       ($%traversals404198 . _%$%traversals404198404231%_)
       ($%tuple-changed?404197 . _%$%tuple-changed?404197404229%_)
       (entries . _%entries404061%_)
       ($%effects404384 . _%$%effects404384404408%_)
       (tuple-changed? . _%tuple-changed?404262%_)
       ($%refinement404185 . _%$%refinement404185404205%_)
       (indexed . _%indexed403725%_)
       ($%rewrite?404383 . _%$%rewrite?404383404406%_)
       ($%tuple-changed?404392 . _%$%tuple-changed?404392404424%_)
       ($%projections404186 . _%$%projections404186404207%_)
       ($%indexed404191 . _%$%indexed404191404217%_)
       ($%predicates404192 . _%$%predicates404192404219%_)
       (operations . _%operations403614%_)
       ($%traversals404393 . _%$%traversals404393404426%_)
       ($%split404190 . _%$%split404190404215%_)
       (facts . _%facts404234%_)
       ($%projections404381 . _%$%projections404381404402%_)
       ($%indexed404386 . _%$%indexed404386404412%_)
       ($%predicates404387 . _%$%predicates404387404414%_)
       ($%entries404196 . _%$%entries404196404227%_)
       (rewrite? . _%rewrite?403839%_)
       ($%rewrite?404188 . _%$%rewrite?404188404211%_)
       (predicates . _%predicates403668%_)
       ($%arithmetic404195 . _%$%arithmetic404195404225%_)
       ($%nominal-predicates404194 . _%$%nominal-predicates404194404223%_)
       (refinement . _%refinement404004%_)
       ($%rules404187 . _%$%rules404187404209%_)
       ($%split404385 . _%$%split404385404410%_)
       ($%nominal-predicates404389 . _%$%nominal-predicates404389404418%_)
       (arithmetic . _%arithmetic404123%_)
       ($%arithmetic404390 . _%$%arithmetic404390404420%_)
       ($%facts404184 . _%$%facts404184404203%_)
       (split . _%split403782%_)
       (nominal-predicates . _%nominal-predicates403557%_)
       ($obj . _%$obj403555%_)
       ($%operations404193 . _%$%operations404193404221%_)
       ($%refinement404380 . _%$%refinement404380404400%_)
       ($%rules404382 . _%$%rules404382404404%_)
       (rules . _%rules403896%_)
       ($%facts404379 . _%$%facts404379404398%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407670_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407671_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407672_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407673_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407674_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407675_|
    (##structure
     gx#syntax-quote::t
     '::refine-type-info
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407676_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407677_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407678_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407679_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407680_|
    (##structure
     gx#syntax-quote::t
     ':boolean
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407681_|
    (##structure
     gx#syntax-quote::t
     'effects
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407682_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407683_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407684_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407685_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407686_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407687_|
    (##structure
     gx#syntax-quote::t
     'Values
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407688_|
    (##structure
     gx#syntax-quote::t
     'ProofPath
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407689_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407690_|
    (##structure
     gx#syntax-quote::t
     'indexed-operations
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407691_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407692_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g407693_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407694_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407695_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407696_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407697_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407698_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407699_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407700_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407701_|
    (##structure
     gx#syntax-quote::t
     'tuple-changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407702_|
    (##structure
     gx#syntax-quote::t
     'traversals
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407669_|)
     #f))
  (define |gxc[1]#_g407703_|
    (gx#core-deserialize-mark
     '(0 (self . _%self403536%_) (stx . _%stx403177%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407704_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407703_|)
     #f))
  (define |gxc[1]#_g407705_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407706_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407703_|)
     #f))
  (define |gxc[1]#_g407707_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407708_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407709_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407710_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407711_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407712_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407713_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407714_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407715_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407716_|
    (##structure
     gx#syntax-quote::t
     'local-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407717_|
    (##structure
     gx#syntax-quote::t
     '::local-references
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407718_|
    (gx#core-deserialize-mark
     '(0
       ($%join402648 . _%$%join402648402655%_)
       (entries . _%entries402594%_)
       ($%entries402647 . _%$%entries402647402653%_)
       ($%entries402702 . _%$%entries402702402708%_)
       ($%join402703 . _%$%join402703402710%_)
       (join . _%join402537%_)
       ($obj . _%$obj402535%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407719_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407718_|)
     #f))
  (define |gxc[1]#_g407720_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407718_|)
     #f))
  (define |gxc[1]#_g407721_|
    (##structure
     gx#syntax-quote::t
     '::local-paths
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407722_|
    (gx#core-deserialize-mark
     '(0
       (bound . _%bound402276%_)
       ($%entries402326 . _%$%entries402326402336%_)
       (refs . _%refs402273%_)
       (entries . _%entries402190%_)
       ($%context402328 . _%$%context402328402340%_)
       ($%join402327 . _%$%join402327402338%_)
       ($%facts402331 . _%$%facts402331402346%_)
       ($%entries402243 . _%$%entries402243402253%_)
       (facts . _%facts402279%_)
       ($%refs402329 . _%$%refs402329402342%_)
       (context . _%context402270%_)
       ($%context402245 . _%$%context402245402257%_)
       ($%facts402248 . _%$%facts402248402263%_)
       ($%join402244 . _%$%join402244402255%_)
       ($%bound402247 . _%$%bound402247402261%_)
       ($%bound402330 . _%$%bound402330402344%_)
       (join . _%join402133%_)
       ($obj . _%$obj402131%_)
       ($%refs402246 . _%$%refs402246402259%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407723_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407722_|)
     #f))
  (define |gxc[1]#_g407724_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407722_|)
     #f))
  (define |gxc[1]#_g407725_|
    (##structure
     gx#syntax-quote::t
     'context
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407722_|)
     #f))
  (define |gxc[1]#_g407726_|
    (##structure
     gx#syntax-quote::t
     'refs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407722_|)
     #f))
  (define |gxc[1]#_g407727_|
    (##structure
     gx#syntax-quote::t
     'bound
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407722_|)
     #f))
  (define |gxc[1]#_g407728_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407722_|)
     #f))
  (define |gxc[1]#_g407729_|
    (##structure
     gx#syntax-quote::t
     '::local-index
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407730_|
    (gx#core-deserialize-mark
     '(0
       ($%calls401028 . _%$%calls401028401033%_)
       (calls . _%calls400932%_)
       ($obj . _%$obj400930%_)
       ($%calls400985 . _%$%calls400985400990%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g407731_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407730_|)
     #f))
  (define |gxc[1]#_g407732_|
    (gx#core-deserialize-mark
     '(0 (self . _%self400911%_) (stx . _%stx400832%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407733_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407732_|)
     #f))
  (define |gxc[1]#_g407734_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407735_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407732_|)
     #f))
  (define |gxc[1]#_g407736_|
    (##structure
     gx#syntax-quote::t
     '::repeating-scan
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407737_|
    (gx#core-deserialize-mark
     '(0 (self . _%self397335%_) (stx . _%stx397328%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407738_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407737_|)
     #f))
  (define |gxc[1]#_g407739_|
    (##structure
     gx#syntax-quote::t
     '::unproved-store
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407740_|
    (gx#core-deserialize-mark
     '(0 (self . _%self394926%_) (stx . _%stx394917%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407741_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407740_|)
     #f))
  (define |gxc[1]#_g407742_|
    (##structure
     gx#syntax-quote::t
     '::union-result-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g407743_|
    (gx#core-deserialize-mark
     '(0 (self . _%self394111%_) (stx . _%stx394106%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g407744_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g407743_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407670_| 'facts)
                               |gxc[1]#_g407671_|
                               'facts:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g407672_|
                                'refinement)
                               |gxc[1]#_g407673_|
                               'refinement:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407675_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407676_|
                                'projections)
                               |gxc[1]#_g407673_|
                               'projections:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407677_|))
                         (list (gx#datum->syntax |gxc[1]#_g407678_| 'rules)
                               |gxc[1]#_g407673_|
                               'rules:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407677_|))
                         (list (gx#datum->syntax |gxc[1]#_g407679_| 'rewrite?)
                               |gxc[1]#_g407673_|
                               'rewrite?:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407680_|))
                         (list (gx#datum->syntax |gxc[1]#_g407681_| 'effects)
                               |gxc[1]#_g407671_|
                               'effects:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407682_| 'split)
                               |gxc[1]#_g407673_|
                               'split:
                               (list |gxc[1]#_g407674_|
                                     (list |gxc[1]#_g407683_|
                                           (list |gxc[1]#_g407684_|
                                                 (list |gxc[1]#_g407685_|
                                                       |gxc[1]#_g407686_|))
                                           (list |gxc[1]#_g407687_|
                                                 |gxc[1]#_g407688_|
                                                 |gxc[1]#_g407688_|))))
                         (list (gx#datum->syntax |gxc[1]#_g407689_| 'indexed)
                               |gxc[1]#_g407673_|
                               'indexed:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407690_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407691_|
                                'predicates)
                               |gxc[1]#_g407673_|
                               'predicates:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407692_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407693_|
                                'operations)
                               |gxc[1]#_g407673_|
                               'operations:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407677_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407694_|
                                'nominal-predicates)
                               |gxc[1]#_g407673_|
                               'nominal-predicates:
                               (list |gxc[1]#_g407674_| |gxc[1]#_g407692_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407695_|
                                'arithmetic)
                               |gxc[1]#_g407673_|
                               'arithmetic:
                               (list |gxc[1]#_g407696_|
                                     (list |gxc[1]#_g407697_|
                                           |gxc[1]#_g407698_|)))
                         (list (gx#datum->syntax |gxc[1]#_g407699_| 'entries)
                               |gxc[1]#_g407671_|
                               'entries:
                               (list |gxc[1]#_g407696_|
                                     (list |gxc[1]#_g407697_|
                                           |gxc[1]#_g407700_|)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g407701_|
                                'tuple-changed?)
                               |gxc[1]#_g407671_|
                               'tuple-changed?:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g407702_|
                                'traversals)
                               |gxc[1]#_g407671_|
                               'traversals:
                               '()))
                   |gxc[1]#_g407668_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'arithmetic
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'refinement
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'rewrite?
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'split
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'indexed
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407668_|)
       'nominal-predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#apply-lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407704_| 'stx)
                               |gxc[1]#_g407673_|
                               '#f
                               '())
                         (list |gxc[1]#_g407705_|
                               |gxc[1]#_g407673_|
                               'rules:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407677_|))
                         (list |gxc[1]#_g407707_|
                               |gxc[1]#_g407673_|
                               'rewrite?:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407680_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(effects required effects: ()))
                         (list |gxc[1]#_g407708_|
                               |gxc[1]#_g407673_|
                               'split:
                               (list |gxc[1]#_g407706_|
                                     (list |gxc[1]#_g407683_|
                                           (list |gxc[1]#_g407684_|
                                                 (list |gxc[1]#_g407685_|
                                                       |gxc[1]#_g407686_|))
                                           (list |gxc[1]#_g407687_|
                                                 |gxc[1]#_g407688_|
                                                 |gxc[1]#_g407688_|))))
                         (list |gxc[1]#_g407709_|
                               |gxc[1]#_g407673_|
                               'indexed:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407690_|))
                         (list |gxc[1]#_g407710_|
                               |gxc[1]#_g407673_|
                               'refinement:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407675_|))
                         (list |gxc[1]#_g407711_|
                               |gxc[1]#_g407673_|
                               'projections:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407677_|))
                         (list |gxc[1]#_g407712_|
                               |gxc[1]#_g407673_|
                               'arithmetic:
                               (list |gxc[1]#_g407706_|
                                     (list |gxc[1]#_g407697_|
                                           |gxc[1]#_g407698_|)))
                         (list |gxc[1]#_g407713_|
                               |gxc[1]#_g407673_|
                               'predicates:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407692_|))
                         (list |gxc[1]#_g407714_|
                               |gxc[1]#_g407673_|
                               'operations:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407677_|))
                         (list |gxc[1]#_g407715_|
                               |gxc[1]#_g407673_|
                               'nominal-predicates:
                               (list |gxc[1]#_g407706_| |gxc[1]#_g407692_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407716_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-references
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407719_| 'entries)
                               |gxc[1]#_g407673_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g407720_| 'join)
                               |gxc[1]#_g407673_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g407717_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407717_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-paths
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407723_| 'entries)
                               |gxc[1]#_g407673_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g407724_| 'join)
                               |gxc[1]#_g407673_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure)))
                         (list (gx#datum->syntax |gxc[1]#_g407725_| 'context)
                               |gxc[1]#_g407671_|
                               'context:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407726_| 'refs)
                               |gxc[1]#_g407671_|
                               'refs:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407727_| 'bound)
                               |gxc[1]#_g407671_|
                               'bound:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g407728_| 'facts)
                               |gxc[1]#_g407671_|
                               'facts:
                               '()))
                   |gxc[1]#_g407721_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407721_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407729_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407729_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407729_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407729_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407729_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407731_| 'calls)
                               |gxc[1]#_g407673_|
                               'calls:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g407729_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407729_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#find-local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407733_| 'stx)
                               |gxc[1]#_g407673_|
                               '#f
                               '())
                         (list |gxc[1]#_g407734_|
                               |gxc[1]#_g407673_|
                               'calls:
                               (list |gxc[1]#_g407735_| |gxc[1]#_g407700_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407736_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-repeating-scan
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407738_| 'stx)
                               |gxc[1]#_g407673_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407739_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-unproved-store
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407741_| 'stx)
                               |gxc[1]#_g407673_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407742_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407742_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407742_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407742_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g407742_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#apply-union-result-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g407744_| 'stx)
                               |gxc[1]#_g407673_|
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
