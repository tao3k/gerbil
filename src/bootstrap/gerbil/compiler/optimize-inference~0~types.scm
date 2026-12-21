(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g408661_|
    (##structure
     gx#syntax-quote::t
     '::lower-proofs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408662_|
    (gx#core-deserialize-mark
     '(0
       ($%tuple-changed?405190 . _%$%tuple-changed?405190405222%_)
       (split . _%split404775%_)
       ($obj . _%$obj404548%_)
       ($%rewrite?405181 . _%$%rewrite?405181405204%_)
       ($%rules405180 . _%$%rules405180405202%_)
       (refinement . _%refinement404997%_)
       ($%split405378 . _%$%split405378405403%_)
       ($%split405183 . _%$%split405183405208%_)
       ($%indexed405379 . _%$%indexed405379405405%_)
       ($%operations405381 . _%$%operations405381405409%_)
       ($%predicates405380 . _%$%predicates405380405407%_)
       (rules . _%rules404889%_)
       (entries . _%entries405054%_)
       (rewrite? . _%rewrite?404832%_)
       ($%operations405186 . _%$%operations405186405214%_)
       (effects . _%effects405238%_)
       ($%refinement405373 . _%$%refinement405373405393%_)
       (nominal-predicates . _%nominal-predicates404550%_)
       ($%arithmetic405383 . _%$%arithmetic405383405413%_)
       ($%rewrite?405376 . _%$%rewrite?405376405399%_)
       ($%tuple-changed?405385 . _%$%tuple-changed?405385405417%_)
       ($%effects405377 . _%$%effects405377405401%_)
       ($%indexed405184 . _%$%indexed405184405210%_)
       ($%traversals405386 . _%$%traversals405386405419%_)
       ($%traversals405191 . _%$%traversals405191405224%_)
       ($%projections405374 . _%$%projections405374405395%_)
       (indexed . _%indexed404718%_)
       ($%nominal-predicates405382 . _%$%nominal-predicates405382405411%_)
       (traversals . _%traversals405258%_)
       ($%effects405182 . _%$%effects405182405206%_)
       ($%nominal-predicates405187 . _%$%nominal-predicates405187405216%_)
       ($%entries405189 . _%$%entries405189405220%_)
       ($%entries405384 . _%$%entries405384405415%_)
       ($%arithmetic405188 . _%$%arithmetic405188405218%_)
       (operations . _%operations404607%_)
       ($%facts405372 . _%$%facts405372405391%_)
       ($%refinement405178 . _%$%refinement405178405198%_)
       (arithmetic . _%arithmetic405116%_)
       ($%rules405375 . _%$%rules405375405397%_)
       (projections . _%projections404943%_)
       ($%predicates405185 . _%$%predicates405185405212%_)
       (tuple-changed? . _%tuple-changed?405255%_)
       ($%facts405177 . _%$%facts405177405196%_)
       ($%projections405179 . _%$%projections405179405200%_)
       (predicates . _%predicates404661%_)
       (facts . _%facts405227%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g408663_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408664_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408665_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408666_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408667_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408668_|
    (##structure
     gx#syntax-quote::t
     '::refine-type-info
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408669_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408670_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408671_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408672_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408673_|
    (##structure
     gx#syntax-quote::t
     ':boolean
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408674_|
    (##structure
     gx#syntax-quote::t
     'effects
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408675_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408676_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408677_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408678_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408679_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408680_|
    (##structure
     gx#syntax-quote::t
     'Values
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408681_|
    (##structure
     gx#syntax-quote::t
     'ProofPath
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408682_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408683_|
    (##structure
     gx#syntax-quote::t
     'indexed-operations
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408684_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408685_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g408686_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408687_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408688_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408689_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408690_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408691_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408692_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408693_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408694_|
    (##structure
     gx#syntax-quote::t
     'tuple-changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408695_|
    (##structure
     gx#syntax-quote::t
     'traversals
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408662_|)
     #f))
  (define |gxc[1]#_g408696_|
    (gx#core-deserialize-mark
     '(0 (self . _%self404529%_) (stx . _%stx404170%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g408697_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408696_|)
     #f))
  (define |gxc[1]#_g408698_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408699_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408696_|)
     #f))
  (define |gxc[1]#_g408700_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408701_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408702_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408703_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408704_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408705_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408706_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408707_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408708_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408709_|
    (##structure
     gx#syntax-quote::t
     'local-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408710_|
    (##structure
     gx#syntax-quote::t
     '::local-references
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408711_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj403528%_)
       (join . _%join403530%_)
       (entries . _%entries403587%_)
       ($%join403641 . _%$%join403641403648%_)
       ($%entries403640 . _%$%entries403640403646%_)
       ($%join403696 . _%$%join403696403703%_)
       ($%entries403695 . _%$%entries403695403701%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g408712_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408711_|)
     #f))
  (define |gxc[1]#_g408713_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408711_|)
     #f))
  (define |gxc[1]#_g408714_|
    (##structure
     gx#syntax-quote::t
     '::local-paths
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408715_|
    (gx#core-deserialize-mark
     '(0
       ($%entries403236 . _%$%entries403236403246%_)
       ($obj . _%$obj403124%_)
       (join . _%join403126%_)
       ($%refs403239 . _%$%refs403239403252%_)
       (entries . _%entries403183%_)
       ($%facts403241 . _%$%facts403241403256%_)
       ($%join403320 . _%$%join403320403331%_)
       ($%context403321 . _%$%context403321403333%_)
       ($%context403238 . _%$%context403238403250%_)
       (bound . _%bound403269%_)
       (refs . _%refs403266%_)
       ($%entries403319 . _%$%entries403319403329%_)
       ($%bound403240 . _%$%bound403240403254%_)
       ($%bound403323 . _%$%bound403323403337%_)
       ($%facts403324 . _%$%facts403324403339%_)
       ($%join403237 . _%$%join403237403248%_)
       ($%refs403322 . _%$%refs403322403335%_)
       (context . _%context403263%_)
       (facts . _%facts403272%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g408716_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408715_|)
     #f))
  (define |gxc[1]#_g408717_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408715_|)
     #f))
  (define |gxc[1]#_g408718_|
    (##structure
     gx#syntax-quote::t
     'context
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408715_|)
     #f))
  (define |gxc[1]#_g408719_|
    (##structure
     gx#syntax-quote::t
     'refs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408715_|)
     #f))
  (define |gxc[1]#_g408720_|
    (##structure
     gx#syntax-quote::t
     'bound
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408715_|)
     #f))
  (define |gxc[1]#_g408721_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408715_|)
     #f))
  (define |gxc[1]#_g408722_|
    (##structure
     gx#syntax-quote::t
     '::local-index
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408723_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj401923%_)
       ($%calls402021 . _%$%calls402021402026%_)
       ($%calls401978 . _%$%calls401978401983%_)
       (calls . _%calls401925%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g408724_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408723_|)
     #f))
  (define |gxc[1]#_g408725_|
    (gx#core-deserialize-mark
     '(0 (self . _%self401904%_) (stx . _%stx401825%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g408726_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408725_|)
     #f))
  (define |gxc[1]#_g408727_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408728_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408725_|)
     #f))
  (define |gxc[1]#_g408729_|
    (##structure
     gx#syntax-quote::t
     '::repeating-scan
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408730_|
    (gx#core-deserialize-mark
     '(0 (self . _%self398328%_) (stx . _%stx398321%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g408731_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408730_|)
     #f))
  (define |gxc[1]#_g408732_|
    (##structure
     gx#syntax-quote::t
     '::unproved-store
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408733_|
    (gx#core-deserialize-mark
     '(0 (self . _%self395919%_) (stx . _%stx395910%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g408734_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408733_|)
     #f))
  (define |gxc[1]#_g408735_|
    (##structure
     gx#syntax-quote::t
     '::union-result-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g408736_|
    (gx#core-deserialize-mark
     '(0 (self . _%self395104%_) (stx . _%stx395099%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g408737_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g408736_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408663_| 'facts)
                               |gxc[1]#_g408664_|
                               'facts:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g408665_|
                                'refinement)
                               |gxc[1]#_g408666_|
                               'refinement:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408668_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g408669_|
                                'projections)
                               |gxc[1]#_g408666_|
                               'projections:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408670_|))
                         (list (gx#datum->syntax |gxc[1]#_g408671_| 'rules)
                               |gxc[1]#_g408666_|
                               'rules:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408670_|))
                         (list (gx#datum->syntax |gxc[1]#_g408672_| 'rewrite?)
                               |gxc[1]#_g408666_|
                               'rewrite?:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408673_|))
                         (list (gx#datum->syntax |gxc[1]#_g408674_| 'effects)
                               |gxc[1]#_g408664_|
                               'effects:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g408675_| 'split)
                               |gxc[1]#_g408666_|
                               'split:
                               (list |gxc[1]#_g408667_|
                                     (list |gxc[1]#_g408676_|
                                           (list |gxc[1]#_g408677_|
                                                 (list |gxc[1]#_g408678_|
                                                       |gxc[1]#_g408679_|))
                                           (list |gxc[1]#_g408680_|
                                                 |gxc[1]#_g408681_|
                                                 |gxc[1]#_g408681_|))))
                         (list (gx#datum->syntax |gxc[1]#_g408682_| 'indexed)
                               |gxc[1]#_g408666_|
                               'indexed:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408683_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g408684_|
                                'predicates)
                               |gxc[1]#_g408666_|
                               'predicates:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408685_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g408686_|
                                'operations)
                               |gxc[1]#_g408666_|
                               'operations:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408670_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g408687_|
                                'nominal-predicates)
                               |gxc[1]#_g408666_|
                               'nominal-predicates:
                               (list |gxc[1]#_g408667_| |gxc[1]#_g408685_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g408688_|
                                'arithmetic)
                               |gxc[1]#_g408666_|
                               'arithmetic:
                               (list |gxc[1]#_g408689_|
                                     (list |gxc[1]#_g408690_|
                                           |gxc[1]#_g408691_|)))
                         (list (gx#datum->syntax |gxc[1]#_g408692_| 'entries)
                               |gxc[1]#_g408664_|
                               'entries:
                               (list |gxc[1]#_g408689_|
                                     (list |gxc[1]#_g408690_|
                                           |gxc[1]#_g408693_|)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g408694_|
                                'tuple-changed?)
                               |gxc[1]#_g408664_|
                               'tuple-changed?:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g408695_|
                                'traversals)
                               |gxc[1]#_g408664_|
                               'traversals:
                               '()))
                   |gxc[1]#_g408661_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'arithmetic
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'refinement
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'rewrite?
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'split
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'indexed
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408661_|)
       'nominal-predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#apply-lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408697_| 'stx)
                               |gxc[1]#_g408666_|
                               '#f
                               '())
                         (list |gxc[1]#_g408698_|
                               |gxc[1]#_g408666_|
                               'rules:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408670_|))
                         (list |gxc[1]#_g408700_|
                               |gxc[1]#_g408666_|
                               'rewrite?:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408673_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(effects required effects: ()))
                         (list |gxc[1]#_g408701_|
                               |gxc[1]#_g408666_|
                               'split:
                               (list |gxc[1]#_g408699_|
                                     (list |gxc[1]#_g408676_|
                                           (list |gxc[1]#_g408677_|
                                                 (list |gxc[1]#_g408678_|
                                                       |gxc[1]#_g408679_|))
                                           (list |gxc[1]#_g408680_|
                                                 |gxc[1]#_g408681_|
                                                 |gxc[1]#_g408681_|))))
                         (list |gxc[1]#_g408702_|
                               |gxc[1]#_g408666_|
                               'indexed:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408683_|))
                         (list |gxc[1]#_g408703_|
                               |gxc[1]#_g408666_|
                               'refinement:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408668_|))
                         (list |gxc[1]#_g408704_|
                               |gxc[1]#_g408666_|
                               'projections:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408670_|))
                         (list |gxc[1]#_g408705_|
                               |gxc[1]#_g408666_|
                               'arithmetic:
                               (list |gxc[1]#_g408699_|
                                     (list |gxc[1]#_g408690_|
                                           |gxc[1]#_g408691_|)))
                         (list |gxc[1]#_g408706_|
                               |gxc[1]#_g408666_|
                               'predicates:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408685_|))
                         (list |gxc[1]#_g408707_|
                               |gxc[1]#_g408666_|
                               'operations:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408670_|))
                         (list |gxc[1]#_g408708_|
                               |gxc[1]#_g408666_|
                               'nominal-predicates:
                               (list |gxc[1]#_g408699_| |gxc[1]#_g408685_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408709_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-references
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408712_| 'entries)
                               |gxc[1]#_g408666_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g408713_| 'join)
                               |gxc[1]#_g408666_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g408710_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408710_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-paths
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408716_| 'entries)
                               |gxc[1]#_g408666_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g408717_| 'join)
                               |gxc[1]#_g408666_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure)))
                         (list (gx#datum->syntax |gxc[1]#_g408718_| 'context)
                               |gxc[1]#_g408664_|
                               'context:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g408719_| 'refs)
                               |gxc[1]#_g408664_|
                               'refs:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g408720_| 'bound)
                               |gxc[1]#_g408664_|
                               'bound:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g408721_| 'facts)
                               |gxc[1]#_g408664_|
                               'facts:
                               '()))
                   |gxc[1]#_g408714_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408714_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408722_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408722_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408722_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408722_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408722_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408724_| 'calls)
                               |gxc[1]#_g408666_|
                               'calls:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g408722_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408722_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#find-local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408726_| 'stx)
                               |gxc[1]#_g408666_|
                               '#f
                               '())
                         (list |gxc[1]#_g408727_|
                               |gxc[1]#_g408666_|
                               'calls:
                               (list |gxc[1]#_g408728_| |gxc[1]#_g408693_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408729_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-repeating-scan
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408731_| 'stx)
                               |gxc[1]#_g408666_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408732_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-unproved-store
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408734_| 'stx)
                               |gxc[1]#_g408666_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408735_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408735_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408735_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408735_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g408735_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#apply-union-result-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g408737_| 'stx)
                               |gxc[1]#_g408666_|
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
