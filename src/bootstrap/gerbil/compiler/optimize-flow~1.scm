(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g305119_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305120_|
    (##structure
     gx#syntax-quote::t
     'flow-graph::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305121_|
    (##structure
     gx#syntax-quote::t
     'make-flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305122_|
    (##structure
     gx#syntax-quote::t
     'flow-graph?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305123_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305124_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305125_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305126_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305127_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305128_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305129_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305130_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305131_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305132_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305133_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305136_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj304639%_)
       (entry . _%entry304700%_)
       (blocks . _%blocks304641%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305137_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305136_|)
     #f))
  (define |gxc[1]#_g305139_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305136_|)
     #f))
  (define |gxc[1]#_g305144_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305136_|)
     #f))
  (define |gxc[1]#_g305146_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305136_|)
     #f))
  (define |gxc[1]#_g305156_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305157_|
    (##structure
     gx#syntax-quote::t
     'flow-block::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305158_|
    (##structure
     gx#syntax-quote::t
     'make-flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305159_|
    (##structure
     gx#syntax-quote::t
     'flow-block?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305160_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305161_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305162_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305163_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305164_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305165_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305166_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305167_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305168_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305169_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305170_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305171_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305172_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305173_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305174_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305175_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305178_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj304527%_)
       (exit . _%exit304588%_)
       (id . _%id304529%_)
       (source . _%source304590%_)
       (expression . _%expression304586%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305179_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305178_|)
     #f))
  (define |gxc[1]#_g305181_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305178_|)
     #f))
  (define |gxc[1]#_g305183_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305178_|)
     #f))
  (define |gxc[1]#_g305185_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305178_|)
     #f))
  (define |gxc[1]#_g305190_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305178_|)
     #f))
  (define |gxc[1]#_g305192_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305178_|)
     #f))
  (define |gxc[1]#_g305196_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305197_|
    (##structure
     gx#syntax-quote::t
     'flow-return::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305198_|
    (##structure
     gx#syntax-quote::t
     'make-flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305199_|
    (##structure
     gx#syntax-quote::t
     'flow-return?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305200_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305201_|
    (##structure
     gx#syntax-quote::t
     'flow-next::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305202_|
    (##structure
     gx#syntax-quote::t
     'make-flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305203_|
    (##structure
     gx#syntax-quote::t
     'flow-next?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305204_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305205_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305206_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305207_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305210_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj304421%_) (target . _%target304423%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305211_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305210_|)
     #f))
  (define |gxc[1]#_g305216_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305210_|)
     #f))
  (define |gxc[1]#_g305218_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305210_|)
     #f))
  (define |gxc[1]#_g305222_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305223_|
    (##structure
     gx#syntax-quote::t
     'flow-branch::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305224_|
    (##structure
     gx#syntax-quote::t
     'make-flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305225_|
    (##structure
     gx#syntax-quote::t
     'flow-branch?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305226_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305227_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305228_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305229_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305230_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305231_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305232_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305233_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305234_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305235_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305236_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305237_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305238_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305239_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305240_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305241_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305242_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj304169%_)
       (join . _%join304171%_)
       (consequent . _%consequent304290%_)
       (alternate . _%alternate304233%_)
       (test . _%test304346%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305243_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305242_|)
     #f))
  (define |gxc[1]#_g305244_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305242_|)
     #f))
  (define |gxc[1]#_g305247_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305242_|)
     #f))
  (define |gxc[1]#_g305249_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305242_|)
     #f))
  (define |gxc[1]#_g305251_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305242_|)
     #f))
  (define |gxc[1]#_g305253_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305242_|)
     #f))
  (define |gxc[1]#_g305260_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305242_|)
     #f))
  (define |gxc[1]#_g305279_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305280_|
    (##structure
     gx#syntax-quote::t
     'flow-abort::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305281_|
    (##structure
     gx#syntax-quote::t
     'make-flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305282_|
    (##structure
     gx#syntax-quote::t
     'flow-abort?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305283_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305284_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305285_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305286_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-unchecked-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305287_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj304056%_) (resume . _%resume304058%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305288_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305287_|)
     #f))
  (define |gxc[1]#_g305289_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305287_|)
     #f))
  (define |gxc[1]#_g305292_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305287_|)
     #f))
  (define |gxc[1]#_g305299_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305287_|)
     #f))
  (define |gxc[1]#_g305315_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305316_|
    (##structure
     gx#syntax-quote::t
     'flow-value::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305317_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305318_|
    (##structure
     gx#syntax-quote::t
     'flow-value?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305319_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305320_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305321_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305322_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305325_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj301990%_) (id . _%id301992%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305326_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305325_|)
     #f))
  (define |gxc[1]#_g305331_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305325_|)
     #f))
  (define |gxc[1]#_g305333_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305325_|)
     #f))
  (define |gxc[1]#_g305337_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305338_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305339_|
    (##structure
     gx#syntax-quote::t
     'make-flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305340_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305341_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305342_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305343_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305344_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305345_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305346_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305347_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305348_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305351_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj301819%_) (block . _%block301878%_) (id . _%id301821%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305352_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305351_|)
     #f))
  (define |gxc[1]#_g305354_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305351_|)
     #f))
  (define |gxc[1]#_g305359_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305351_|)
     #f))
  (define |gxc[1]#_g305361_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305351_|)
     #f))
  (define |gxc[1]#_g305371_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305372_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305373_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305374_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305375_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305376_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305377_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305378_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305379_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305380_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305381_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305382_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305383_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305384_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305385_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305386_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305389_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj301576%_)
       (id . _%id301578%_)
       (branch . _%branch301694%_)
       (inputs . _%inputs301635%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305390_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305389_|)
     #f))
  (define |gxc[1]#_g305392_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305389_|)
     #f))
  (define |gxc[1]#_g305394_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305389_|)
     #f))
  (define |gxc[1]#_g305399_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305389_|)
     #f))
  (define |gxc[1]#_g305401_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305389_|)
     #f))
  (define |gxc[1]#_g305417_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305418_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305419_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305420_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305421_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305422_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305423_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305424_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305425_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305426_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305427_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305428_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305431_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj301405%_)
       (arm . _%arm301464%_)
       (value . _%value301407%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305432_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305431_|)
     #f))
  (define |gxc[1]#_g305434_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305431_|)
     #f))
  (define |gxc[1]#_g305439_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305431_|)
     #f))
  (define |gxc[1]#_g305441_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305431_|)
     #f))
  (define |gxc[1]#_g305451_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305452_|
    (##structure
     gx#syntax-quote::t
     'flow-discard::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305453_|
    (##structure
     gx#syntax-quote::t
     'make-flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305454_|
    (##structure
     gx#syntax-quote::t
     'flow-discard?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305455_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305456_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305457_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305458_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305459_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305460_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305461_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305462_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305465_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj301234%_)
       (value . _%value301293%_)
       (target . _%target301236%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305466_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305465_|)
     #f))
  (define |gxc[1]#_g305468_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305465_|)
     #f))
  (define |gxc[1]#_g305473_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305465_|)
     #f))
  (define |gxc[1]#_g305475_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305465_|)
     #f))
  (define |gxc[1]#_g305485_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305486_|
    (##structure
     gx#syntax-quote::t
     'flow-values::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305487_|
    (##structure
     gx#syntax-quote::t
     'make-flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305488_|
    (##structure
     gx#syntax-quote::t
     'flow-values?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305489_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305490_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305491_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305492_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305493_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305494_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305495_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305496_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305497_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305498_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305499_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305500_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305501_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305502_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305503_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305504_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305505_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj300909%_)
       (discards . _%discards300973%_)
       (graph . _%graph301091%_)
       (definitions . _%definitions301032%_)
       (result . _%result300911%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305506_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305505_|)
     #f))
  (define |gxc[1]#_g305507_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305505_|)
     #f))
  (define |gxc[1]#_g305510_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305505_|)
     #f))
  (define |gxc[1]#_g305512_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305505_|)
     #f))
  (define |gxc[1]#_g305514_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305505_|)
     #f))
  (define |gxc[1]#_g305516_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305505_|)
     #f))
  (define |gxc[1]#_g305523_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305505_|)
     #f))
  (define |gxc[1]#_g305566_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305567_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305568_|
    (##structure
     gx#syntax-quote::t
     'make-flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305569_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305570_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305571_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305572_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305573_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305574_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305575_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305576_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305577_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305578_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305579_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305580_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305581_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305582_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305583_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj297521%_)
       (entries . _%entries297641%_)
       (normal . _%normal297523%_)
       (exits . _%exits297587%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g305584_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305583_|)
     #f))
  (define |gxc[1]#_g305585_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305583_|)
     #f))
  (define |gxc[1]#_g305588_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305583_|)
     #f))
  (define |gxc[1]#_g305590_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305583_|)
     #f))
  (define |gxc[1]#_g305592_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305583_|)
     #f))
  (define |gxc[1]#_g305599_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g305583_|)
     #f))
  (define |gxc[1]#_g305621_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305622_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305623_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305624_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305625_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305626_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305627_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305628_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g305629_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#flow-graph|
      (let ((__obj304966
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304966 'gxc#flow-graph::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304966 'flow-graph '3 '#f '#f)
        (##unchecked-structure-set! __obj304966 |gxc[1]#_g305119_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304966 '(entry blocks) '7 '#f '#f)
        (##unchecked-structure-set! __obj304966 '(entry blocks) '9 '#f '#f)
        (##unchecked-structure-set! __obj304966 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304966 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304966 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304966 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304966 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304966 |gxc[1]#_g305120_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304966 |gxc[1]#_g305121_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304966 |gxc[1]#_g305122_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304966
         (cons (cons 'entry |gxc[1]#_g305123_|)
               (cons (cons 'blocks |gxc[1]#_g305124_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304966
         (cons (cons 'entry |gxc[1]#_g305125_|)
               (cons (cons 'blocks |gxc[1]#_g305126_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304966
         (cons (cons 'entry |gxc[1]#_g305127_|)
               (cons (cons 'blocks |gxc[1]#_g305128_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304966
         (cons (cons 'entry |gxc[1]#_g305129_|)
               (cons (cons 'blocks |gxc[1]#_g305130_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304966
         (cons (cons 'entry |gxc[1]#_g305131_|)
               (cons (cons 'blocks |gxc[1]#_g305132_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304966
         (cons (cons 'entry (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
               (cons (cons 'blocks
                           (list |gxc[1]#_g305133_| |gxc[1]#_g305132_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304966 '() '22 '#f '#f)
        __obj304966))
    (define |gxc[:0:]#@make-flow-graph|
      (let ((__tmp305141
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-graph)))
            (__tmp305140
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-graph)))
            (__tmp305134
             (cons (cons (let ((__tmp305135 |gxc[1]#_g305137_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305135 'entry '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp305138 |gxc[1]#_g305139_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305138
                                  'blocks
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305141
         __tmp305140
         __tmp305134)))
    (define |gxc[:0:]#@flow-graph-entry-set!|
      (let ((__tmp305149
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-entry-set!)))
            (__tmp305148
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-entry-set!)))
            (__tmp305142
             (cons (cons (let ((__tmp305143 |gxc[1]#_g305144_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305143 '$obj '#f '#f))
                         (cons (let ((__tmp305145 |gxc[1]#_g305146_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305145 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp305147 |gxc[1]#_g305137_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305147
                                  'entry
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305149
         __tmp305148
         __tmp305142)))
    (define |gxc[:0:]#@flow-graph-blocks-set!|
      (let ((__tmp305155
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-blocks-set!)))
            (__tmp305154
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-blocks-set!)))
            (__tmp305150
             (cons (cons (let ((__tmp305151 |gxc[1]#_g305144_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305151 '$obj '#f '#f))
                         (cons (let ((__tmp305152 |gxc[1]#_g305146_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305152 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp305153 |gxc[1]#_g305139_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305153
                                  'blocks
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305155
         __tmp305154
         __tmp305150)))
    (define |gxc[:0:]#flow-block|
      (let ((__obj304967
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304967 'gxc#flow-block::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304967 'flow-block '3 '#f '#f)
        (##unchecked-structure-set! __obj304967 |gxc[1]#_g305156_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304967
         '(id expression exit source)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304967
         '(id expression exit source)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304967 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304967 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304967 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304967 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304967 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304967 |gxc[1]#_g305157_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304967 |gxc[1]#_g305158_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304967 |gxc[1]#_g305159_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304967
         (cons (cons 'id |gxc[1]#_g305160_|)
               (cons (cons 'expression |gxc[1]#_g305161_|)
                     (cons (cons 'exit |gxc[1]#_g305162_|)
                           (cons (cons 'source |gxc[1]#_g305163_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304967
         (cons (cons 'id |gxc[1]#_g305164_|)
               (cons (cons 'expression |gxc[1]#_g305165_|)
                     (cons (cons 'exit |gxc[1]#_g305166_|)
                           (cons (cons 'source |gxc[1]#_g305167_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304967
         (cons (cons 'id |gxc[1]#_g305168_|)
               (cons (cons 'expression |gxc[1]#_g305169_|)
                     (cons (cons 'exit |gxc[1]#_g305170_|)
                           (cons (cons 'source |gxc[1]#_g305171_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304967
         (cons (cons 'id |gxc[1]#_g305172_|)
               (cons (cons 'expression |gxc[1]#_g305173_|)
                     (cons (cons 'exit |gxc[1]#_g305174_|)
                           (cons (cons 'source |gxc[1]#_g305175_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304967
         (cons (cons 'id |gxc[1]#_g305131_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304967
         (cons (cons 'id (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304967 '() '22 '#f '#f)
        __obj304967))
    (define |gxc[:0:]#@make-flow-block|
      (let ((__tmp305187
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-block)))
            (__tmp305186
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-block)))
            (__tmp305176
             (cons (cons (let ((__tmp305177 |gxc[1]#_g305179_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305177 'id '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (let ((__tmp305180 |gxc[1]#_g305181_|))
                           (declare (not safe))
                           (gx#datum->syntax__%
                            __tmp305180
                            'expression
                            '#f
                            '#f))
                         (cons (let ((__tmp305182 |gxc[1]#_g305183_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305182
                                  'exit
                                  '#f
                                  '#f))
                               (cons (let ((__tmp305184 |gxc[1]#_g305185_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305184
                                        'source
                                        '#f
                                        '#f))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305187
         __tmp305186
         __tmp305176)))
    (define |gxc[:0:]#@flow-block-id-set!|
      (let ((__tmp305195
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-id-set!)))
            (__tmp305194
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-block-unchecked-id-set!)))
            (__tmp305188
             (cons (cons (let ((__tmp305189 |gxc[1]#_g305190_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305189 '$obj '#f '#f))
                         (cons (let ((__tmp305191 |gxc[1]#_g305192_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305191 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-block))
                                     '())))
                   (cons (cons (let ((__tmp305193 |gxc[1]#_g305179_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305193 'id '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305195
         __tmp305194
         __tmp305188)))
    (define |gxc[:0:]#flow-return|
      (let ((__obj304968
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304968 'gxc#flow-return::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304968 'flow-return '3 '#f '#f)
        (##unchecked-structure-set! __obj304968 |gxc[1]#_g305196_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '9 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304968 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304968 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304968 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304968 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304968 |gxc[1]#_g305197_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304968 |gxc[1]#_g305198_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304968 |gxc[1]#_g305199_| '16 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj304968 '() '22 '#f '#f)
        __obj304968))
    (define |gxc[:0:]#flow-next|
      (let ((__obj304969
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304969 'gxc#flow-next::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304969 'flow-next '3 '#f '#f)
        (##unchecked-structure-set! __obj304969 |gxc[1]#_g305200_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304969 '(target) '7 '#f '#f)
        (##unchecked-structure-set! __obj304969 '(target) '9 '#f '#f)
        (##unchecked-structure-set! __obj304969 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304969 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304969 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304969 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304969 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304969 |gxc[1]#_g305201_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304969 |gxc[1]#_g305202_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304969 |gxc[1]#_g305203_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304969
         (cons (cons 'target |gxc[1]#_g305204_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304969
         (cons (cons 'target |gxc[1]#_g305205_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304969
         (cons (cons 'target |gxc[1]#_g305206_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304969
         (cons (cons 'target |gxc[1]#_g305207_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304969
         (cons (cons 'target |gxc[1]#_g305131_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304969
         (cons (cons 'target (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304969 '() '22 '#f '#f)
        __obj304969))
    (define |gxc[:0:]#@make-flow-next|
      (let ((__tmp305213
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-next)))
            (__tmp305212
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-next)))
            (__tmp305208
             (cons (cons (let ((__tmp305209 |gxc[1]#_g305211_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305209 'target '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305213
         __tmp305212
         __tmp305208)))
    (define |gxc[:0:]#@flow-next-target-set!|
      (let ((__tmp305221
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-next-target-set!)))
            (__tmp305220
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-next-unchecked-target-set!)))
            (__tmp305214
             (cons (cons (let ((__tmp305215 |gxc[1]#_g305216_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305215 '$obj '#f '#f))
                         (cons (let ((__tmp305217 |gxc[1]#_g305218_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305217 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-next))
                                     '())))
                   (cons (cons (let ((__tmp305219 |gxc[1]#_g305211_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305219
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305221
         __tmp305220
         __tmp305214)))
    (define |gxc[:0:]#flow-branch|
      (let ((__obj304970
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304970 'gxc#flow-branch::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304970 'flow-branch '3 '#f '#f)
        (##unchecked-structure-set! __obj304970 |gxc[1]#_g305222_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304970
         '(test consequent alternate join)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304970
         '(test consequent alternate join)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304970 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304970 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304970 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304970 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304970 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304970 |gxc[1]#_g305223_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304970 |gxc[1]#_g305224_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304970 |gxc[1]#_g305225_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304970
         (cons (cons 'test |gxc[1]#_g305226_|)
               (cons (cons 'consequent |gxc[1]#_g305227_|)
                     (cons (cons 'alternate |gxc[1]#_g305228_|)
                           (cons (cons 'join |gxc[1]#_g305229_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304970
         (cons (cons 'test |gxc[1]#_g305230_|)
               (cons (cons 'consequent |gxc[1]#_g305231_|)
                     (cons (cons 'alternate |gxc[1]#_g305232_|)
                           (cons (cons 'join |gxc[1]#_g305233_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304970
         (cons (cons 'test |gxc[1]#_g305234_|)
               (cons (cons 'consequent |gxc[1]#_g305235_|)
                     (cons (cons 'alternate |gxc[1]#_g305236_|)
                           (cons (cons 'join |gxc[1]#_g305237_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304970
         (cons (cons 'test |gxc[1]#_g305238_|)
               (cons (cons 'consequent |gxc[1]#_g305239_|)
                     (cons (cons 'alternate |gxc[1]#_g305240_|)
                           (cons (cons 'join |gxc[1]#_g305241_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304970
         (cons (cons 'join (list |gxc[1]#_g305243_| |gxc[1]#_g305131_|))
               (cons (cons 'consequent |gxc[1]#_g305131_|)
                     (cons (cons 'alternate |gxc[1]#_g305131_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304970
         (cons (cons 'join
                     (list |gxc[1]#_g305244_|
                           (list |gxc[1]#_g305243_| |gxc[1]#_g305131_|)))
               (cons (cons 'consequent
                           (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
                     (cons (cons 'alternate
                                 (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304970 '() '22 '#f '#f)
        __obj304970))
    (define |gxc[:0:]#@make-flow-branch|
      (let ((__tmp305257
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-branch)))
            (__tmp305256
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-branch)))
            (__tmp305245
             (cons (let ((__tmp305246 |gxc[1]#_g305247_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp305246 'test '#f '#f))
                   (cons (cons (let ((__tmp305248 |gxc[1]#_g305249_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305248
                                  'consequent
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ((__tmp305250 |gxc[1]#_g305251_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305250
                                        'alternate
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '())))
                               (cons (cons (let ((__tmp305252
                                                  |gxc[1]#_g305253_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp305252
                                              'join
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp305254
                                                        |gxc[1]#_g305244_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp305254
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp305255
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g305243_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp305255 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305257
         __tmp305256
         __tmp305245)))
    (define |gxc[:0:]#@flow-branch-consequent-set!|
      (let ((__tmp305264
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-consequent-set!)))
            (__tmp305263
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-consequent-set!)))
            (__tmp305258
             (cons (cons (let ((__tmp305259 |gxc[1]#_g305260_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305259 '$obj '#f '#f))
                         (cons (let ((__tmp305261 |gxc[1]#_g305244_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305261 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp305262 |gxc[1]#_g305249_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305262
                                  'consequent
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305264
         __tmp305263
         __tmp305258)))
    (define |gxc[:0:]#@flow-branch-alternate-set!|
      (let ((__tmp305270
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-alternate-set!)))
            (__tmp305269
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-alternate-set!)))
            (__tmp305265
             (cons (cons (let ((__tmp305266 |gxc[1]#_g305260_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305266 '$obj '#f '#f))
                         (cons (let ((__tmp305267 |gxc[1]#_g305244_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305267 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp305268 |gxc[1]#_g305251_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305268
                                  'alternate
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305270
         __tmp305269
         __tmp305265)))
    (define |gxc[:0:]#@flow-branch-join-set!|
      (let ((__tmp305278
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-join-set!)))
            (__tmp305277
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-branch-unchecked-join-set!)))
            (__tmp305271
             (cons (cons (let ((__tmp305272 |gxc[1]#_g305260_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305272 '$obj '#f '#f))
                         (cons (let ((__tmp305273 |gxc[1]#_g305244_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305273 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp305274 |gxc[1]#_g305253_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305274
                                  'join
                                  '#f
                                  '#f))
                               (cons (let ((__tmp305275 |gxc[1]#_g305244_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305275
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp305276
                                                        |gxc[1]#_g305243_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp305276
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305278
         __tmp305277
         __tmp305271)))
    (define |gxc[:0:]#flow-abort|
      (let ((__obj304971
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304971 'gxc#flow-abort::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304971 'flow-abort '3 '#f '#f)
        (##unchecked-structure-set! __obj304971 |gxc[1]#_g305279_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304971 '(resume) '7 '#f '#f)
        (##unchecked-structure-set! __obj304971 '(resume) '9 '#f '#f)
        (##unchecked-structure-set! __obj304971 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304971 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304971 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304971 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304971 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304971 |gxc[1]#_g305280_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304971 |gxc[1]#_g305281_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304971 |gxc[1]#_g305282_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304971
         (cons (cons 'resume |gxc[1]#_g305283_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304971
         (cons (cons 'resume |gxc[1]#_g305284_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304971
         (cons (cons 'resume |gxc[1]#_g305285_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304971
         (cons (cons 'resume |gxc[1]#_g305286_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304971
         (cons (cons 'resume (list |gxc[1]#_g305288_| |gxc[1]#_g305131_|)) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304971
         (cons (cons 'resume
                     (list |gxc[1]#_g305289_|
                           (list |gxc[1]#_g305288_| |gxc[1]#_g305131_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304971 '() '22 '#f '#f)
        __obj304971))
    (define |gxc[:0:]#@make-flow-abort|
      (let ((__tmp305296
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-abort)))
            (__tmp305295
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-abort)))
            (__tmp305290
             (cons (cons (let ((__tmp305291 |gxc[1]#_g305292_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305291 'resume '#f '#f))
                         (cons (let ((__tmp305293 |gxc[1]#_g305289_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305293 ': '#f '#f))
                               (cons (cons (let ((__tmp305294
                                                  |gxc[1]#_g305288_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp305294
                                              'Maybe
                                              '#f
                                              '#f))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '()))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305296
         __tmp305295
         __tmp305290)))
    (define |gxc[:0:]#@flow-abort-resume-set!|
      (let ((__tmp305305
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-abort-resume-set!)))
            (__tmp305304
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-abort-unchecked-resume-set!)))
            (__tmp305297
             (cons (cons (let ((__tmp305298 |gxc[1]#_g305299_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305298 '$obj '#f '#f))
                         (cons (let ((__tmp305300 |gxc[1]#_g305289_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305300 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-abort))
                                     '())))
                   (cons (cons (let ((__tmp305301 |gxc[1]#_g305292_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305301
                                  'resume
                                  '#f
                                  '#f))
                               (cons (let ((__tmp305302 |gxc[1]#_g305289_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305302
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp305303
                                                        |gxc[1]#_g305288_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp305303
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305305
         __tmp305304
         __tmp305297)))
    (define |gxc[:0:]#@flow-block-normal-successors|
      (let ((__tmp305308
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-normal-successors)))
            (__tmp305307
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-block-normal-successors)))
            (__tmp305306
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'block))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-block))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305308
         __tmp305307
         __tmp305306)))
    (define |gxc[:0:]#@flow-graph->syntax|
      (let ((__tmp305311
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph->syntax)))
            (__tmp305310
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph->syntax)))
            (__tmp305309
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305311
         __tmp305310
         __tmp305309)))
    (define |gxc[:0:]#@verify-flow-graph|
      (let ((__tmp305314
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-graph)))
            (__tmp305313
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-graph)))
            (__tmp305312
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305314
         __tmp305313
         __tmp305312)))
    (define |gxc[:0:]#flow-value|
      (let ((__obj304972
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304972 'gxc#flow-value::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304972 'flow-value '3 '#f '#f)
        (##unchecked-structure-set! __obj304972 |gxc[1]#_g305315_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304972 '(id) '7 '#f '#f)
        (##unchecked-structure-set! __obj304972 '(id) '9 '#f '#f)
        (##unchecked-structure-set! __obj304972 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304972 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304972 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj304972 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304972 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304972 |gxc[1]#_g305316_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304972 |gxc[1]#_g305317_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304972 |gxc[1]#_g305318_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304972
         (cons (cons 'id |gxc[1]#_g305319_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304972
         (cons (cons 'id |gxc[1]#_g305320_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304972
         (cons (cons 'id |gxc[1]#_g305321_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304972
         (cons (cons 'id |gxc[1]#_g305322_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304972
         (cons (cons 'id |gxc[1]#_g305131_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304972
         (cons (cons 'id (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304972 '() '22 '#f '#f)
        __obj304972))
    (define |gxc[:0:]#@make-flow-value|
      (let ((__tmp305328
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value)))
            (__tmp305327
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value)))
            (__tmp305323
             (cons (cons (let ((__tmp305324 |gxc[1]#_g305326_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305324 'id '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305328
         __tmp305327
         __tmp305323)))
    (define |gxc[:0:]#@flow-value-id-set!|
      (let ((__tmp305336
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-id-set!)))
            (__tmp305335
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-unchecked-id-set!)))
            (__tmp305329
             (cons (cons (let ((__tmp305330 |gxc[1]#_g305331_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305330 '$obj '#f '#f))
                         (cons (let ((__tmp305332 |gxc[1]#_g305333_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305332 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-value))
                                     '())))
                   (cons (cons (let ((__tmp305334 |gxc[1]#_g305326_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305334 'id '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305336
         __tmp305335
         __tmp305329)))
    (define |gxc[:0:]#flow-bundle|
      (let ((__obj304973
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304973 'gxc#flow-bundle::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304973 'flow-bundle '3 '#f '#f)
        (##unchecked-structure-set! __obj304973 |gxc[1]#_g305337_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304973 '(block) '7 '#f '#f)
        (##unchecked-structure-set! __obj304973 '(id block) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304973
         (cons |gxc[1]#_g305315_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304973 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304973 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304973 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304973 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304973 |gxc[1]#_g305338_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304973 |gxc[1]#_g305339_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304973 |gxc[1]#_g305340_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304973
         (cons (cons 'block |gxc[1]#_g305341_|)
               (cons (cons 'id |gxc[1]#_g305342_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304973
         (cons (cons 'block |gxc[1]#_g305343_|)
               (cons (cons 'id |gxc[1]#_g305344_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304973
         (cons (cons 'block |gxc[1]#_g305345_|)
               (cons (cons 'id |gxc[1]#_g305346_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304973
         (cons (cons 'block |gxc[1]#_g305347_|)
               (cons (cons 'id |gxc[1]#_g305348_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304973
         (cons (cons 'block |gxc[1]#_g305131_|)
               (cons (cons 'id |gxc[1]#_g305131_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304973
         (cons (cons 'block (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
               (cons (cons 'id (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304973 '() '22 '#f '#f)
        __obj304973))
    (define |gxc[:0:]#@make-flow-bundle|
      (let ((__tmp305356
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-bundle)))
            (__tmp305355
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-bundle)))
            (__tmp305349
             (cons (cons (let ((__tmp305350 |gxc[1]#_g305352_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305350 'id '#f '#f))
                         (cons |gxc[1]#_g305133_|
                               (cons |gxc[1]#_g305131_| '())))
                   (cons (cons (let ((__tmp305353 |gxc[1]#_g305354_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305353
                                  'block
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305356
         __tmp305355
         __tmp305349)))
    (define |gxc[:0:]#@flow-bundle-block-set!|
      (let ((__tmp305364
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-block-set!)))
            (__tmp305363
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-block-set!)))
            (__tmp305357
             (cons (cons (let ((__tmp305358 |gxc[1]#_g305359_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305358 '$obj '#f '#f))
                         (cons (let ((__tmp305360 |gxc[1]#_g305361_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305360 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp305362 |gxc[1]#_g305354_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305362
                                  'block
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305364
         __tmp305363
         __tmp305357)))
    (define |gxc[:0:]#@flow-bundle-id-set!|
      (let ((__tmp305370
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-id-set!)))
            (__tmp305369
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-id-set!)))
            (__tmp305365
             (cons (cons (let ((__tmp305366 |gxc[1]#_g305359_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305366 '$obj '#f '#f))
                         (cons (let ((__tmp305367 |gxc[1]#_g305361_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305367 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp305368 |gxc[1]#_g305352_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305368 'id '#f '#f))
                               (cons |gxc[1]#_g305133_|
                                     (cons |gxc[1]#_g305131_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305370
         __tmp305369
         __tmp305365)))
    (define |gxc[:0:]#flow-value-join|
      (let ((__obj304974
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj304974
         'gxc#flow-value-join::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304974 'flow-value-join '3 '#f '#f)
        (##unchecked-structure-set! __obj304974 |gxc[1]#_g305371_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304974 '(branch inputs) '7 '#f '#f)
        (##unchecked-structure-set! __obj304974 '(id branch inputs) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304974
         (cons |gxc[1]#_g305315_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304974 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304974 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304974 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304974 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304974 |gxc[1]#_g305372_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304974 |gxc[1]#_g305373_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304974 |gxc[1]#_g305374_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304974
         (cons (cons 'branch |gxc[1]#_g305375_|)
               (cons (cons 'inputs |gxc[1]#_g305376_|)
                     (cons (cons 'id |gxc[1]#_g305377_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304974
         (cons (cons 'branch |gxc[1]#_g305378_|)
               (cons (cons 'inputs |gxc[1]#_g305379_|)
                     (cons (cons 'id |gxc[1]#_g305380_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304974
         (cons (cons 'branch |gxc[1]#_g305381_|)
               (cons (cons 'inputs |gxc[1]#_g305382_|)
                     (cons (cons 'id |gxc[1]#_g305383_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304974
         (cons (cons 'branch |gxc[1]#_g305384_|)
               (cons (cons 'inputs |gxc[1]#_g305385_|)
                     (cons (cons 'id |gxc[1]#_g305386_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304974
         (cons (cons 'id |gxc[1]#_g305131_|)
               (cons (cons 'branch |gxc[1]#_g305131_|)
                     (cons (cons 'inputs |gxc[1]#_g305132_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304974
         (cons (cons 'id (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
               (cons (cons 'branch
                           (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
                     (cons (cons 'inputs
                                 (list |gxc[1]#_g305133_| |gxc[1]#_g305132_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304974 '() '22 '#f '#f)
        __obj304974))
    (define |gxc[:0:]#@make-flow-value-join|
      (let ((__tmp305396
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-join)))
            (__tmp305395
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-join)))
            (__tmp305387
             (cons (cons (let ((__tmp305388 |gxc[1]#_g305390_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305388 'id '#f '#f))
                         (cons |gxc[1]#_g305133_|
                               (cons |gxc[1]#_g305131_| '())))
                   (cons (cons (let ((__tmp305391 |gxc[1]#_g305392_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305391
                                  'branch
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ((__tmp305393 |gxc[1]#_g305394_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305393
                                        'inputs
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305396
         __tmp305395
         __tmp305387)))
    (define |gxc[:0:]#@flow-value-join-branch-set!|
      (let ((__tmp305404
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-branch-set!)))
            (__tmp305403
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-branch-set!)))
            (__tmp305397
             (cons (cons (let ((__tmp305398 |gxc[1]#_g305399_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305398 '$obj '#f '#f))
                         (cons (let ((__tmp305400 |gxc[1]#_g305401_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305400 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp305402 |gxc[1]#_g305392_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305402
                                  'branch
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305404
         __tmp305403
         __tmp305397)))
    (define |gxc[:0:]#@flow-value-join-inputs-set!|
      (let ((__tmp305410
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-inputs-set!)))
            (__tmp305409
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-inputs-set!)))
            (__tmp305405
             (cons (cons (let ((__tmp305406 |gxc[1]#_g305399_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305406 '$obj '#f '#f))
                         (cons (let ((__tmp305407 |gxc[1]#_g305401_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305407 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp305408 |gxc[1]#_g305394_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305408
                                  'inputs
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305410
         __tmp305409
         __tmp305405)))
    (define |gxc[:0:]#@flow-value-join-id-set!|
      (let ((__tmp305416
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-id-set!)))
            (__tmp305415
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-join-unchecked-id-set!)))
            (__tmp305411
             (cons (cons (let ((__tmp305412 |gxc[1]#_g305399_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305412 '$obj '#f '#f))
                         (cons (let ((__tmp305413 |gxc[1]#_g305401_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305413 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp305414 |gxc[1]#_g305390_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305414 'id '#f '#f))
                               (cons |gxc[1]#_g305133_|
                                     (cons |gxc[1]#_g305131_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305416
         __tmp305415
         __tmp305411)))
    (define |gxc[:0:]#flow-value-input|
      (let ((__obj304975
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj304975
         'gxc#flow-value-input::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304975 'flow-value-input '3 '#f '#f)
        (##unchecked-structure-set! __obj304975 |gxc[1]#_g305417_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304975 '(arm value) '7 '#f '#f)
        (##unchecked-structure-set! __obj304975 '(arm value) '9 '#f '#f)
        (##unchecked-structure-set! __obj304975 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304975 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304975 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304975 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304975 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304975 |gxc[1]#_g305418_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304975 |gxc[1]#_g305419_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304975 |gxc[1]#_g305420_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304975
         (cons (cons 'arm |gxc[1]#_g305421_|)
               (cons (cons 'value |gxc[1]#_g305422_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304975
         (cons (cons 'arm |gxc[1]#_g305423_|)
               (cons (cons 'value |gxc[1]#_g305424_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304975
         (cons (cons 'arm |gxc[1]#_g305425_|)
               (cons (cons 'value |gxc[1]#_g305426_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304975
         (cons (cons 'arm |gxc[1]#_g305427_|)
               (cons (cons 'value |gxc[1]#_g305428_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304975
         (cons (cons 'arm |gxc[1]#_g305131_|)
               (cons (cons 'value |gxc[1]#_g305131_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304975
         (cons (cons 'arm (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
               (cons (cons 'value (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304975 '() '22 '#f '#f)
        __obj304975))
    (define |gxc[:0:]#@make-flow-value-input|
      (let ((__tmp305436
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-input)))
            (__tmp305435
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-input)))
            (__tmp305429
             (cons (cons (let ((__tmp305430 |gxc[1]#_g305432_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305430 'arm '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp305433 |gxc[1]#_g305434_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305433
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305436
         __tmp305435
         __tmp305429)))
    (define |gxc[:0:]#@flow-value-input-arm-set!|
      (let ((__tmp305444
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-arm-set!)))
            (__tmp305443
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-arm-set!)))
            (__tmp305437
             (cons (cons (let ((__tmp305438 |gxc[1]#_g305439_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305438 '$obj '#f '#f))
                         (cons (let ((__tmp305440 |gxc[1]#_g305441_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305440 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp305442 |gxc[1]#_g305432_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305442
                                  'arm
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305444
         __tmp305443
         __tmp305437)))
    (define |gxc[:0:]#@flow-value-input-value-set!|
      (let ((__tmp305450
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-value-set!)))
            (__tmp305449
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-value-set!)))
            (__tmp305445
             (cons (cons (let ((__tmp305446 |gxc[1]#_g305439_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305446 '$obj '#f '#f))
                         (cons (let ((__tmp305447 |gxc[1]#_g305441_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305447 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp305448 |gxc[1]#_g305434_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305448
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305450
         __tmp305449
         __tmp305445)))
    (define |gxc[:0:]#flow-discard|
      (let ((__obj304976
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj304976
         'gxc#flow-discard::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304976 'flow-discard '3 '#f '#f)
        (##unchecked-structure-set! __obj304976 |gxc[1]#_g305451_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304976 '(value target) '7 '#f '#f)
        (##unchecked-structure-set! __obj304976 '(value target) '9 '#f '#f)
        (##unchecked-structure-set! __obj304976 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304976 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304976 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304976 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304976 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304976 |gxc[1]#_g305452_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304976 |gxc[1]#_g305453_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304976 |gxc[1]#_g305454_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304976
         (cons (cons 'value |gxc[1]#_g305455_|)
               (cons (cons 'target |gxc[1]#_g305456_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304976
         (cons (cons 'value |gxc[1]#_g305457_|)
               (cons (cons 'target |gxc[1]#_g305458_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304976
         (cons (cons 'value |gxc[1]#_g305459_|)
               (cons (cons 'target |gxc[1]#_g305460_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304976
         (cons (cons 'value |gxc[1]#_g305461_|)
               (cons (cons 'target |gxc[1]#_g305462_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304976
         (cons (cons 'value |gxc[1]#_g305131_|)
               (cons (cons 'target |gxc[1]#_g305131_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304976
         (cons (cons 'value (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
               (cons (cons 'target
                           (list |gxc[1]#_g305133_| |gxc[1]#_g305131_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304976 '() '22 '#f '#f)
        __obj304976))
    (define |gxc[:0:]#@make-flow-discard|
      (let ((__tmp305470
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-discard)))
            (__tmp305469
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-discard)))
            (__tmp305463
             (cons (cons (let ((__tmp305464 |gxc[1]#_g305466_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305464 'value '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp305467 |gxc[1]#_g305468_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305467
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305470
         __tmp305469
         __tmp305463)))
    (define |gxc[:0:]#@flow-discard-value-set!|
      (let ((__tmp305478
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-value-set!)))
            (__tmp305477
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-value-set!)))
            (__tmp305471
             (cons (cons (let ((__tmp305472 |gxc[1]#_g305473_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305472 '$obj '#f '#f))
                         (cons (let ((__tmp305474 |gxc[1]#_g305475_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305474 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp305476 |gxc[1]#_g305466_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305476
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305478
         __tmp305477
         __tmp305471)))
    (define |gxc[:0:]#@flow-discard-target-set!|
      (let ((__tmp305484
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-target-set!)))
            (__tmp305483
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-target-set!)))
            (__tmp305479
             (cons (cons (let ((__tmp305480 |gxc[1]#_g305473_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305480 '$obj '#f '#f))
                         (cons (let ((__tmp305481 |gxc[1]#_g305475_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305481 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp305482 |gxc[1]#_g305468_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305482
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305484
         __tmp305483
         __tmp305479)))
    (define |gxc[:0:]#flow-values|
      (let ((__obj304977
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set! __obj304977 'gxc#flow-values::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304977 'flow-values '3 '#f '#f)
        (##unchecked-structure-set! __obj304977 |gxc[1]#_g305485_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304977
         '(graph definitions discards result)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304977
         '(graph definitions discards result)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304977 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304977 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304977 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304977 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304977 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304977 |gxc[1]#_g305486_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304977 |gxc[1]#_g305487_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304977 |gxc[1]#_g305488_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304977
         (cons (cons 'graph |gxc[1]#_g305489_|)
               (cons (cons 'definitions |gxc[1]#_g305490_|)
                     (cons (cons 'discards |gxc[1]#_g305491_|)
                           (cons (cons 'result |gxc[1]#_g305492_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304977
         (cons (cons 'graph |gxc[1]#_g305493_|)
               (cons (cons 'definitions |gxc[1]#_g305494_|)
                     (cons (cons 'discards |gxc[1]#_g305495_|)
                           (cons (cons 'result |gxc[1]#_g305496_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304977
         (cons (cons 'graph |gxc[1]#_g305497_|)
               (cons (cons 'definitions |gxc[1]#_g305498_|)
                     (cons (cons 'discards |gxc[1]#_g305499_|)
                           (cons (cons 'result |gxc[1]#_g305500_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304977
         (cons (cons 'graph |gxc[1]#_g305501_|)
               (cons (cons 'definitions |gxc[1]#_g305502_|)
                     (cons (cons 'discards |gxc[1]#_g305503_|)
                           (cons (cons 'result |gxc[1]#_g305504_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304977
         (cons (cons 'graph |gxc[1]#_g305119_|)
               (cons (cons 'discards |gxc[1]#_g305132_|)
                     (cons (cons 'definitions |gxc[1]#_g305132_|)
                           (cons (cons 'result
                                       (list |gxc[1]#_g305506_|
                                             |gxc[1]#_g305131_|))
                                 '()))))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304977
         (cons (cons 'graph (list |gxc[1]#_g305133_| |gxc[1]#_g305119_|))
               (cons (cons 'discards
                           (list |gxc[1]#_g305133_| |gxc[1]#_g305132_|))
                     (cons (cons 'definitions
                                 (list |gxc[1]#_g305133_| |gxc[1]#_g305132_|))
                           (cons (cons 'result
                                       (list |gxc[1]#_g305507_|
                                             (list |gxc[1]#_g305506_|
                                                   |gxc[1]#_g305131_|)))
                                 '()))))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304977 '() '22 '#f '#f)
        __obj304977))
    (define |gxc[:0:]#@make-flow-values|
      (let ((__tmp305520
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-values)))
            (__tmp305519
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-values)))
            (__tmp305508
             (cons (cons (let ((__tmp305509 |gxc[1]#_g305510_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305509 'graph '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp305511 |gxc[1]#_g305512_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305511
                                  'definitions
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ((__tmp305513 |gxc[1]#_g305514_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305513
                                        'discards
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ((__tmp305515
                                                  |gxc[1]#_g305516_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp305515
                                              'result
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp305517
                                                        |gxc[1]#_g305507_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp305517
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp305518
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g305506_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp305518 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305520
         __tmp305519
         __tmp305508)))
    (define |gxc[:0:]#@flow-values-graph-set!|
      (let ((__tmp305527
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-graph-set!)))
            (__tmp305526
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-graph-set!)))
            (__tmp305521
             (cons (cons (let ((__tmp305522 |gxc[1]#_g305523_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305522 '$obj '#f '#f))
                         (cons (let ((__tmp305524 |gxc[1]#_g305507_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305524 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp305525 |gxc[1]#_g305510_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305525
                                  'graph
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'flow-graph))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305527
         __tmp305526
         __tmp305521)))
    (define |gxc[:0:]#@flow-values-definitions-set!|
      (let ((__tmp305533
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-definitions-set!)))
            (__tmp305532
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-definitions-set!)))
            (__tmp305528
             (cons (cons (let ((__tmp305529 |gxc[1]#_g305523_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305529 '$obj '#f '#f))
                         (cons (let ((__tmp305530 |gxc[1]#_g305507_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305530 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp305531 |gxc[1]#_g305512_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305531
                                  'definitions
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305533
         __tmp305532
         __tmp305528)))
    (define |gxc[:0:]#@flow-values-discards-set!|
      (let ((__tmp305539
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-discards-set!)))
            (__tmp305538
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-discards-set!)))
            (__tmp305534
             (cons (cons (let ((__tmp305535 |gxc[1]#_g305523_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305535 '$obj '#f '#f))
                         (cons (let ((__tmp305536 |gxc[1]#_g305507_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305536 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp305537 |gxc[1]#_g305514_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305537
                                  'discards
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305539
         __tmp305538
         __tmp305534)))
    (define |gxc[:0:]#@flow-values-result-set!|
      (let ((__tmp305547
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-result-set!)))
            (__tmp305546
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-result-set!)))
            (__tmp305540
             (cons (cons (let ((__tmp305541 |gxc[1]#_g305523_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305541 '$obj '#f '#f))
                         (cons (let ((__tmp305542 |gxc[1]#_g305507_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305542 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp305543 |gxc[1]#_g305516_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305543
                                  'result
                                  '#f
                                  '#f))
                               (cons (let ((__tmp305544 |gxc[1]#_g305507_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305544
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp305545
                                                        |gxc[1]#_g305506_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp305545
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305547
         __tmp305546
         __tmp305540)))
    (define |gxc[:0:]#@fold-flow-values|
      (let ((__tmp305550
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fold-flow-values)))
            (__tmp305549
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fold-flow-values)))
            (__tmp305548
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'produce))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':procedure))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'merge))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':procedure))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'discard))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':procedure))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305550
         __tmp305549
         __tmp305548)))
    (define |gxc[:0:]#@flow-value-inputs|
      (let ((__tmp305553
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-inputs)))
            (__tmp305552
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-inputs)))
            (__tmp305551
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'K-arm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'K))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'E-arm))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'E))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':?))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305553
         __tmp305552
         __tmp305551)))
    (define |gxc[:0:]#@flow-value-input-pairs|
      (let ((__tmp305556
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-pairs)))
            (__tmp305555
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-input-pairs)))
            (__tmp305554
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'inputs))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305556
         __tmp305555
         __tmp305554)))
    (define |gxc[:0:]#@flow-graph-values|
      (let ((__tmp305559
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-values)))
            (__tmp305558
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph-values)))
            (__tmp305557
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305559
         __tmp305558
         __tmp305557)))
    (define |gxc[:0:]#@verify-flow-values|
      (let ((__tmp305562
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-values)))
            (__tmp305561
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-values)))
            (__tmp305560
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'view))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305562
         __tmp305561
         __tmp305560)))
    (define |gxc[:0:]#@flow-values->syntax|
      (let ((__tmp305565
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values->syntax)))
            (__tmp305564
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-values->syntax)))
            (__tmp305563
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'view))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305565
         __tmp305564
         __tmp305563)))
    (define |gxc[:0:]#flow-analysis|
      (let ((__obj304979
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj304979
         'gxc#flow-analysis::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304979 'flow-analysis '3 '#f '#f)
        (##unchecked-structure-set! __obj304979 |gxc[1]#_g305566_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304979
         '(entries exits normal)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304979
         '(entries exits normal)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304979 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304979 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304979 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304979 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304979 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304979 |gxc[1]#_g305567_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304979 |gxc[1]#_g305568_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304979 |gxc[1]#_g305569_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304979
         (cons (cons 'entries |gxc[1]#_g305570_|)
               (cons (cons 'exits |gxc[1]#_g305571_|)
                     (cons (cons 'normal |gxc[1]#_g305572_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304979
         (cons (cons 'entries |gxc[1]#_g305573_|)
               (cons (cons 'exits |gxc[1]#_g305574_|)
                     (cons (cons 'normal |gxc[1]#_g305575_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304979
         (cons (cons 'entries |gxc[1]#_g305576_|)
               (cons (cons 'exits |gxc[1]#_g305577_|)
                     (cons (cons 'normal |gxc[1]#_g305578_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304979
         (cons (cons 'entries |gxc[1]#_g305579_|)
               (cons (cons 'exits |gxc[1]#_g305580_|)
                     (cons (cons 'normal |gxc[1]#_g305581_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304979
         (cons (cons 'entries |gxc[1]#_g305582_|)
               (cons (cons 'normal
                           (list |gxc[1]#_g305584_| |gxc[1]#_g305132_|))
                     (cons (cons 'exits |gxc[1]#_g305582_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304979
         (cons (cons 'entries (list |gxc[1]#_g305133_| |gxc[1]#_g305582_|))
               (cons (cons 'normal
                           (list |gxc[1]#_g305585_|
                                 (list |gxc[1]#_g305584_| |gxc[1]#_g305132_|)))
                     (cons (cons 'exits
                                 (list |gxc[1]#_g305133_| |gxc[1]#_g305582_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304979 '() '22 '#f '#f)
        __obj304979))
    (define |gxc[:0:]#@make-flow-analysis|
      (let ((__tmp305596
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-analysis)))
            (__tmp305595
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-analysis)))
            (__tmp305586
             (cons (cons (let ((__tmp305587 |gxc[1]#_g305588_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305587 'entries '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'HashTable))
                                     '())))
                   (cons (cons (let ((__tmp305589 |gxc[1]#_g305590_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305589
                                  'exits
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         (cons (cons (let ((__tmp305591 |gxc[1]#_g305592_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305591
                                        'normal
                                        '#f
                                        '#f))
                                     (cons (let ((__tmp305593
                                                  |gxc[1]#_g305585_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp305593
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons (let ((__tmp305594
                                                              |gxc[1]#_g305584_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp305594
                                                          'Maybe
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'List))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305596
         __tmp305595
         __tmp305586)))
    (define |gxc[:0:]#@flow-analysis-entries-set!|
      (let ((__tmp305603
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-entries-set!)))
            (__tmp305602
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-entries-set!)))
            (__tmp305597
             (cons (cons (let ((__tmp305598 |gxc[1]#_g305599_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305598 '$obj '#f '#f))
                         (cons (let ((__tmp305600 |gxc[1]#_g305585_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305600 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp305601 |gxc[1]#_g305588_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305601
                                  'entries
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305603
         __tmp305602
         __tmp305597)))
    (define |gxc[:0:]#@flow-analysis-exits-set!|
      (let ((__tmp305609
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-exits-set!)))
            (__tmp305608
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-analysis-unchecked-exits-set!)))
            (__tmp305604
             (cons (cons (let ((__tmp305605 |gxc[1]#_g305599_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305605 '$obj '#f '#f))
                         (cons (let ((__tmp305606 |gxc[1]#_g305585_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305606 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp305607 |gxc[1]#_g305590_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305607
                                  'exits
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305609
         __tmp305608
         __tmp305604)))
    (define |gxc[:0:]#@flow-analysis-normal-set!|
      (let ((__tmp305617
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-normal-set!)))
            (__tmp305616
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-normal-set!)))
            (__tmp305610
             (cons (cons (let ((__tmp305611 |gxc[1]#_g305599_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp305611 '$obj '#f '#f))
                         (cons (let ((__tmp305612 |gxc[1]#_g305585_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp305612 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp305613 |gxc[1]#_g305592_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp305613
                                  'normal
                                  '#f
                                  '#f))
                               (cons (let ((__tmp305614 |gxc[1]#_g305585_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp305614
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp305615
                                                        |gxc[1]#_g305584_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp305615
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'List))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305617
         __tmp305616
         __tmp305610)))
    (define |gxc[:0:]#@analyze-flow-graph|
      (let ((__tmp305620
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'analyze-flow-graph)))
            (__tmp305619
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__analyze-flow-graph)))
            (__tmp305618
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'incoming))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'transfer))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':procedure))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'split))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':procedure))
                                                       '())))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'join))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':procedure))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'visit))
                                                       (cons '#f '()))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp305620
         __tmp305619
         __tmp305618)))
    (define |gxc[:0:]#::flow-roundtrip|
      (let ((__obj304984
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj304984
         'gxc#::flow-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304984 '::flow-roundtrip '3 '#f '#f)
        (##unchecked-structure-set! __obj304984 |gxc[1]#_g305621_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304984
         (cons |gxc[1]#_g305622_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304984 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj304984 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304984 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304984 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304984 |gxc[1]#_g305623_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304984 |gxc[1]#_g305624_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304984 |gxc[1]#_g305625_| '16 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj304984 '() '22 '#f '#f)
        __obj304984))
    (define |gxc[:0:]#::flow-values-roundtrip|
      (let ((__obj304986
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj304986
         'gxc#::flow-values-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304986
         '::flow-values-roundtrip
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj304986 |gxc[1]#_g305626_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304986
         (cons |gxc[1]#_g305622_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304986 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj304986 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304986 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304986 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304986 |gxc[1]#_g305627_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304986 |gxc[1]#_g305628_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304986 |gxc[1]#_g305629_| '16 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj304986 '() '22 '#f '#f)
        __obj304986))))
