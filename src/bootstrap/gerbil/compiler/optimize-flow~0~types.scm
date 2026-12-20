(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g304265_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304266_|
    (gx#core-deserialize-mark
     '(0
       (blocks . _%blocks303854%_)
       (entry . _%entry303913%_)
       ($obj . _%$obj303852%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304267_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304266_|)
     #f))
  (define |gxc[1]#_g304268_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304269_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304266_|)
     #f))
  (define |gxc[1]#_g304270_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304271_|
    (gx#core-deserialize-mark
     '(0
       (id . _%id303742%_)
       (exit . _%exit303801%_)
       (source . _%source303803%_)
       (expression . _%expression303799%_)
       ($obj . _%$obj303740%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304272_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304271_|)
     #f))
  (define |gxc[1]#_g304273_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304271_|)
     #f))
  (define |gxc[1]#_g304274_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304271_|)
     #f))
  (define |gxc[1]#_g304275_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304271_|)
     #f))
  (define |gxc[1]#_g304276_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304277_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304278_|
    (gx#core-deserialize-mark
     '(0 (target . _%target303636%_) ($obj . _%$obj303634%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304279_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304278_|)
     #f))
  (define |gxc[1]#_g304280_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304281_|
    (gx#core-deserialize-mark
     '(0
       (test . _%test303559%_)
       (consequent . _%consequent303503%_)
       (join . _%join303384%_)
       ($obj . _%$obj303382%_)
       (alternate . _%alternate303446%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304282_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304281_|)
     #f))
  (define |gxc[1]#_g304283_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304281_|)
     #f))
  (define |gxc[1]#_g304284_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304281_|)
     #f))
  (define |gxc[1]#_g304285_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304281_|)
     #f))
  (define |gxc[1]#_g304286_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304281_|)
     #f))
  (define |gxc[1]#_g304287_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304281_|)
     #f))
  (define |gxc[1]#_g304288_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304289_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304290_|
    (gx#core-deserialize-mark
     '(0 (resume . _%resume303271%_) ($obj . _%$obj303269%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304291_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304290_|)
     #f))
  (define |gxc[1]#_g304292_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304290_|)
     #f))
  (define |gxc[1]#_g304293_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304290_|)
     #f))
  (define |gxc[1]#_g304294_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304295_|
    (gx#core-deserialize-mark
     '(0 (id . _%id301205%_) ($obj . _%$obj301203%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304296_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304295_|)
     #f))
  (define |gxc[1]#_g304297_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304298_|
    (gx#core-deserialize-mark
     '(0 (id . _%id301034%_) (block . _%block301091%_) ($obj . _%$obj301032%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304299_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304298_|)
     #f))
  (define |gxc[1]#_g304300_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304298_|)
     #f))
  (define |gxc[1]#_g304301_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304302_|
    (gx#core-deserialize-mark
     '(0
       (id . _%id300791%_)
       (inputs . _%inputs300848%_)
       (branch . _%branch300907%_)
       ($obj . _%$obj300789%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304303_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304302_|)
     #f))
  (define |gxc[1]#_g304304_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304302_|)
     #f))
  (define |gxc[1]#_g304305_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304302_|)
     #f))
  (define |gxc[1]#_g304306_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304307_|
    (gx#core-deserialize-mark
     '(0
       (arm . _%arm300677%_)
       (value . _%value300620%_)
       ($obj . _%$obj300618%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304308_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304307_|)
     #f))
  (define |gxc[1]#_g304309_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304307_|)
     #f))
  (define |gxc[1]#_g304310_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304311_|
    (gx#core-deserialize-mark
     '(0
       (value . _%value300506%_)
       (target . _%target300449%_)
       ($obj . _%$obj300447%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304312_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304311_|)
     #f))
  (define |gxc[1]#_g304313_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304311_|)
     #f))
  (define |gxc[1]#_g304314_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304315_|
    (gx#core-deserialize-mark
     '(0
       (discards . _%discards300186%_)
       (graph . _%graph300304%_)
       (result . _%result300124%_)
       ($obj . _%$obj300122%_)
       (definitions . _%definitions300245%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304316_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304315_|)
     #f))
  (define |gxc[1]#_g304317_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304315_|)
     #f))
  (define |gxc[1]#_g304318_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304315_|)
     #f))
  (define |gxc[1]#_g304319_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304315_|)
     #f))
  (define |gxc[1]#_g304320_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304315_|)
     #f))
  (define |gxc[1]#_g304321_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304315_|)
     #f))
  (define |gxc[1]#_g304322_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304323_|
    (gx#core-deserialize-mark
     '(0
       (exits . _%exits296800%_)
       (entries . _%entries296854%_)
       (normal . _%normal296736%_)
       ($obj . _%$obj296734%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304324_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304323_|)
     #f))
  (define |gxc[1]#_g304325_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304323_|)
     #f))
  (define |gxc[1]#_g304326_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304323_|)
     #f))
  (define |gxc[1]#_g304327_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304323_|)
     #f))
  (define |gxc[1]#_g304328_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304323_|)
     #f))
  (define |gxc[1]#_g304329_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304330_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304331_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304267_| 'entry)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304269_| 'blocks)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g304265_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'entry
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304265_|)
       'blocks
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-block?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304272_| 'id)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g304273_|
                                'expression)
                               |gxc[1]#_g304268_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g304274_| 'exit)
                               |gxc[1]#_g304268_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g304275_| 'source)
                               |gxc[1]#_g304268_|
                               '#f
                               '()))
                   |gxc[1]#_g304270_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304270_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-return?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304276_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304277_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304277_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304277_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304277_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304277_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-next
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304279_| 'target)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g304277_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304277_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-branch
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304282_| 'test)
                               |gxc[1]#_g304268_|
                               '#f
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g304283_|
                                'consequent)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304284_| 'alternate)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304285_| 'join)
                               |gxc[1]#_g304268_|
                               '#f
                               (list |gxc[1]#_g304286_|
                                     (list |gxc[1]#_g304287_|
                                           |gxc[1]#_g304288_|))))
                   |gxc[1]#_g304280_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'consequent
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'alternate
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304280_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304289_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304289_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304289_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304289_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304289_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-abort
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304291_| 'resume)
                               |gxc[1]#_g304268_|
                               '#f
                               (list |gxc[1]#_g304292_|
                                     (list |gxc[1]#_g304293_|
                                           |gxc[1]#_g304288_|))))
                   |gxc[1]#_g304289_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304289_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304294_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304294_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304294_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304294_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304294_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304296_| 'id)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g304294_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304294_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-bundle
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304299_| 'id)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304300_| 'block)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g304297_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'block
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304297_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-join
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304303_| 'id)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304304_| 'branch)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304305_| 'inputs)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g304301_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'branch
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'inputs
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304301_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-input
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304308_| 'arm)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304309_| 'value)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g304306_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304306_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-discard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304312_| 'value)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g304313_| 'target)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g304310_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304310_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304316_| 'graph)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: flow-graph)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g304317_|
                                'definitions)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g304318_| 'discards)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g304319_| 'result)
                               |gxc[1]#_g304268_|
                               '#f
                               (list |gxc[1]#_g304320_|
                                     (list |gxc[1]#_g304321_|
                                           |gxc[1]#_g304288_|))))
                   |gxc[1]#_g304314_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'graph
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'definitions
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
       'discards
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304314_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-analysis
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g304324_| 'entries)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g304325_| 'exits)
                               |gxc[1]#_g304268_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g304326_| 'normal)
                               |gxc[1]#_g304268_|
                               '#f
                               (list |gxc[1]#_g304327_|
                                     (list |gxc[1]#_g304328_|
                                           |gxc[1]#_g304329_|))))
                   |gxc[1]#_g304322_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
       'exits
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304322_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304330_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#::flow-values-roundtrip?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g304331_|)
       '#f
       '#f
       '#f))))
