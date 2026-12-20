(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g304332_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304333_|
    (##structure
     gx#syntax-quote::t
     'flow-graph::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304334_|
    (##structure
     gx#syntax-quote::t
     'make-flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304335_|
    (##structure
     gx#syntax-quote::t
     'flow-graph?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304336_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304337_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304338_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304339_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304340_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304341_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304342_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304343_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304344_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304345_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304346_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304349_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj303852%_)
       (blocks . _%blocks303854%_)
       (entry . _%entry303913%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304350_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304349_|)
     #f))
  (define |gxc[1]#_g304352_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304349_|)
     #f))
  (define |gxc[1]#_g304357_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304349_|)
     #f))
  (define |gxc[1]#_g304359_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304349_|)
     #f))
  (define |gxc[1]#_g304369_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304370_|
    (##structure
     gx#syntax-quote::t
     'flow-block::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304371_|
    (##structure
     gx#syntax-quote::t
     'make-flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304372_|
    (##structure
     gx#syntax-quote::t
     'flow-block?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304373_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304374_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304375_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304376_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304377_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304378_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304379_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304380_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304381_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304382_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304383_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304384_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304385_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304386_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304387_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304388_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304391_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj303740%_)
       (expression . _%expression303799%_)
       (exit . _%exit303801%_)
       (id . _%id303742%_)
       (source . _%source303803%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304392_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304391_|)
     #f))
  (define |gxc[1]#_g304394_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304391_|)
     #f))
  (define |gxc[1]#_g304396_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304391_|)
     #f))
  (define |gxc[1]#_g304398_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304391_|)
     #f))
  (define |gxc[1]#_g304403_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304391_|)
     #f))
  (define |gxc[1]#_g304405_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304391_|)
     #f))
  (define |gxc[1]#_g304409_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304410_|
    (##structure
     gx#syntax-quote::t
     'flow-return::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304411_|
    (##structure
     gx#syntax-quote::t
     'make-flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304412_|
    (##structure
     gx#syntax-quote::t
     'flow-return?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304413_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304414_|
    (##structure
     gx#syntax-quote::t
     'flow-next::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304415_|
    (##structure
     gx#syntax-quote::t
     'make-flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304416_|
    (##structure
     gx#syntax-quote::t
     'flow-next?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304417_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304418_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304419_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304420_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304423_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj303634%_) (target . _%target303636%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304424_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304423_|)
     #f))
  (define |gxc[1]#_g304429_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304423_|)
     #f))
  (define |gxc[1]#_g304431_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304423_|)
     #f))
  (define |gxc[1]#_g304435_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304436_|
    (##structure
     gx#syntax-quote::t
     'flow-branch::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304437_|
    (##structure
     gx#syntax-quote::t
     'make-flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304438_|
    (##structure
     gx#syntax-quote::t
     'flow-branch?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304439_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304440_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304441_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304442_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304443_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304444_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304445_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304446_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304447_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304448_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304449_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304450_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304451_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304452_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304453_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304454_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304455_|
    (gx#core-deserialize-mark
     '(0
       (alternate . _%alternate303446%_)
       ($obj . _%$obj303382%_)
       (test . _%test303559%_)
       (join . _%join303384%_)
       (consequent . _%consequent303503%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304456_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304455_|)
     #f))
  (define |gxc[1]#_g304457_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304455_|)
     #f))
  (define |gxc[1]#_g304460_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304455_|)
     #f))
  (define |gxc[1]#_g304462_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304455_|)
     #f))
  (define |gxc[1]#_g304464_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304455_|)
     #f))
  (define |gxc[1]#_g304466_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304455_|)
     #f))
  (define |gxc[1]#_g304473_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304455_|)
     #f))
  (define |gxc[1]#_g304492_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304493_|
    (##structure
     gx#syntax-quote::t
     'flow-abort::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304494_|
    (##structure
     gx#syntax-quote::t
     'make-flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304495_|
    (##structure
     gx#syntax-quote::t
     'flow-abort?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304496_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304497_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304498_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304499_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-unchecked-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304500_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj303269%_) (resume . _%resume303271%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304501_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304500_|)
     #f))
  (define |gxc[1]#_g304502_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304500_|)
     #f))
  (define |gxc[1]#_g304505_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304500_|)
     #f))
  (define |gxc[1]#_g304512_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304500_|)
     #f))
  (define |gxc[1]#_g304528_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304529_|
    (##structure
     gx#syntax-quote::t
     'flow-value::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304530_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304531_|
    (##structure
     gx#syntax-quote::t
     'flow-value?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304532_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304533_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304534_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304535_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304538_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj301203%_) (id . _%id301205%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304539_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304538_|)
     #f))
  (define |gxc[1]#_g304544_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304538_|)
     #f))
  (define |gxc[1]#_g304546_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304538_|)
     #f))
  (define |gxc[1]#_g304550_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304551_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304552_|
    (##structure
     gx#syntax-quote::t
     'make-flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304553_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304554_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304555_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304556_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304557_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304558_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304559_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304560_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304561_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304564_|
    (gx#core-deserialize-mark
     '(0 ($obj . _%$obj301032%_) (block . _%block301091%_) (id . _%id301034%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304565_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304564_|)
     #f))
  (define |gxc[1]#_g304567_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304564_|)
     #f))
  (define |gxc[1]#_g304572_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304564_|)
     #f))
  (define |gxc[1]#_g304574_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304564_|)
     #f))
  (define |gxc[1]#_g304584_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304585_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304586_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304587_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304588_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304589_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304590_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304591_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304592_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304593_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304594_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304595_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304596_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304597_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304598_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304599_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304602_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj300789%_)
       (inputs . _%inputs300848%_)
       (branch . _%branch300907%_)
       (id . _%id300791%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304603_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304602_|)
     #f))
  (define |gxc[1]#_g304605_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304602_|)
     #f))
  (define |gxc[1]#_g304607_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304602_|)
     #f))
  (define |gxc[1]#_g304612_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304602_|)
     #f))
  (define |gxc[1]#_g304614_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304602_|)
     #f))
  (define |gxc[1]#_g304630_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304631_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304632_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304633_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304634_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304635_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304636_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304637_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304638_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304639_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304640_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304641_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304644_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj300618%_)
       (value . _%value300620%_)
       (arm . _%arm300677%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304645_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304644_|)
     #f))
  (define |gxc[1]#_g304647_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304644_|)
     #f))
  (define |gxc[1]#_g304652_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304644_|)
     #f))
  (define |gxc[1]#_g304654_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304644_|)
     #f))
  (define |gxc[1]#_g304664_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304665_|
    (##structure
     gx#syntax-quote::t
     'flow-discard::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304666_|
    (##structure
     gx#syntax-quote::t
     'make-flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304667_|
    (##structure
     gx#syntax-quote::t
     'flow-discard?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304668_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304669_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304670_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304671_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304672_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304673_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304674_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304675_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304678_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj300447%_)
       (value . _%value300506%_)
       (target . _%target300449%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304679_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304678_|)
     #f))
  (define |gxc[1]#_g304681_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304678_|)
     #f))
  (define |gxc[1]#_g304686_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304678_|)
     #f))
  (define |gxc[1]#_g304688_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304678_|)
     #f))
  (define |gxc[1]#_g304698_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304699_|
    (##structure
     gx#syntax-quote::t
     'flow-values::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304700_|
    (##structure
     gx#syntax-quote::t
     'make-flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304701_|
    (##structure
     gx#syntax-quote::t
     'flow-values?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304702_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304703_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304704_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304705_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304706_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304707_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304708_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304709_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304710_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304711_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304712_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304713_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304714_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304715_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304716_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304717_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304718_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj300122%_)
       (definitions . _%definitions300245%_)
       (graph . _%graph300304%_)
       (discards . _%discards300186%_)
       (result . _%result300124%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304719_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304718_|)
     #f))
  (define |gxc[1]#_g304720_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304718_|)
     #f))
  (define |gxc[1]#_g304723_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304718_|)
     #f))
  (define |gxc[1]#_g304725_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304718_|)
     #f))
  (define |gxc[1]#_g304727_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304718_|)
     #f))
  (define |gxc[1]#_g304729_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304718_|)
     #f))
  (define |gxc[1]#_g304736_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304718_|)
     #f))
  (define |gxc[1]#_g304779_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304780_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304781_|
    (##structure
     gx#syntax-quote::t
     'make-flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304782_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304783_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304784_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304785_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304786_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304787_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304788_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304789_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304790_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304791_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304792_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304793_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304794_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304795_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304796_|
    (gx#core-deserialize-mark
     '(0
       (exits . _%exits296800%_)
       ($obj . _%$obj296734%_)
       (entries . _%entries296854%_)
       (normal . _%normal296736%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g304797_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304796_|)
     #f))
  (define |gxc[1]#_g304798_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304796_|)
     #f))
  (define |gxc[1]#_g304801_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304796_|)
     #f))
  (define |gxc[1]#_g304803_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304796_|)
     #f))
  (define |gxc[1]#_g304805_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304796_|)
     #f))
  (define |gxc[1]#_g304812_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g304796_|)
     #f))
  (define |gxc[1]#_g304834_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304835_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304836_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304837_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304838_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304839_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304840_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304841_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g304842_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#flow-graph|
      (let ((__obj304179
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
        (##unchecked-structure-set! __obj304179 'gxc#flow-graph::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304179 'flow-graph '3 '#f '#f)
        (##unchecked-structure-set! __obj304179 |gxc[1]#_g304332_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304179 '(entry blocks) '7 '#f '#f)
        (##unchecked-structure-set! __obj304179 '(entry blocks) '9 '#f '#f)
        (##unchecked-structure-set! __obj304179 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304179 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304179 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304179 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304179 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304179 |gxc[1]#_g304333_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304179 |gxc[1]#_g304334_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304179 |gxc[1]#_g304335_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304179
         (cons (cons 'entry |gxc[1]#_g304336_|)
               (cons (cons 'blocks |gxc[1]#_g304337_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304179
         (cons (cons 'entry |gxc[1]#_g304338_|)
               (cons (cons 'blocks |gxc[1]#_g304339_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304179
         (cons (cons 'entry |gxc[1]#_g304340_|)
               (cons (cons 'blocks |gxc[1]#_g304341_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304179
         (cons (cons 'entry |gxc[1]#_g304342_|)
               (cons (cons 'blocks |gxc[1]#_g304343_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304179
         (cons (cons 'blocks |gxc[1]#_g304344_|)
               (cons (cons 'entry |gxc[1]#_g304345_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304179
         (cons (cons 'blocks (list |gxc[1]#_g304346_| |gxc[1]#_g304344_|))
               (cons (cons 'entry (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304179 '() '22 '#f '#f)
        __obj304179))
    (define |gxc[:0:]#@make-flow-graph|
      (let ((__tmp304354
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-graph)))
            (__tmp304353
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-graph)))
            (__tmp304347
             (cons (cons (let ((__tmp304348 |gxc[1]#_g304350_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304348 'entry '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp304351 |gxc[1]#_g304352_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304351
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
         __tmp304354
         __tmp304353
         __tmp304347)))
    (define |gxc[:0:]#@flow-graph-entry-set!|
      (let ((__tmp304362
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-entry-set!)))
            (__tmp304361
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-entry-set!)))
            (__tmp304355
             (cons (cons (let ((__tmp304356 |gxc[1]#_g304357_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304356 '$obj '#f '#f))
                         (cons (let ((__tmp304358 |gxc[1]#_g304359_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304358 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp304360 |gxc[1]#_g304350_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304360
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
         __tmp304362
         __tmp304361
         __tmp304355)))
    (define |gxc[:0:]#@flow-graph-blocks-set!|
      (let ((__tmp304368
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-blocks-set!)))
            (__tmp304367
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-blocks-set!)))
            (__tmp304363
             (cons (cons (let ((__tmp304364 |gxc[1]#_g304357_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304364 '$obj '#f '#f))
                         (cons (let ((__tmp304365 |gxc[1]#_g304359_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304365 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp304366 |gxc[1]#_g304352_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304366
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
         __tmp304368
         __tmp304367
         __tmp304363)))
    (define |gxc[:0:]#flow-block|
      (let ((__obj304180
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
        (##unchecked-structure-set! __obj304180 'gxc#flow-block::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304180 'flow-block '3 '#f '#f)
        (##unchecked-structure-set! __obj304180 |gxc[1]#_g304369_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304180
         '(id expression exit source)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304180
         '(id expression exit source)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304180 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304180 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304180 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304180 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304180 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304180 |gxc[1]#_g304370_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304180 |gxc[1]#_g304371_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304180 |gxc[1]#_g304372_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304180
         (cons (cons 'id |gxc[1]#_g304373_|)
               (cons (cons 'expression |gxc[1]#_g304374_|)
                     (cons (cons 'exit |gxc[1]#_g304375_|)
                           (cons (cons 'source |gxc[1]#_g304376_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304180
         (cons (cons 'id |gxc[1]#_g304377_|)
               (cons (cons 'expression |gxc[1]#_g304378_|)
                     (cons (cons 'exit |gxc[1]#_g304379_|)
                           (cons (cons 'source |gxc[1]#_g304380_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304180
         (cons (cons 'id |gxc[1]#_g304381_|)
               (cons (cons 'expression |gxc[1]#_g304382_|)
                     (cons (cons 'exit |gxc[1]#_g304383_|)
                           (cons (cons 'source |gxc[1]#_g304384_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304180
         (cons (cons 'id |gxc[1]#_g304385_|)
               (cons (cons 'expression |gxc[1]#_g304386_|)
                     (cons (cons 'exit |gxc[1]#_g304387_|)
                           (cons (cons 'source |gxc[1]#_g304388_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304180
         (cons (cons 'id |gxc[1]#_g304345_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304180
         (cons (cons 'id (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304180 '() '22 '#f '#f)
        __obj304180))
    (define |gxc[:0:]#@make-flow-block|
      (let ((__tmp304400
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-block)))
            (__tmp304399
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-block)))
            (__tmp304389
             (cons (cons (let ((__tmp304390 |gxc[1]#_g304392_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304390 'id '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (let ((__tmp304393 |gxc[1]#_g304394_|))
                           (declare (not safe))
                           (gx#datum->syntax__%
                            __tmp304393
                            'expression
                            '#f
                            '#f))
                         (cons (let ((__tmp304395 |gxc[1]#_g304396_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304395
                                  'exit
                                  '#f
                                  '#f))
                               (cons (let ((__tmp304397 |gxc[1]#_g304398_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304397
                                        'source
                                        '#f
                                        '#f))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp304400
         __tmp304399
         __tmp304389)))
    (define |gxc[:0:]#@flow-block-id-set!|
      (let ((__tmp304408
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-id-set!)))
            (__tmp304407
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-block-unchecked-id-set!)))
            (__tmp304401
             (cons (cons (let ((__tmp304402 |gxc[1]#_g304403_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304402 '$obj '#f '#f))
                         (cons (let ((__tmp304404 |gxc[1]#_g304405_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304404 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-block))
                                     '())))
                   (cons (cons (let ((__tmp304406 |gxc[1]#_g304392_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304406 'id '#f '#f))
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
         __tmp304408
         __tmp304407
         __tmp304401)))
    (define |gxc[:0:]#flow-return|
      (let ((__obj304181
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
        (##unchecked-structure-set! __obj304181 'gxc#flow-return::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304181 'flow-return '3 '#f '#f)
        (##unchecked-structure-set! __obj304181 |gxc[1]#_g304409_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '9 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304181 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304181 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304181 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304181 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304181 |gxc[1]#_g304410_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304181 |gxc[1]#_g304411_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304181 |gxc[1]#_g304412_| '16 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj304181 '() '22 '#f '#f)
        __obj304181))
    (define |gxc[:0:]#flow-next|
      (let ((__obj304182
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
        (##unchecked-structure-set! __obj304182 'gxc#flow-next::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304182 'flow-next '3 '#f '#f)
        (##unchecked-structure-set! __obj304182 |gxc[1]#_g304413_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304182 '(target) '7 '#f '#f)
        (##unchecked-structure-set! __obj304182 '(target) '9 '#f '#f)
        (##unchecked-structure-set! __obj304182 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304182 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304182 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304182 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304182 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304182 |gxc[1]#_g304414_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304182 |gxc[1]#_g304415_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304182 |gxc[1]#_g304416_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304182
         (cons (cons 'target |gxc[1]#_g304417_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304182
         (cons (cons 'target |gxc[1]#_g304418_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304182
         (cons (cons 'target |gxc[1]#_g304419_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304182
         (cons (cons 'target |gxc[1]#_g304420_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304182
         (cons (cons 'target |gxc[1]#_g304345_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304182
         (cons (cons 'target (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304182 '() '22 '#f '#f)
        __obj304182))
    (define |gxc[:0:]#@make-flow-next|
      (let ((__tmp304426
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-next)))
            (__tmp304425
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-next)))
            (__tmp304421
             (cons (cons (let ((__tmp304422 |gxc[1]#_g304424_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304422 'target '#f '#f))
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
         __tmp304426
         __tmp304425
         __tmp304421)))
    (define |gxc[:0:]#@flow-next-target-set!|
      (let ((__tmp304434
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-next-target-set!)))
            (__tmp304433
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-next-unchecked-target-set!)))
            (__tmp304427
             (cons (cons (let ((__tmp304428 |gxc[1]#_g304429_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304428 '$obj '#f '#f))
                         (cons (let ((__tmp304430 |gxc[1]#_g304431_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304430 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-next))
                                     '())))
                   (cons (cons (let ((__tmp304432 |gxc[1]#_g304424_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304432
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
         __tmp304434
         __tmp304433
         __tmp304427)))
    (define |gxc[:0:]#flow-branch|
      (let ((__obj304183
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
        (##unchecked-structure-set! __obj304183 'gxc#flow-branch::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304183 'flow-branch '3 '#f '#f)
        (##unchecked-structure-set! __obj304183 |gxc[1]#_g304435_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304183
         '(test consequent alternate join)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304183
         '(test consequent alternate join)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304183 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304183 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304183 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304183 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304183 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304183 |gxc[1]#_g304436_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304183 |gxc[1]#_g304437_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304183 |gxc[1]#_g304438_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304183
         (cons (cons 'test |gxc[1]#_g304439_|)
               (cons (cons 'consequent |gxc[1]#_g304440_|)
                     (cons (cons 'alternate |gxc[1]#_g304441_|)
                           (cons (cons 'join |gxc[1]#_g304442_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304183
         (cons (cons 'test |gxc[1]#_g304443_|)
               (cons (cons 'consequent |gxc[1]#_g304444_|)
                     (cons (cons 'alternate |gxc[1]#_g304445_|)
                           (cons (cons 'join |gxc[1]#_g304446_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304183
         (cons (cons 'test |gxc[1]#_g304447_|)
               (cons (cons 'consequent |gxc[1]#_g304448_|)
                     (cons (cons 'alternate |gxc[1]#_g304449_|)
                           (cons (cons 'join |gxc[1]#_g304450_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304183
         (cons (cons 'test |gxc[1]#_g304451_|)
               (cons (cons 'consequent |gxc[1]#_g304452_|)
                     (cons (cons 'alternate |gxc[1]#_g304453_|)
                           (cons (cons 'join |gxc[1]#_g304454_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304183
         (cons (cons 'alternate |gxc[1]#_g304345_|)
               (cons (cons 'join (list |gxc[1]#_g304456_| |gxc[1]#_g304345_|))
                     (cons (cons 'consequent |gxc[1]#_g304345_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304183
         (cons (cons 'alternate (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
               (cons (cons 'join
                           (list |gxc[1]#_g304457_|
                                 (list |gxc[1]#_g304456_| |gxc[1]#_g304345_|)))
                     (cons (cons 'consequent
                                 (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304183 '() '22 '#f '#f)
        __obj304183))
    (define |gxc[:0:]#@make-flow-branch|
      (let ((__tmp304470
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-branch)))
            (__tmp304469
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-branch)))
            (__tmp304458
             (cons (let ((__tmp304459 |gxc[1]#_g304460_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp304459 'test '#f '#f))
                   (cons (cons (let ((__tmp304461 |gxc[1]#_g304462_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304461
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
                         (cons (cons (let ((__tmp304463 |gxc[1]#_g304464_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304463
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
                               (cons (cons (let ((__tmp304465
                                                  |gxc[1]#_g304466_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp304465
                                              'join
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp304467
                                                        |gxc[1]#_g304457_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp304467
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp304468
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g304456_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp304468 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp304470
         __tmp304469
         __tmp304458)))
    (define |gxc[:0:]#@flow-branch-consequent-set!|
      (let ((__tmp304477
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-consequent-set!)))
            (__tmp304476
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-consequent-set!)))
            (__tmp304471
             (cons (cons (let ((__tmp304472 |gxc[1]#_g304473_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304472 '$obj '#f '#f))
                         (cons (let ((__tmp304474 |gxc[1]#_g304457_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304474 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp304475 |gxc[1]#_g304462_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304475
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
         __tmp304477
         __tmp304476
         __tmp304471)))
    (define |gxc[:0:]#@flow-branch-alternate-set!|
      (let ((__tmp304483
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-alternate-set!)))
            (__tmp304482
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-alternate-set!)))
            (__tmp304478
             (cons (cons (let ((__tmp304479 |gxc[1]#_g304473_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304479 '$obj '#f '#f))
                         (cons (let ((__tmp304480 |gxc[1]#_g304457_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304480 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp304481 |gxc[1]#_g304464_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304481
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
         __tmp304483
         __tmp304482
         __tmp304478)))
    (define |gxc[:0:]#@flow-branch-join-set!|
      (let ((__tmp304491
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-join-set!)))
            (__tmp304490
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-branch-unchecked-join-set!)))
            (__tmp304484
             (cons (cons (let ((__tmp304485 |gxc[1]#_g304473_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304485 '$obj '#f '#f))
                         (cons (let ((__tmp304486 |gxc[1]#_g304457_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304486 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp304487 |gxc[1]#_g304466_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304487
                                  'join
                                  '#f
                                  '#f))
                               (cons (let ((__tmp304488 |gxc[1]#_g304457_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304488
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp304489
                                                        |gxc[1]#_g304456_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp304489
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
         __tmp304491
         __tmp304490
         __tmp304484)))
    (define |gxc[:0:]#flow-abort|
      (let ((__obj304184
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
        (##unchecked-structure-set! __obj304184 'gxc#flow-abort::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304184 'flow-abort '3 '#f '#f)
        (##unchecked-structure-set! __obj304184 |gxc[1]#_g304492_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304184 '(resume) '7 '#f '#f)
        (##unchecked-structure-set! __obj304184 '(resume) '9 '#f '#f)
        (##unchecked-structure-set! __obj304184 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304184 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304184 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304184 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304184 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304184 |gxc[1]#_g304493_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304184 |gxc[1]#_g304494_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304184 |gxc[1]#_g304495_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304184
         (cons (cons 'resume |gxc[1]#_g304496_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304184
         (cons (cons 'resume |gxc[1]#_g304497_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304184
         (cons (cons 'resume |gxc[1]#_g304498_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304184
         (cons (cons 'resume |gxc[1]#_g304499_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304184
         (cons (cons 'resume (list |gxc[1]#_g304501_| |gxc[1]#_g304345_|)) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304184
         (cons (cons 'resume
                     (list |gxc[1]#_g304502_|
                           (list |gxc[1]#_g304501_| |gxc[1]#_g304345_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304184 '() '22 '#f '#f)
        __obj304184))
    (define |gxc[:0:]#@make-flow-abort|
      (let ((__tmp304509
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-abort)))
            (__tmp304508
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-abort)))
            (__tmp304503
             (cons (cons (let ((__tmp304504 |gxc[1]#_g304505_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304504 'resume '#f '#f))
                         (cons (let ((__tmp304506 |gxc[1]#_g304502_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304506 ': '#f '#f))
                               (cons (cons (let ((__tmp304507
                                                  |gxc[1]#_g304501_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp304507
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
         __tmp304509
         __tmp304508
         __tmp304503)))
    (define |gxc[:0:]#@flow-abort-resume-set!|
      (let ((__tmp304518
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-abort-resume-set!)))
            (__tmp304517
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-abort-unchecked-resume-set!)))
            (__tmp304510
             (cons (cons (let ((__tmp304511 |gxc[1]#_g304512_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304511 '$obj '#f '#f))
                         (cons (let ((__tmp304513 |gxc[1]#_g304502_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304513 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-abort))
                                     '())))
                   (cons (cons (let ((__tmp304514 |gxc[1]#_g304505_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304514
                                  'resume
                                  '#f
                                  '#f))
                               (cons (let ((__tmp304515 |gxc[1]#_g304502_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304515
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp304516
                                                        |gxc[1]#_g304501_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp304516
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
         __tmp304518
         __tmp304517
         __tmp304510)))
    (define |gxc[:0:]#@flow-block-normal-successors|
      (let ((__tmp304521
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-normal-successors)))
            (__tmp304520
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-block-normal-successors)))
            (__tmp304519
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
         __tmp304521
         __tmp304520
         __tmp304519)))
    (define |gxc[:0:]#@flow-graph->syntax|
      (let ((__tmp304524
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph->syntax)))
            (__tmp304523
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph->syntax)))
            (__tmp304522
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
         __tmp304524
         __tmp304523
         __tmp304522)))
    (define |gxc[:0:]#@verify-flow-graph|
      (let ((__tmp304527
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-graph)))
            (__tmp304526
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-graph)))
            (__tmp304525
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
         __tmp304527
         __tmp304526
         __tmp304525)))
    (define |gxc[:0:]#flow-value|
      (let ((__obj304185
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
        (##unchecked-structure-set! __obj304185 'gxc#flow-value::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304185 'flow-value '3 '#f '#f)
        (##unchecked-structure-set! __obj304185 |gxc[1]#_g304528_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304185 '(id) '7 '#f '#f)
        (##unchecked-structure-set! __obj304185 '(id) '9 '#f '#f)
        (##unchecked-structure-set! __obj304185 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304185 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304185 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj304185 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304185 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304185 |gxc[1]#_g304529_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304185 |gxc[1]#_g304530_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304185 |gxc[1]#_g304531_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304185
         (cons (cons 'id |gxc[1]#_g304532_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304185
         (cons (cons 'id |gxc[1]#_g304533_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304185
         (cons (cons 'id |gxc[1]#_g304534_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304185
         (cons (cons 'id |gxc[1]#_g304535_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304185
         (cons (cons 'id |gxc[1]#_g304345_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304185
         (cons (cons 'id (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304185 '() '22 '#f '#f)
        __obj304185))
    (define |gxc[:0:]#@make-flow-value|
      (let ((__tmp304541
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value)))
            (__tmp304540
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value)))
            (__tmp304536
             (cons (cons (let ((__tmp304537 |gxc[1]#_g304539_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304537 'id '#f '#f))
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
         __tmp304541
         __tmp304540
         __tmp304536)))
    (define |gxc[:0:]#@flow-value-id-set!|
      (let ((__tmp304549
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-id-set!)))
            (__tmp304548
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-unchecked-id-set!)))
            (__tmp304542
             (cons (cons (let ((__tmp304543 |gxc[1]#_g304544_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304543 '$obj '#f '#f))
                         (cons (let ((__tmp304545 |gxc[1]#_g304546_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304545 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-value))
                                     '())))
                   (cons (cons (let ((__tmp304547 |gxc[1]#_g304539_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304547 'id '#f '#f))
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
         __tmp304549
         __tmp304548
         __tmp304542)))
    (define |gxc[:0:]#flow-bundle|
      (let ((__obj304186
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
        (##unchecked-structure-set! __obj304186 'gxc#flow-bundle::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304186 'flow-bundle '3 '#f '#f)
        (##unchecked-structure-set! __obj304186 |gxc[1]#_g304550_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304186 '(block) '7 '#f '#f)
        (##unchecked-structure-set! __obj304186 '(id block) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304186
         (cons |gxc[1]#_g304528_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304186 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304186 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304186 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304186 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304186 |gxc[1]#_g304551_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304186 |gxc[1]#_g304552_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304186 |gxc[1]#_g304553_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304186
         (cons (cons 'block |gxc[1]#_g304554_|)
               (cons (cons 'id |gxc[1]#_g304555_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304186
         (cons (cons 'block |gxc[1]#_g304556_|)
               (cons (cons 'id |gxc[1]#_g304557_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304186
         (cons (cons 'block |gxc[1]#_g304558_|)
               (cons (cons 'id |gxc[1]#_g304559_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304186
         (cons (cons 'block |gxc[1]#_g304560_|)
               (cons (cons 'id |gxc[1]#_g304561_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304186
         (cons (cons 'block |gxc[1]#_g304345_|)
               (cons (cons 'id |gxc[1]#_g304345_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304186
         (cons (cons 'block (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
               (cons (cons 'id (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304186 '() '22 '#f '#f)
        __obj304186))
    (define |gxc[:0:]#@make-flow-bundle|
      (let ((__tmp304569
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-bundle)))
            (__tmp304568
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-bundle)))
            (__tmp304562
             (cons (cons (let ((__tmp304563 |gxc[1]#_g304565_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304563 'id '#f '#f))
                         (cons |gxc[1]#_g304346_|
                               (cons |gxc[1]#_g304345_| '())))
                   (cons (cons (let ((__tmp304566 |gxc[1]#_g304567_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304566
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
         __tmp304569
         __tmp304568
         __tmp304562)))
    (define |gxc[:0:]#@flow-bundle-block-set!|
      (let ((__tmp304577
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-block-set!)))
            (__tmp304576
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-block-set!)))
            (__tmp304570
             (cons (cons (let ((__tmp304571 |gxc[1]#_g304572_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304571 '$obj '#f '#f))
                         (cons (let ((__tmp304573 |gxc[1]#_g304574_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304573 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp304575 |gxc[1]#_g304567_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304575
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
         __tmp304577
         __tmp304576
         __tmp304570)))
    (define |gxc[:0:]#@flow-bundle-id-set!|
      (let ((__tmp304583
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-id-set!)))
            (__tmp304582
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-id-set!)))
            (__tmp304578
             (cons (cons (let ((__tmp304579 |gxc[1]#_g304572_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304579 '$obj '#f '#f))
                         (cons (let ((__tmp304580 |gxc[1]#_g304574_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304580 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp304581 |gxc[1]#_g304565_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304581 'id '#f '#f))
                               (cons |gxc[1]#_g304346_|
                                     (cons |gxc[1]#_g304345_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp304583
         __tmp304582
         __tmp304578)))
    (define |gxc[:0:]#flow-value-join|
      (let ((__obj304187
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
         __obj304187
         'gxc#flow-value-join::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304187 'flow-value-join '3 '#f '#f)
        (##unchecked-structure-set! __obj304187 |gxc[1]#_g304584_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304187 '(branch inputs) '7 '#f '#f)
        (##unchecked-structure-set! __obj304187 '(id branch inputs) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304187
         (cons |gxc[1]#_g304528_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304187 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304187 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304187 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304187 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304187 |gxc[1]#_g304585_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304187 |gxc[1]#_g304586_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304187 |gxc[1]#_g304587_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304187
         (cons (cons 'branch |gxc[1]#_g304588_|)
               (cons (cons 'inputs |gxc[1]#_g304589_|)
                     (cons (cons 'id |gxc[1]#_g304590_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304187
         (cons (cons 'branch |gxc[1]#_g304591_|)
               (cons (cons 'inputs |gxc[1]#_g304592_|)
                     (cons (cons 'id |gxc[1]#_g304593_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304187
         (cons (cons 'branch |gxc[1]#_g304594_|)
               (cons (cons 'inputs |gxc[1]#_g304595_|)
                     (cons (cons 'id |gxc[1]#_g304596_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304187
         (cons (cons 'branch |gxc[1]#_g304597_|)
               (cons (cons 'inputs |gxc[1]#_g304598_|)
                     (cons (cons 'id |gxc[1]#_g304599_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304187
         (cons (cons 'inputs |gxc[1]#_g304344_|)
               (cons (cons 'branch |gxc[1]#_g304345_|)
                     (cons (cons 'id |gxc[1]#_g304345_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304187
         (cons (cons 'inputs (list |gxc[1]#_g304346_| |gxc[1]#_g304344_|))
               (cons (cons 'branch
                           (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
                     (cons (cons 'id
                                 (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304187 '() '22 '#f '#f)
        __obj304187))
    (define |gxc[:0:]#@make-flow-value-join|
      (let ((__tmp304609
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-join)))
            (__tmp304608
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-join)))
            (__tmp304600
             (cons (cons (let ((__tmp304601 |gxc[1]#_g304603_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304601 'id '#f '#f))
                         (cons |gxc[1]#_g304346_|
                               (cons |gxc[1]#_g304345_| '())))
                   (cons (cons (let ((__tmp304604 |gxc[1]#_g304605_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304604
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
                         (cons (cons (let ((__tmp304606 |gxc[1]#_g304607_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304606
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
         __tmp304609
         __tmp304608
         __tmp304600)))
    (define |gxc[:0:]#@flow-value-join-branch-set!|
      (let ((__tmp304617
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-branch-set!)))
            (__tmp304616
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-branch-set!)))
            (__tmp304610
             (cons (cons (let ((__tmp304611 |gxc[1]#_g304612_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304611 '$obj '#f '#f))
                         (cons (let ((__tmp304613 |gxc[1]#_g304614_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304613 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp304615 |gxc[1]#_g304605_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304615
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
         __tmp304617
         __tmp304616
         __tmp304610)))
    (define |gxc[:0:]#@flow-value-join-inputs-set!|
      (let ((__tmp304623
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-inputs-set!)))
            (__tmp304622
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-inputs-set!)))
            (__tmp304618
             (cons (cons (let ((__tmp304619 |gxc[1]#_g304612_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304619 '$obj '#f '#f))
                         (cons (let ((__tmp304620 |gxc[1]#_g304614_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304620 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp304621 |gxc[1]#_g304607_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304621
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
         __tmp304623
         __tmp304622
         __tmp304618)))
    (define |gxc[:0:]#@flow-value-join-id-set!|
      (let ((__tmp304629
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-id-set!)))
            (__tmp304628
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-join-unchecked-id-set!)))
            (__tmp304624
             (cons (cons (let ((__tmp304625 |gxc[1]#_g304612_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304625 '$obj '#f '#f))
                         (cons (let ((__tmp304626 |gxc[1]#_g304614_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304626 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp304627 |gxc[1]#_g304603_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304627 'id '#f '#f))
                               (cons |gxc[1]#_g304346_|
                                     (cons |gxc[1]#_g304345_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp304629
         __tmp304628
         __tmp304624)))
    (define |gxc[:0:]#flow-value-input|
      (let ((__obj304188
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
         __obj304188
         'gxc#flow-value-input::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304188 'flow-value-input '3 '#f '#f)
        (##unchecked-structure-set! __obj304188 |gxc[1]#_g304630_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304188 '(arm value) '7 '#f '#f)
        (##unchecked-structure-set! __obj304188 '(arm value) '9 '#f '#f)
        (##unchecked-structure-set! __obj304188 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304188 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304188 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304188 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304188 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304188 |gxc[1]#_g304631_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304188 |gxc[1]#_g304632_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304188 |gxc[1]#_g304633_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304188
         (cons (cons 'arm |gxc[1]#_g304634_|)
               (cons (cons 'value |gxc[1]#_g304635_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304188
         (cons (cons 'arm |gxc[1]#_g304636_|)
               (cons (cons 'value |gxc[1]#_g304637_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304188
         (cons (cons 'arm |gxc[1]#_g304638_|)
               (cons (cons 'value |gxc[1]#_g304639_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304188
         (cons (cons 'arm |gxc[1]#_g304640_|)
               (cons (cons 'value |gxc[1]#_g304641_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304188
         (cons (cons 'value |gxc[1]#_g304345_|)
               (cons (cons 'arm |gxc[1]#_g304345_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304188
         (cons (cons 'value (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
               (cons (cons 'arm (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304188 '() '22 '#f '#f)
        __obj304188))
    (define |gxc[:0:]#@make-flow-value-input|
      (let ((__tmp304649
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-input)))
            (__tmp304648
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-input)))
            (__tmp304642
             (cons (cons (let ((__tmp304643 |gxc[1]#_g304645_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304643 'arm '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp304646 |gxc[1]#_g304647_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304646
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
         __tmp304649
         __tmp304648
         __tmp304642)))
    (define |gxc[:0:]#@flow-value-input-arm-set!|
      (let ((__tmp304657
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-arm-set!)))
            (__tmp304656
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-arm-set!)))
            (__tmp304650
             (cons (cons (let ((__tmp304651 |gxc[1]#_g304652_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304651 '$obj '#f '#f))
                         (cons (let ((__tmp304653 |gxc[1]#_g304654_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304653 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp304655 |gxc[1]#_g304645_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304655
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
         __tmp304657
         __tmp304656
         __tmp304650)))
    (define |gxc[:0:]#@flow-value-input-value-set!|
      (let ((__tmp304663
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-value-set!)))
            (__tmp304662
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-value-set!)))
            (__tmp304658
             (cons (cons (let ((__tmp304659 |gxc[1]#_g304652_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304659 '$obj '#f '#f))
                         (cons (let ((__tmp304660 |gxc[1]#_g304654_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304660 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp304661 |gxc[1]#_g304647_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304661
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
         __tmp304663
         __tmp304662
         __tmp304658)))
    (define |gxc[:0:]#flow-discard|
      (let ((__obj304189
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
         __obj304189
         'gxc#flow-discard::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304189 'flow-discard '3 '#f '#f)
        (##unchecked-structure-set! __obj304189 |gxc[1]#_g304664_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304189 '(value target) '7 '#f '#f)
        (##unchecked-structure-set! __obj304189 '(value target) '9 '#f '#f)
        (##unchecked-structure-set! __obj304189 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304189 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304189 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304189 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304189 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304189 |gxc[1]#_g304665_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304189 |gxc[1]#_g304666_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304189 |gxc[1]#_g304667_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304189
         (cons (cons 'value |gxc[1]#_g304668_|)
               (cons (cons 'target |gxc[1]#_g304669_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304189
         (cons (cons 'value |gxc[1]#_g304670_|)
               (cons (cons 'target |gxc[1]#_g304671_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304189
         (cons (cons 'value |gxc[1]#_g304672_|)
               (cons (cons 'target |gxc[1]#_g304673_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304189
         (cons (cons 'value |gxc[1]#_g304674_|)
               (cons (cons 'target |gxc[1]#_g304675_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304189
         (cons (cons 'value |gxc[1]#_g304345_|)
               (cons (cons 'target |gxc[1]#_g304345_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304189
         (cons (cons 'value (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
               (cons (cons 'target
                           (list |gxc[1]#_g304346_| |gxc[1]#_g304345_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304189 '() '22 '#f '#f)
        __obj304189))
    (define |gxc[:0:]#@make-flow-discard|
      (let ((__tmp304683
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-discard)))
            (__tmp304682
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-discard)))
            (__tmp304676
             (cons (cons (let ((__tmp304677 |gxc[1]#_g304679_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304677 'value '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp304680 |gxc[1]#_g304681_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304680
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
         __tmp304683
         __tmp304682
         __tmp304676)))
    (define |gxc[:0:]#@flow-discard-value-set!|
      (let ((__tmp304691
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-value-set!)))
            (__tmp304690
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-value-set!)))
            (__tmp304684
             (cons (cons (let ((__tmp304685 |gxc[1]#_g304686_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304685 '$obj '#f '#f))
                         (cons (let ((__tmp304687 |gxc[1]#_g304688_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304687 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp304689 |gxc[1]#_g304679_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304689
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
         __tmp304691
         __tmp304690
         __tmp304684)))
    (define |gxc[:0:]#@flow-discard-target-set!|
      (let ((__tmp304697
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-target-set!)))
            (__tmp304696
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-target-set!)))
            (__tmp304692
             (cons (cons (let ((__tmp304693 |gxc[1]#_g304686_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304693 '$obj '#f '#f))
                         (cons (let ((__tmp304694 |gxc[1]#_g304688_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304694 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp304695 |gxc[1]#_g304681_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304695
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
         __tmp304697
         __tmp304696
         __tmp304692)))
    (define |gxc[:0:]#flow-values|
      (let ((__obj304190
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
        (##unchecked-structure-set! __obj304190 'gxc#flow-values::t '2 '#f '#f)
        (##unchecked-structure-set! __obj304190 'flow-values '3 '#f '#f)
        (##unchecked-structure-set! __obj304190 |gxc[1]#_g304698_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304190
         '(graph definitions discards result)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304190
         '(graph definitions discards result)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304190 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304190 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304190 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304190 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304190 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304190 |gxc[1]#_g304699_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304190 |gxc[1]#_g304700_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304190 |gxc[1]#_g304701_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304190
         (cons (cons 'graph |gxc[1]#_g304702_|)
               (cons (cons 'definitions |gxc[1]#_g304703_|)
                     (cons (cons 'discards |gxc[1]#_g304704_|)
                           (cons (cons 'result |gxc[1]#_g304705_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304190
         (cons (cons 'graph |gxc[1]#_g304706_|)
               (cons (cons 'definitions |gxc[1]#_g304707_|)
                     (cons (cons 'discards |gxc[1]#_g304708_|)
                           (cons (cons 'result |gxc[1]#_g304709_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304190
         (cons (cons 'graph |gxc[1]#_g304710_|)
               (cons (cons 'definitions |gxc[1]#_g304711_|)
                     (cons (cons 'discards |gxc[1]#_g304712_|)
                           (cons (cons 'result |gxc[1]#_g304713_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304190
         (cons (cons 'graph |gxc[1]#_g304714_|)
               (cons (cons 'definitions |gxc[1]#_g304715_|)
                     (cons (cons 'discards |gxc[1]#_g304716_|)
                           (cons (cons 'result |gxc[1]#_g304717_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304190
         (cons (cons 'definitions |gxc[1]#_g304344_|)
               (cons (cons 'graph |gxc[1]#_g304332_|)
                     (cons (cons 'discards |gxc[1]#_g304344_|)
                           (cons (cons 'result
                                       (list |gxc[1]#_g304719_|
                                             |gxc[1]#_g304345_|))
                                 '()))))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304190
         (cons (cons 'definitions (list |gxc[1]#_g304346_| |gxc[1]#_g304344_|))
               (cons (cons 'graph (list |gxc[1]#_g304346_| |gxc[1]#_g304332_|))
                     (cons (cons 'discards
                                 (list |gxc[1]#_g304346_| |gxc[1]#_g304344_|))
                           (cons (cons 'result
                                       (list |gxc[1]#_g304720_|
                                             (list |gxc[1]#_g304719_|
                                                   |gxc[1]#_g304345_|)))
                                 '()))))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304190 '() '22 '#f '#f)
        __obj304190))
    (define |gxc[:0:]#@make-flow-values|
      (let ((__tmp304733
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-values)))
            (__tmp304732
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-values)))
            (__tmp304721
             (cons (cons (let ((__tmp304722 |gxc[1]#_g304723_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304722 'graph '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp304724 |gxc[1]#_g304725_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304724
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
                         (cons (cons (let ((__tmp304726 |gxc[1]#_g304727_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304726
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
                               (cons (cons (let ((__tmp304728
                                                  |gxc[1]#_g304729_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp304728
                                              'result
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp304730
                                                        |gxc[1]#_g304720_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp304730
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp304731
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g304719_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp304731 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp304733
         __tmp304732
         __tmp304721)))
    (define |gxc[:0:]#@flow-values-graph-set!|
      (let ((__tmp304740
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-graph-set!)))
            (__tmp304739
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-graph-set!)))
            (__tmp304734
             (cons (cons (let ((__tmp304735 |gxc[1]#_g304736_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304735 '$obj '#f '#f))
                         (cons (let ((__tmp304737 |gxc[1]#_g304720_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304737 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp304738 |gxc[1]#_g304723_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304738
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
         __tmp304740
         __tmp304739
         __tmp304734)))
    (define |gxc[:0:]#@flow-values-definitions-set!|
      (let ((__tmp304746
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-definitions-set!)))
            (__tmp304745
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-definitions-set!)))
            (__tmp304741
             (cons (cons (let ((__tmp304742 |gxc[1]#_g304736_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304742 '$obj '#f '#f))
                         (cons (let ((__tmp304743 |gxc[1]#_g304720_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304743 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp304744 |gxc[1]#_g304725_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304744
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
         __tmp304746
         __tmp304745
         __tmp304741)))
    (define |gxc[:0:]#@flow-values-discards-set!|
      (let ((__tmp304752
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-discards-set!)))
            (__tmp304751
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-discards-set!)))
            (__tmp304747
             (cons (cons (let ((__tmp304748 |gxc[1]#_g304736_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304748 '$obj '#f '#f))
                         (cons (let ((__tmp304749 |gxc[1]#_g304720_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304749 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp304750 |gxc[1]#_g304727_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304750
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
         __tmp304752
         __tmp304751
         __tmp304747)))
    (define |gxc[:0:]#@flow-values-result-set!|
      (let ((__tmp304760
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-result-set!)))
            (__tmp304759
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-result-set!)))
            (__tmp304753
             (cons (cons (let ((__tmp304754 |gxc[1]#_g304736_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304754 '$obj '#f '#f))
                         (cons (let ((__tmp304755 |gxc[1]#_g304720_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304755 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp304756 |gxc[1]#_g304729_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304756
                                  'result
                                  '#f
                                  '#f))
                               (cons (let ((__tmp304757 |gxc[1]#_g304720_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304757
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp304758
                                                        |gxc[1]#_g304719_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp304758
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
         __tmp304760
         __tmp304759
         __tmp304753)))
    (define |gxc[:0:]#@fold-flow-values|
      (let ((__tmp304763
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fold-flow-values)))
            (__tmp304762
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fold-flow-values)))
            (__tmp304761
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
         __tmp304763
         __tmp304762
         __tmp304761)))
    (define |gxc[:0:]#@flow-value-inputs|
      (let ((__tmp304766
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-inputs)))
            (__tmp304765
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-inputs)))
            (__tmp304764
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
         __tmp304766
         __tmp304765
         __tmp304764)))
    (define |gxc[:0:]#@flow-value-input-pairs|
      (let ((__tmp304769
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-pairs)))
            (__tmp304768
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-input-pairs)))
            (__tmp304767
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
         __tmp304769
         __tmp304768
         __tmp304767)))
    (define |gxc[:0:]#@flow-graph-values|
      (let ((__tmp304772
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-values)))
            (__tmp304771
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph-values)))
            (__tmp304770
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
         __tmp304772
         __tmp304771
         __tmp304770)))
    (define |gxc[:0:]#@verify-flow-values|
      (let ((__tmp304775
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-values)))
            (__tmp304774
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-values)))
            (__tmp304773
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
         __tmp304775
         __tmp304774
         __tmp304773)))
    (define |gxc[:0:]#@flow-values->syntax|
      (let ((__tmp304778
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values->syntax)))
            (__tmp304777
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-values->syntax)))
            (__tmp304776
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
         __tmp304778
         __tmp304777
         __tmp304776)))
    (define |gxc[:0:]#flow-analysis|
      (let ((__obj304192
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
         __obj304192
         'gxc#flow-analysis::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304192 'flow-analysis '3 '#f '#f)
        (##unchecked-structure-set! __obj304192 |gxc[1]#_g304779_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj304192
         '(entries exits normal)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304192
         '(entries exits normal)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj304192 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj304192 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj304192 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304192 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304192 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304192 |gxc[1]#_g304780_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304192 |gxc[1]#_g304781_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304192 |gxc[1]#_g304782_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj304192
         (cons (cons 'entries |gxc[1]#_g304783_|)
               (cons (cons 'exits |gxc[1]#_g304784_|)
                     (cons (cons 'normal |gxc[1]#_g304785_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304192
         (cons (cons 'entries |gxc[1]#_g304786_|)
               (cons (cons 'exits |gxc[1]#_g304787_|)
                     (cons (cons 'normal |gxc[1]#_g304788_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304192
         (cons (cons 'entries |gxc[1]#_g304789_|)
               (cons (cons 'exits |gxc[1]#_g304790_|)
                     (cons (cons 'normal |gxc[1]#_g304791_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304192
         (cons (cons 'entries |gxc[1]#_g304792_|)
               (cons (cons 'exits |gxc[1]#_g304793_|)
                     (cons (cons 'normal |gxc[1]#_g304794_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304192
         (cons (cons 'exits |gxc[1]#_g304795_|)
               (cons (cons 'entries |gxc[1]#_g304795_|)
                     (cons (cons 'normal
                                 (list |gxc[1]#_g304797_| |gxc[1]#_g304344_|))
                           '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304192
         (cons (cons 'exits (list |gxc[1]#_g304346_| |gxc[1]#_g304795_|))
               (cons (cons 'entries
                           (list |gxc[1]#_g304346_| |gxc[1]#_g304795_|))
                     (cons (cons 'normal
                                 (list |gxc[1]#_g304798_|
                                       (list |gxc[1]#_g304797_|
                                             |gxc[1]#_g304344_|)))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj304192 '() '22 '#f '#f)
        __obj304192))
    (define |gxc[:0:]#@make-flow-analysis|
      (let ((__tmp304809
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-analysis)))
            (__tmp304808
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-analysis)))
            (__tmp304799
             (cons (cons (let ((__tmp304800 |gxc[1]#_g304801_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304800 'entries '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'HashTable))
                                     '())))
                   (cons (cons (let ((__tmp304802 |gxc[1]#_g304803_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304802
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
                         (cons (cons (let ((__tmp304804 |gxc[1]#_g304805_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304804
                                        'normal
                                        '#f
                                        '#f))
                                     (cons (let ((__tmp304806
                                                  |gxc[1]#_g304798_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp304806
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons (let ((__tmp304807
                                                              |gxc[1]#_g304797_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp304807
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
         __tmp304809
         __tmp304808
         __tmp304799)))
    (define |gxc[:0:]#@flow-analysis-entries-set!|
      (let ((__tmp304816
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-entries-set!)))
            (__tmp304815
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-entries-set!)))
            (__tmp304810
             (cons (cons (let ((__tmp304811 |gxc[1]#_g304812_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304811 '$obj '#f '#f))
                         (cons (let ((__tmp304813 |gxc[1]#_g304798_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304813 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp304814 |gxc[1]#_g304801_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304814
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
         __tmp304816
         __tmp304815
         __tmp304810)))
    (define |gxc[:0:]#@flow-analysis-exits-set!|
      (let ((__tmp304822
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-exits-set!)))
            (__tmp304821
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-analysis-unchecked-exits-set!)))
            (__tmp304817
             (cons (cons (let ((__tmp304818 |gxc[1]#_g304812_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304818 '$obj '#f '#f))
                         (cons (let ((__tmp304819 |gxc[1]#_g304798_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304819 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp304820 |gxc[1]#_g304803_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304820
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
         __tmp304822
         __tmp304821
         __tmp304817)))
    (define |gxc[:0:]#@flow-analysis-normal-set!|
      (let ((__tmp304830
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-normal-set!)))
            (__tmp304829
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-normal-set!)))
            (__tmp304823
             (cons (cons (let ((__tmp304824 |gxc[1]#_g304812_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp304824 '$obj '#f '#f))
                         (cons (let ((__tmp304825 |gxc[1]#_g304798_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp304825 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp304826 |gxc[1]#_g304805_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp304826
                                  'normal
                                  '#f
                                  '#f))
                               (cons (let ((__tmp304827 |gxc[1]#_g304798_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp304827
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp304828
                                                        |gxc[1]#_g304797_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp304828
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
         __tmp304830
         __tmp304829
         __tmp304823)))
    (define |gxc[:0:]#@analyze-flow-graph|
      (let ((__tmp304833
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'analyze-flow-graph)))
            (__tmp304832
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__analyze-flow-graph)))
            (__tmp304831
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
         __tmp304833
         __tmp304832
         __tmp304831)))
    (define |gxc[:0:]#::flow-roundtrip|
      (let ((__obj304197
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
         __obj304197
         'gxc#::flow-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj304197 '::flow-roundtrip '3 '#f '#f)
        (##unchecked-structure-set! __obj304197 |gxc[1]#_g304834_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304197
         (cons |gxc[1]#_g304835_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304197 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj304197 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304197 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304197 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304197 |gxc[1]#_g304836_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304197 |gxc[1]#_g304837_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304197 |gxc[1]#_g304838_| '16 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj304197 '() '22 '#f '#f)
        __obj304197))
    (define |gxc[:0:]#::flow-values-roundtrip|
      (let ((__obj304199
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
         __obj304199
         'gxc#::flow-values-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj304199
         '::flow-values-roundtrip
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj304199 |gxc[1]#_g304839_| '5 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj304199
         (cons |gxc[1]#_g304835_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj304199 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj304199 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj304199 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj304199 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj304199 |gxc[1]#_g304840_| '4 '#f '#f)
        (##unchecked-structure-set! __obj304199 |gxc[1]#_g304841_| '15 '#f '#f)
        (##unchecked-structure-set! __obj304199 |gxc[1]#_g304842_| '16 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj304199 '() '22 '#f '#f)
        __obj304199))))
