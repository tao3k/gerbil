(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g375368_|
    (##structure
     gx#syntax-quote::t
     'proof-effect
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375369_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj372167%_)
       (procedures . _%procedures372169%_)
       (name . _%name372223%_)
       (relations . _%relations372280%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375370_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375369_|)
     #f))
  (define |gxc[1]#_g375371_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375372_|
    (##structure
     gx#syntax-quote::t
     'relations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375369_|)
     #f))
  (define |gxc[1]#_g375373_|
    (##structure
     gx#syntax-quote::t
     'procedures
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375369_|)
     #f))
  (define |gxc[1]#_g375374_|
    (##structure
     gx#syntax-quote::t
     '::mentions-effect
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375375_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj371616%_)
       (policy . _%policy371618%_)
       ($%policy371720 . _%$%policy371720371725%_)
       ($%policy371674 . _%$%policy371674371679%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375376_|
    (##structure
     gx#syntax-quote::t
     'policy
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375375_|)
     #f))
  (define |gxc[1]#_g375377_|
    (gx#core-deserialize-mark
     '(0 (self . _%self371597%_) (stx . _%stx371512%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375378_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375377_|)
     #f))
  (define |gxc[1]#_g375379_|
    (##structure
     gx#syntax-quote::t
     'policy
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375380_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375377_|)
     #f))
  (define |gxc[1]#_g375381_|
    (##structure
     gx#syntax-quote::t
     '::effect-dependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375382_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj370905%_)
       ($%note371021 . _%$%note371021371028%_)
       ($%refer371020 . _%$%refer371020371026%_)
       (refer . _%refer370964%_)
       ($%note371079 . _%$%note371079371086%_)
       ($%refer371078 . _%$%refer371078371084%_)
       (note . _%note370907%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375383_|
    (##structure
     gx#syntax-quote::t
     'refer
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375382_|)
     #f))
  (define |gxc[1]#_g375384_|
    (##structure
     gx#syntax-quote::t
     'note
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375382_|)
     #f))
  (define |gxc[1]#_g375385_|
    (gx#core-deserialize-mark
     '(0 (self . _%self370886%_) (stx . _%stx370774%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375386_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375385_|)
     #f))
  (define |gxc[1]#_g375387_|
    (##structure
     gx#syntax-quote::t
     'refer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375388_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375385_|)
     #f))
  (define |gxc[1]#_g375389_|
    (##structure
     gx#syntax-quote::t
     'note
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375390_|
    (##structure
     gx#syntax-quote::t
     '::predicate-operand
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375391_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj367772%_)
       (lookup . _%lookup367774%_)
       ($%lookup367876 . _%$%lookup367876367881%_)
       ($%lookup367830 . _%$%lookup367830367835%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375392_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375391_|)
     #f))
  (define |gxc[1]#_g375393_|
    (gx#core-deserialize-mark
     '(0 (self . _%self367753%_) (stx . _%stx367668%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375394_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375393_|)
     #f))
  (define |gxc[1]#_g375395_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375396_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375393_|)
     #f))
  (define |gxc[1]#_g375397_|
    (##structure
     gx#syntax-quote::t
     '::predicate-term
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375398_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj367261%_)
       ($%operations367382 . _%$%operations367382367389%_)
       (lookup . _%lookup367263%_)
       ($%operations367445 . _%$%operations367445367452%_)
       ($%lookup367444 . _%$%lookup367444367450%_)
       (operations . _%operations367320%_)
       ($%lookup367381 . _%$%lookup367381367387%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375399_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375398_|)
     #f))
  (define |gxc[1]#_g375400_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375398_|)
     #f))
  (define |gxc[1]#_g375401_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375398_|)
     #f))
  (define |gxc[1]#_g375402_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375398_|)
     #f))
  (define |gxc[1]#_g375403_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375404_|
    (gx#core-deserialize-mark
     '(0 (self . _%self367242%_) (stx . _%stx367120%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375405_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375404_|)
     #f))
  (define |gxc[1]#_g375406_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375404_|)
     #f))
  (define |gxc[1]#_g375407_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375408_|
    (##structure
     gx#syntax-quote::t
     '::predicate-conjuncts
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375409_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj366444%_)
       ($%operations366622 . _%$%operations366622366630%_)
       (call-atoms . _%call-atoms366565%_)
       ($%lookup366623 . _%$%lookup366623366632%_)
       ($%call-atoms366696 . _%$%call-atoms366696366703%_)
       (lookup . _%lookup366446%_)
       (operations . _%operations366503%_)
       ($%operations366697 . _%$%operations366697366705%_)
       ($%lookup366698 . _%$%lookup366698366707%_)
       ($%call-atoms366621 . _%$%call-atoms366621366628%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375410_|
    (##structure
     gx#syntax-quote::t
     'call-atoms
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375409_|)
     #f))
  (define |gxc[1]#_g375411_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375409_|)
     #f))
  (define |gxc[1]#_g375412_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375409_|)
     #f))
  (define |gxc[1]#_g375413_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375409_|)
     #f))
  (define |gxc[1]#_g375414_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375409_|)
     #f))
  (define |gxc[1]#_g375415_|
    (gx#core-deserialize-mark
     '(0 (self . _%self366425%_) (stx . _%stx366276%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375416_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375415_|)
     #f))
  (define |gxc[1]#_g375417_|
    (##structure
     gx#syntax-quote::t
     'call-atoms
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375418_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375415_|)
     #f))
  (define |gxc[1]#_g375419_|
    (##structure
     gx#syntax-quote::t
     '::predicate-arms
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375420_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj364013%_)
       ($%operations364068 . _%$%operations364068364073%_)
       ($%operations364111 . _%$%operations364111364116%_)
       (operations . _%operations364015%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375421_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375420_|)
     #f))
  (define |gxc[1]#_g375422_|
    (gx#core-deserialize-mark
     '(0 (self . _%self363994%_) (stx . _%stx363915%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375423_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375422_|)
     #f))
  (define |gxc[1]#_g375424_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375422_|)
     #f))
  (define |gxc[1]#_g375425_|
    (##structure
     gx#syntax-quote::t
     '::proof-result-reference
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375426_|
    (##structure
     gx#syntax-quote::t
     '::result-predicate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375427_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj363235%_)
       ($%results363290 . _%$%results363290363295%_)
       ($%results363333 . _%$%results363333363338%_)
       (results . _%results363237%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375428_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375427_|)
     #f))
  (define |gxc[1]#_g375429_|
    (gx#core-deserialize-mark
     '(0 (self . _%self363216%_) (stx . _%stx363137%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375430_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375429_|)
     #f))
  (define |gxc[1]#_g375431_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375432_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375429_|)
     #f))
  (define |gxc[1]#_g375433_|
    (##structure
     gx#syntax-quote::t
     '::collect-source-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375434_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj361754%_)
       (visit . _%visit361756%_)
       ($%writes361977 . _%$%writes361977361989%_)
       (loops . _%loops362002%_)
       ($%loops362058 . _%$%loops362058362071%_)
       ($%loops361978 . _%$%loops361978361991%_)
       ($%calls362056 . _%$%calls362056362067%_)
       (writes . _%writes361813%_)
       ($%writes362057 . _%$%writes362057362069%_)
       ($%seen361975 . _%$%seen361975361985%_)
       (seen . _%seen361921%_)
       ($%visit362054 . _%$%visit362054362063%_)
       (calls . _%calls361867%_)
       ($%visit361974 . _%$%visit361974361983%_)
       ($%seen362055 . _%$%seen362055362065%_)
       ($%calls361976 . _%$%calls361976361987%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375435_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375434_|)
     #f))
  (define |gxc[1]#_g375436_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gxc[1]#_g375437_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gxc[1]#_g375438_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gxc[1]#_g375439_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375434_|)
     #f))
  (define |gxc[1]#_g375440_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375434_|)
     #f))
  (define |gxc[1]#_g375441_|
    (##structure
     gx#syntax-quote::t
     'writes
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375434_|)
     #f))
  (define |gxc[1]#_g375442_|
    (##structure
     gx#syntax-quote::t
     'loops
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375434_|)
     #f))
  (define |gxc[1]#_g375443_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375444_|
    (gx#core-deserialize-mark
     '(0 (self . _%self361735%_) (stx . _%stx361583%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375445_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375444_|)
     #f))
  (define |gxc[1]#_g375446_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375447_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375444_|)
     #f))
  (define |gxc[1]#_g375448_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375449_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375450_|
    (##structure
     gx#syntax-quote::t
     'writes
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375451_|
    (##structure
     gx#syntax-quote::t
     '::argument-escape
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375452_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj359640%_)
       ($%escape359696 . _%$%escape359696359705%_)
       (rules . _%rules359642%_)
       ($%invoke359697 . _%$%invoke359697359707%_)
       (escape . _%escape359715%_)
       ($%escape359760 . _%$%escape359760359769%_)
       ($%aliases359695 . _%$%aliases359695359703%_)
       (invoke . _%invoke359718%_)
       ($%aliases359759 . _%$%aliases359759359767%_)
       ($%rules359762 . _%$%rules359762359773%_)
       (aliases . _%aliases359712%_)
       ($%rules359698 . _%$%rules359698359709%_)
       ($%invoke359761 . _%$%invoke359761359771%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g375453_|
    (##structure
     gx#syntax-quote::t
     'aliases
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375452_|)
     #f))
  (define |gxc[1]#_g375454_|
    (##structure
     gx#syntax-quote::t
     'escape
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375452_|)
     #f))
  (define |gxc[1]#_g375455_|
    (##structure
     gx#syntax-quote::t
     'invoke
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375452_|)
     #f))
  (define |gxc[1]#_g375456_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375452_|)
     #f))
  (define |gxc[1]#_g375457_|
    (gx#core-deserialize-mark
     '(0 (self . _%self359621%_) (stx . _%stx359506%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g375458_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375457_|)
     #f))
  (define |gxc[1]#_g375459_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g375460_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g375457_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-relations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'relations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-procedures
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'procedures
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-unchecked-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-relations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'relations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-unchecked-procedures-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'procedures
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-relations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'relations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-procedures
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'procedures
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-unchecked-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-relations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'relations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-unchecked-procedures-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'procedures
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-proof-effect
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375370_| 'name)
                               |gxc[1]#_g375371_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g375372_| 'relations)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g375373_|
                                'procedures)
                               |gxc[1]#_g375371_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g375368_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'name
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-procedures-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375368_|)
       'procedures
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#procedure-has-effect?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((policy required #f (:- proof-effect)) (name required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::mentions-effect?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375374_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::mentions-effect-policy
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375374_|)
       'policy
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::mentions-effect-unchecked-policy-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375374_|)
       'policy
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::mentions-effect-policy
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375374_|)
       'policy
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::mentions-effect-unchecked-policy-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375374_|)
       'policy
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::mentions-effect
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375376_| 'policy)
                               |gxc[1]#_g375371_|
                               'policy:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: proof-effect))))
                   |gxc[1]#_g375374_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::mentions-effect-policy-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375374_|)
       'policy
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-mentions-effect
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375378_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375379_|
                               |gxc[1]#_g375371_|
                               'policy:
                               (list |gxc[1]#_g375380_| |gxc[1]#_g375368_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#mentions-effect-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::mentions-effect)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#mentions-effect-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::mentions-effect)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#binding-effect-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable)) (name required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-refer
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'refer
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-note
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'note
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-unchecked-refer-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'refer
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-unchecked-note-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'note
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-refer
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'refer
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-note
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'note
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-unchecked-refer-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'refer
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-unchecked-note-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'note
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::effect-dependencies
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375383_| 'refer)
                               |gxc[1]#_g375371_|
                               'refer:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol :t) :t))))
                         (list (gx#datum->syntax |gxc[1]#_g375384_| 'note)
                               |gxc[1]#_g375371_|
                               'note:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t)))))
                   |gxc[1]#_g375381_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-refer-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'refer
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-note-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375381_|)
       'note
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-effect-dependencies
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375386_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375387_|
                               |gxc[1]#_g375371_|
                               'refer:
                               (list |gxc[1]#_g375388_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:symbol :t) :t))))
                         (list |gxc[1]#_g375389_|
                               |gxc[1]#_g375371_|
                               'note:
                               (list |gxc[1]#_g375388_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:symbol) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#effect-dependency-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::effect-dependencies)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#effect-dependency-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::effect-dependencies)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#effect-dependency-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::effect-dependencies)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#apply-binding-effect-dependencies
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((name required #f ())
           (rhs required #f ())
           (refer required refer: (: (Fn (:symbol :t) :t)))
           (note required note: (: (Fn (:symbol) :t))))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#infer-proof-effects!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (rules required #f (: HashTable))
           (inputs required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#proof-call
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (facts optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#proof-value-operations
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-operand?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375390_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-operand-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375390_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-operand-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375390_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-operand-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375390_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-operand-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375390_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-operand
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375392_| 'lookup)
                               |gxc[1]#_g375371_|
                               'lookup:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t)))))
                   |gxc[1]#_g375390_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-operand-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375390_|)
       'lookup
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-operand
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375394_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375395_|
                               |gxc[1]#_g375371_|
                               'lookup:
                               (list |gxc[1]#_g375396_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:symbol) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-operand-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-operand)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-term
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375399_| 'lookup)
                               |gxc[1]#_g375371_|
                               'lookup:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t))))
                         (list (gx#datum->syntax
                                |gxc[1]#_g375400_|
                                'operations)
                               |gxc[1]#_g375371_|
                               'operations:
                               (list |gxc[1]#_g375401_|
                                     (list |gxc[1]#_g375402_|
                                           |gxc[1]#_g375403_|))))
                   |gxc[1]#_g375397_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375397_|)
       'lookup
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-term
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375405_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375395_|
                               |gxc[1]#_g375371_|
                               'lookup:
                               (list |gxc[1]#_g375406_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:symbol) :t))))
                         (list |gxc[1]#_g375407_|
                               |gxc[1]#_g375371_|
                               'operations:
                               (list |gxc[1]#_g375406_|
                                     (list |gxc[1]#_g375402_|
                                           |gxc[1]#_g375403_|))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-term-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-term)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-term-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-term)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-call-atoms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'call-atoms
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-unchecked-call-atoms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'call-atoms
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-call-atoms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'call-atoms
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-unchecked-call-atoms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'call-atoms
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-conjuncts
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g375410_|
                                'call-atoms)
                               |gxc[1]#_g375371_|
                               'call-atoms:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) (Maybe List)))))
                         (list (gx#datum->syntax
                                |gxc[1]#_g375411_|
                                'operations)
                               |gxc[1]#_g375371_|
                               'operations:
                               (list |gxc[1]#_g375412_|
                                     (list |gxc[1]#_g375413_|
                                           |gxc[1]#_g375403_|)))
                         (list (gx#datum->syntax |gxc[1]#_g375414_| 'lookup)
                               |gxc[1]#_g375371_|
                               'lookup:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t)))))
                   |gxc[1]#_g375408_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-call-atoms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'call-atoms
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375408_|)
       'lookup
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-conjuncts
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375416_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375417_|
                               |gxc[1]#_g375371_|
                               'call-atoms:
                               (list |gxc[1]#_g375418_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (List) (Maybe List)))))
                         (list |gxc[1]#_g375407_|
                               |gxc[1]#_g375371_|
                               'operations:
                               (list |gxc[1]#_g375418_|
                                     (list |gxc[1]#_g375413_|
                                           |gxc[1]#_g375403_|)))
                         (list |gxc[1]#_g375395_|
                               |gxc[1]#_g375371_|
                               'lookup:
                               (list |gxc[1]#_g375418_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:symbol) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-conjuncts-bind
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-conjuncts))
           (ids required #f ())
           (args required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-disjunction
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-conjuncts))
           (left required #f ())
           (right required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-conjuncts-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-conjuncts)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-conjuncts-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-conjuncts)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#binding-proof-declarations
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable)) (name required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-arms?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375419_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-arms-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375419_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-arms-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375419_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-arms-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375419_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-arms-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375419_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g375421_|
                                'operations)
                               |gxc[1]#_g375371_|
                               'operations:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g375419_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-arms-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375419_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375423_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375407_|
                               |gxc[1]#_g375371_|
                               'operations:
                               (list |gxc[1]#_g375424_| |gxc[1]#_g375403_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#predicate-arm
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::predicate-arms)) (clause required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::proof-result-reference?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375425_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375426_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375426_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375426_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::result-predicate-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375426_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::result-predicate-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375426_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::result-predicate
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375428_| 'results)
                               |gxc[1]#_g375371_|
                               'results:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g375426_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375426_|)
       'results
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-result-predicate
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375430_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375431_|
                               |gxc[1]#_g375371_|
                               'results:
                               (list |gxc[1]#_g375432_| |gxc[1]#_g375403_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#result-predicate-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::result-predicate)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#make-nominal-predicate-lookup
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-writes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'writes
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-writes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'writes
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-writes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'writes
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-writes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'writes
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::collect-source-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375435_| 'visit)
                               |gxc[1]#_g375371_|
                               'visit:
                               (list |gxc[1]#_g375436_|
                                     (list |gxc[1]#_g375437_|
                                           (list |gxc[1]#_g375438_|
                                                 |gxc[1]#_g375438_|)
                                           |gxc[1]#_g375438_|)))
                         (list (gx#datum->syntax |gxc[1]#_g375439_| 'seen)
                               |gxc[1]#_g375371_|
                               'seen:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g375440_| 'calls)
                               |gxc[1]#_g375371_|
                               'calls:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g375441_| 'writes)
                               |gxc[1]#_g375371_|
                               'writes:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g375442_| 'loops)
                               |gxc[1]#_g375443_|
                               'loops:
                               '()))
                   |gxc[1]#_g375433_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'seen
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-writes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'writes
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375433_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-collect-source-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375445_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (list |gxc[1]#_g375446_|
                               |gxc[1]#_g375371_|
                               'visit:
                               (list |gxc[1]#_g375447_|
                                     (list |gxc[1]#_g375437_|
                                           (list |gxc[1]#_g375438_|
                                                 |gxc[1]#_g375438_|)
                                           |gxc[1]#_g375438_|)))
                         (list |gxc[1]#_g375448_|
                               |gxc[1]#_g375371_|
                               'seen:
                               (list |gxc[1]#_g375447_| |gxc[1]#_g375403_|))
                         (list |gxc[1]#_g375449_|
                               |gxc[1]#_g375371_|
                               'calls:
                               (list |gxc[1]#_g375447_| |gxc[1]#_g375403_|))
                         (list |gxc[1]#_g375450_|
                               |gxc[1]#_g375371_|
                               'writes:
                               (list |gxc[1]#_g375447_| |gxc[1]#_g375403_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#collect-source-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-source-bindings))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#collect-source-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-source-bindings))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#collect-source-reference%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-source-bindings))
           (stx required #f ())
           (args optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#collect-case-entries%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-source-bindings))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-aliases
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'aliases
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-escape
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'escape
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-invoke
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'invoke
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-aliases-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'aliases
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-escape-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'escape
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-invoke-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'invoke
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-aliases
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'aliases
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-escape
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'escape
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-invoke
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'invoke
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-aliases-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'aliases
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-escape-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'escape
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-invoke-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'invoke
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::argument-escape
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375453_| 'aliases)
                               |gxc[1]#_g375443_|
                               'aliases:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g375454_| 'escape)
                               |gxc[1]#_g375443_|
                               'escape:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g375455_| 'invoke)
                               |gxc[1]#_g375443_|
                               'invoke:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g375456_| 'rules)
                               |gxc[1]#_g375371_|
                               'rules:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g375451_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g375451_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-argument-escape
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g375458_| 'stx)
                               |gxc[1]#_g375371_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(aliases required aliases: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(escape required escape: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(invoke required invoke: ()))
                         (list |gxc[1]#_g375459_|
                               |gxc[1]#_g375371_|
                               'rules:
                               (list |gxc[1]#_g375460_| |gxc[1]#_g375403_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#argument-alias?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::argument-escape)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#argument-escape-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::argument-escape)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#argument-escape-capture%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::argument-escape)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#argument-escape-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::argument-escape)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#argument-escape-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::argument-escape)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#argument-escape-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::argument-escape)) (expr required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#argument-escapes?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (body required #f ())
           (rules required #f (: HashTable))
           (invoke required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#record-argument-escapes!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (rhs required #f ())
           (rules required #f (: HashTable)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#collect-source-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (rules required #f (: HashTable))
           (sources optional #f (:? HashTable))
           (calls optional #f (: HashTable))
           (writes optional #f (: HashTable)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#infer-predicate-summaries!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (rules required #f (: HashTable))
           (candidates required #f (: HashTable)))
          #f))
       '#t
       'lambda))))
