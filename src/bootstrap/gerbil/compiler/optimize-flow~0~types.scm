(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g305052_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305053_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj304639%_)
       (entry . _%entry304700%_)
       (blocks . _%blocks304641%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305054_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305053_|)
     #f))
  (define |gxc[1]#_g305055_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305056_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305053_|)
     #f))
  (define |gxc[1]#_g305057_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305058_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj304527%_)
       (exit . _%exit304588%_)
       (id . _%id304529%_)
       (source . _%source304590%_)
       (expression . _%expression304586%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305059_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305058_|)
     #f))
  (define |gxc[1]#_g305060_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305058_|)
     #f))
  (define |gxc[1]#_g305061_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305058_|)
     #f))
  (define |gxc[1]#_g305062_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305058_|)
     #f))
  (define |gxc[1]#_g305063_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305064_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305065_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj304421%_) (target . _%target304423%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305066_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305065_|)
     #f))
  (define |gxc[1]#_g305067_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305068_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj304169%_)
       (join . _%join304171%_)
       (consequent . _%consequent304290%_)
       (alternate . _%alternate304233%_)
       (test . _%test304346%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305069_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305068_|)
     #f))
  (define |gxc[1]#_g305070_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305068_|)
     #f))
  (define |gxc[1]#_g305071_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305068_|)
     #f))
  (define |gxc[1]#_g305072_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305068_|)
     #f))
  (define |gxc[1]#_g305073_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305068_|)
     #f))
  (define |gxc[1]#_g305074_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305068_|)
     #f))
  (define |gxc[1]#_g305075_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305076_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305077_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj304056%_) (resume . _%resume304058%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305078_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305077_|)
     #f))
  (define |gxc[1]#_g305079_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305077_|)
     #f))
  (define |gxc[1]#_g305080_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305077_|)
     #f))
  (define |gxc[1]#_g305081_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305082_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj301990%_) (id . _%id301992%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305083_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305082_|)
     #f))
  (define |gxc[1]#_g305084_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305085_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj301819%_) (block . _%block301878%_) (id . _%id301821%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305086_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305085_|)
     #f))
  (define |gxc[1]#_g305087_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305085_|)
     #f))
  (define |gxc[1]#_g305088_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305089_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj301576%_)
       (id . _%id301578%_)
       (branch . _%branch301694%_)
       (inputs . _%inputs301635%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305090_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305089_|)
     #f))
  (define |gxc[1]#_g305091_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305089_|)
     #f))
  (define |gxc[1]#_g305092_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305089_|)
     #f))
  (define |gxc[1]#_g305093_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305094_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj301405%_)
       (arm . _%arm301464%_)
       (value . _%value301407%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305095_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305094_|)
     #f))
  (define |gxc[1]#_g305096_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305094_|)
     #f))
  (define |gxc[1]#_g305097_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305098_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj301234%_)
       (value . _%value301293%_)
       (target . _%target301236%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305099_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305098_|)
     #f))
  (define |gxc[1]#_g305100_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305098_|)
     #f))
  (define |gxc[1]#_g305101_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305102_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj300909%_)
       (discards . _%discards300973%_)
       (graph . _%graph301091%_)
       (definitions . _%definitions301032%_)
       (result . _%result300911%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305103_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305102_|)
     #f))
  (define |gxc[1]#_g305104_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305102_|)
     #f))
  (define |gxc[1]#_g305105_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305102_|)
     #f))
  (define |gxc[1]#_g305106_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305102_|)
     #f))
  (define |gxc[1]#_g305107_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305102_|)
     #f))
  (define |gxc[1]#_g305108_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305102_|)
     #f))
  (define |gxc[1]#_g305109_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305110_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj297521%_)
       (entries . _%entries297641%_)
       (normal . _%normal297523%_)
       (exits . _%exits297587%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305111_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305110_|)
     #f))
  (define |gxc[1]#_g305112_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305110_|)
     #f))
  (define |gxc[1]#_g305113_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305110_|)
     #f))
  (define |gxc[1]#_g305114_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305110_|)
     #f))
  (define |gxc[1]#_g305115_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305110_|)
     #f))
  (define |gxc[1]#_g305116_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305117_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305118_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-flow~0~types#flow-graph?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305054_| 'entry)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305056_| 'blocks)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g305052_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'entry
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305052_|)
       'blocks
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-block?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305059_| 'id)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g305060_|
                                'expression)
                               |gxc[1]#_g305055_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g305061_| 'exit)
                               |gxc[1]#_g305055_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g305062_| 'source)
                               |gxc[1]#_g305055_|
                               '#f
                               '()))
                   |gxc[1]#_g305057_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305057_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-return?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305063_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305064_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305064_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305064_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305064_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305064_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-next
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305066_| 'target)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g305064_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305064_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-branch
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305069_| 'test)
                               |gxc[1]#_g305055_|
                               '#f
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g305070_|
                                'consequent)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305071_| 'alternate)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305072_| 'join)
                               |gxc[1]#_g305055_|
                               '#f
                               (list |gxc[1]#_g305073_|
                                     (list |gxc[1]#_g305074_|
                                           |gxc[1]#_g305075_|))))
                   |gxc[1]#_g305067_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'consequent
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'alternate
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305067_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305076_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305076_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305076_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305076_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305076_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-abort
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305078_| 'resume)
                               |gxc[1]#_g305055_|
                               '#f
                               (list |gxc[1]#_g305079_|
                                     (list |gxc[1]#_g305080_|
                                           |gxc[1]#_g305075_|))))
                   |gxc[1]#_g305076_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305076_|)
       'resume
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#lower-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) flow-graph))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-normal-successors
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((block required #f (: flow-block))) List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#verify-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305081_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305081_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305081_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305081_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305081_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305083_| 'id)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g305081_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305081_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-bundle
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305086_| 'id)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305087_| 'block)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g305084_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'block
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305084_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-join
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305090_| 'id)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305091_| 'branch)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305092_| 'inputs)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g305088_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'branch
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'inputs
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305088_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-input
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305095_| 'arm)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305096_| 'value)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g305093_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305093_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-discard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305099_| 'value)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g305100_| 'target)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g305097_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305097_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305103_| 'graph)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: flow-graph)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g305104_|
                                'definitions)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g305105_| 'discards)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g305106_| 'result)
                               |gxc[1]#_g305055_|
                               '#f
                               (list |gxc[1]#_g305107_|
                                     (list |gxc[1]#_g305108_|
                                           |gxc[1]#_g305075_|))))
                   |gxc[1]#_g305101_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'graph
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'definitions
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'discards
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305101_|)
       'result
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#fold-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))
           (produce required #f (: :procedure))
           (merge required #f (: :procedure))
           (discard required #f (: :procedure)))
          (Maybe :fixnum)))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-inputs
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((K-arm required #f (: :fixnum))
           (K required #f (:? :fixnum))
           (E-arm required #f (: :fixnum))
           (E required #f (:? :fixnum)))
          List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-pairs
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((inputs required #f (: List))) List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) flow-values))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#lower-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) flow-values))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#verify-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((view required #f (: flow-values))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-values->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((view required #f (: flow-values))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-analysis
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g305111_| 'entries)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g305112_| 'exits)
                               |gxc[1]#_g305055_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g305113_| 'normal)
                               |gxc[1]#_g305055_|
                               '#f
                               (list |gxc[1]#_g305114_|
                                     (list |gxc[1]#_g305115_|
                                           |gxc[1]#_g305116_|))))
                   |gxc[1]#_g305109_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'exits
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305109_|)
       'normal
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#analyze-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))
           (incoming required #f (:? List))
           (transfer required #f (: :procedure))
           (split required #f (: :procedure))
           (join required #f (: :procedure))
           (visit optional #f ()))
          flow-analysis))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#::flow-roundtrip?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305117_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#::flow-values-roundtrip?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g305118_|)
       '#f
       '#f
       '#f))))
