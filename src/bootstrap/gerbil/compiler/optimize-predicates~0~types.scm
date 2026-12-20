(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g374575_|
    (##structure
     gx#syntax-quote::t
     'proof-effect
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374576_|
    (gx#core-deserialize-mark
     '(0
       (relations . _%relations371487%_)
       ($obj . _%$obj371374%_)
       (procedures . _%procedures371376%_)
       (name . _%name371430%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374577_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374576_|)
     #f))
  (define |gxc[1]#_g374578_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374579_|
    (##structure
     gx#syntax-quote::t
     'relations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374576_|)
     #f))
  (define |gxc[1]#_g374580_|
    (##structure
     gx#syntax-quote::t
     'procedures
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374576_|)
     #f))
  (define |gxc[1]#_g374581_|
    (##structure
     gx#syntax-quote::t
     '::mentions-effect
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374582_|
    (gx#core-deserialize-mark
     '(0
       ($%policy370881 . _%$%policy370881370886%_)
       ($obj . _%$obj370823%_)
       ($%policy370927 . _%$%policy370927370932%_)
       (policy . _%policy370825%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374583_|
    (##structure
     gx#syntax-quote::t
     'policy
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374582_|)
     #f))
  (define |gxc[1]#_g374584_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx370719%_) (self . _%self370804%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374585_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374584_|)
     #f))
  (define |gxc[1]#_g374586_|
    (##structure
     gx#syntax-quote::t
     'policy
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374587_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374584_|)
     #f))
  (define |gxc[1]#_g374588_|
    (##structure
     gx#syntax-quote::t
     '::effect-dependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374589_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj370112%_)
       (refer . _%refer370171%_)
       ($%note370228 . _%$%note370228370235%_)
       ($%note370286 . _%$%note370286370293%_)
       ($%refer370227 . _%$%refer370227370233%_)
       ($%refer370285 . _%$%refer370285370291%_)
       (note . _%note370114%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374590_|
    (##structure
     gx#syntax-quote::t
     'refer
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374589_|)
     #f))
  (define |gxc[1]#_g374591_|
    (##structure
     gx#syntax-quote::t
     'note
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374589_|)
     #f))
  (define |gxc[1]#_g374592_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx369981%_) (self . _%self370093%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374593_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374592_|)
     #f))
  (define |gxc[1]#_g374594_|
    (##structure
     gx#syntax-quote::t
     'refer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374595_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374592_|)
     #f))
  (define |gxc[1]#_g374596_|
    (##structure
     gx#syntax-quote::t
     'note
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374597_|
    (##structure
     gx#syntax-quote::t
     '::predicate-operand
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374598_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj366979%_)
       ($%lookup367083 . _%$%lookup367083367088%_)
       (lookup . _%lookup366981%_)
       ($%lookup367037 . _%$%lookup367037367042%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374599_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374598_|)
     #f))
  (define |gxc[1]#_g374600_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx366875%_) (self . _%self366960%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374601_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374600_|)
     #f))
  (define |gxc[1]#_g374602_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374603_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374600_|)
     #f))
  (define |gxc[1]#_g374604_|
    (##structure
     gx#syntax-quote::t
     '::predicate-term
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374605_|
    (gx#core-deserialize-mark
     '(0
       ($%operations366589 . _%$%operations366589366596%_)
       ($obj . _%$obj366468%_)
       ($%operations366652 . _%$%operations366652366659%_)
       (lookup . _%lookup366470%_)
       (operations . _%operations366527%_)
       ($%lookup366588 . _%$%lookup366588366594%_)
       ($%lookup366651 . _%$%lookup366651366657%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374606_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374605_|)
     #f))
  (define |gxc[1]#_g374607_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374605_|)
     #f))
  (define |gxc[1]#_g374608_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374605_|)
     #f))
  (define |gxc[1]#_g374609_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374605_|)
     #f))
  (define |gxc[1]#_g374610_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374611_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx366327%_) (self . _%self366449%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374612_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374611_|)
     #f))
  (define |gxc[1]#_g374613_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374611_|)
     #f))
  (define |gxc[1]#_g374614_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374615_|
    (##structure
     gx#syntax-quote::t
     '::predicate-conjuncts
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374616_|
    (gx#core-deserialize-mark
     '(0
       ($%operations365904 . _%$%operations365904365912%_)
       ($%call-atoms365903 . _%$%call-atoms365903365910%_)
       ($obj . _%$obj365651%_)
       ($%call-atoms365828 . _%$%call-atoms365828365835%_)
       (lookup . _%lookup365653%_)
       (operations . _%operations365710%_)
       (call-atoms . _%call-atoms365772%_)
       ($%lookup365830 . _%$%lookup365830365839%_)
       ($%operations365829 . _%$%operations365829365837%_)
       ($%lookup365905 . _%$%lookup365905365914%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374617_|
    (##structure
     gx#syntax-quote::t
     'call-atoms
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374616_|)
     #f))
  (define |gxc[1]#_g374618_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374616_|)
     #f))
  (define |gxc[1]#_g374619_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374616_|)
     #f))
  (define |gxc[1]#_g374620_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374616_|)
     #f))
  (define |gxc[1]#_g374621_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374616_|)
     #f))
  (define |gxc[1]#_g374622_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx365483%_) (self . _%self365632%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374623_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374622_|)
     #f))
  (define |gxc[1]#_g374624_|
    (##structure
     gx#syntax-quote::t
     'call-atoms
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374625_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374622_|)
     #f))
  (define |gxc[1]#_g374626_|
    (##structure
     gx#syntax-quote::t
     '::predicate-arms
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374627_|
    (gx#core-deserialize-mark
     '(0
       ($%operations363275 . _%$%operations363275363280%_)
       ($obj . _%$obj363220%_)
       (operations . _%operations363222%_)
       ($%operations363318 . _%$%operations363318363323%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374628_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374627_|)
     #f))
  (define |gxc[1]#_g374629_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx363122%_) (self . _%self363201%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374630_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374629_|)
     #f))
  (define |gxc[1]#_g374631_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374629_|)
     #f))
  (define |gxc[1]#_g374632_|
    (##structure
     gx#syntax-quote::t
     '::proof-result-reference
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374633_|
    (##structure
     gx#syntax-quote::t
     '::result-predicate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374634_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj362442%_)
       ($%results362497 . _%$%results362497362502%_)
       ($%results362540 . _%$%results362540362545%_)
       (results . _%results362444%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374635_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374634_|)
     #f))
  (define |gxc[1]#_g374636_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx362344%_) (self . _%self362423%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374637_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374636_|)
     #f))
  (define |gxc[1]#_g374638_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374639_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374636_|)
     #f))
  (define |gxc[1]#_g374640_|
    (##structure
     gx#syntax-quote::t
     '::collect-source-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374641_|
    (gx#core-deserialize-mark
     '(0
       ($%writes361184 . _%$%writes361184361196%_)
       ($%visit361261 . _%$%visit361261361270%_)
       ($%writes361264 . _%$%writes361264361276%_)
       ($obj . _%$obj360961%_)
       ($%seen361182 . _%$%seen361182361192%_)
       (writes . _%writes361020%_)
       (calls . _%calls361074%_)
       ($%calls361183 . _%$%calls361183361194%_)
       (loops . _%loops361209%_)
       (seen . _%seen361128%_)
       ($%calls361263 . _%$%calls361263361274%_)
       ($%visit361181 . _%$%visit361181361190%_)
       ($%seen361262 . _%$%seen361262361272%_)
       ($%loops361265 . _%$%loops361265361278%_)
       ($%loops361185 . _%$%loops361185361198%_)
       (visit . _%visit360963%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374642_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374641_|)
     #f))
  (define |gxc[1]#_g374643_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gxc[1]#_g374644_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gxc[1]#_g374645_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gxc[1]#_g374646_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374641_|)
     #f))
  (define |gxc[1]#_g374647_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374641_|)
     #f))
  (define |gxc[1]#_g374648_|
    (##structure
     gx#syntax-quote::t
     'writes
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374641_|)
     #f))
  (define |gxc[1]#_g374649_|
    (##structure
     gx#syntax-quote::t
     'loops
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374641_|)
     #f))
  (define |gxc[1]#_g374650_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374651_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx360790%_) (self . _%self360942%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374652_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374651_|)
     #f))
  (define |gxc[1]#_g374653_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374654_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374651_|)
     #f))
  (define |gxc[1]#_g374655_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374656_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374657_|
    (##structure
     gx#syntax-quote::t
     'writes
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374658_|
    (##structure
     gx#syntax-quote::t
     '::argument-escape
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374659_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj358847%_)
       ($%invoke358904 . _%$%invoke358904358914%_)
       ($%rules358905 . _%$%rules358905358916%_)
       (escape . _%escape358922%_)
       (invoke . _%invoke358925%_)
       ($%aliases358966 . _%$%aliases358966358974%_)
       ($%escape358903 . _%$%escape358903358912%_)
       ($%escape358967 . _%$%escape358967358976%_)
       ($%invoke358968 . _%$%invoke358968358978%_)
       ($%rules358969 . _%$%rules358969358980%_)
       (aliases . _%aliases358919%_)
       (rules . _%rules358849%_)
       ($%aliases358902 . _%$%aliases358902358910%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g374660_|
    (##structure
     gx#syntax-quote::t
     'aliases
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374659_|)
     #f))
  (define |gxc[1]#_g374661_|
    (##structure
     gx#syntax-quote::t
     'escape
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374659_|)
     #f))
  (define |gxc[1]#_g374662_|
    (##structure
     gx#syntax-quote::t
     'invoke
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374659_|)
     #f))
  (define |gxc[1]#_g374663_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374659_|)
     #f))
  (define |gxc[1]#_g374664_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx358713%_) (self . _%self358828%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g374665_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374664_|)
     #f))
  (define |gxc[1]#_g374666_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g374667_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g374664_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-relations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'relations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-procedures
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'procedures
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-unchecked-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'name
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-relations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'relations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-unchecked-procedures-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'procedures
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-relations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'relations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-procedures
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'procedures
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-unchecked-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'name
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-relations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'relations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&proof-effect-unchecked-procedures-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'procedures
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-proof-effect
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374577_| 'name)
                               |gxc[1]#_g374578_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g374579_| 'relations)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g374580_|
                                'procedures)
                               |gxc[1]#_g374578_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g374575_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
       'name
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#proof-effect-procedures-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374575_|)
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374581_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::mentions-effect-policy
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374581_|)
       'policy
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::mentions-effect-unchecked-policy-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374581_|)
       'policy
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::mentions-effect-policy
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374581_|)
       'policy
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::mentions-effect-unchecked-policy-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374581_|)
       'policy
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::mentions-effect
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374583_| 'policy)
                               |gxc[1]#_g374578_|
                               'policy:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: proof-effect))))
                   |gxc[1]#_g374581_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::mentions-effect-policy-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374581_|)
       'policy
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-mentions-effect
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374585_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374586_|
                               |gxc[1]#_g374578_|
                               'policy:
                               (list |gxc[1]#_g374587_| |gxc[1]#_g374575_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-refer
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'refer
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-note
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'note
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-unchecked-refer-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'refer
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-unchecked-note-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'note
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-refer
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'refer
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-note
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'note
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-unchecked-refer-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'refer
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::effect-dependencies-unchecked-note-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'note
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::effect-dependencies
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374590_| 'refer)
                               |gxc[1]#_g374578_|
                               'refer:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol :t) :t))))
                         (list (gx#datum->syntax |gxc[1]#_g374591_| 'note)
                               |gxc[1]#_g374578_|
                               'note:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t)))))
                   |gxc[1]#_g374588_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-refer-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'refer
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::effect-dependencies-note-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374588_|)
       'note
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-effect-dependencies
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374593_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374594_|
                               |gxc[1]#_g374578_|
                               'refer:
                               (list |gxc[1]#_g374595_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:symbol :t) :t))))
                         (list |gxc[1]#_g374596_|
                               |gxc[1]#_g374578_|
                               'note:
                               (list |gxc[1]#_g374595_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374597_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-operand-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374597_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-operand-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374597_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-operand-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374597_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-operand-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374597_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-operand
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374599_| 'lookup)
                               |gxc[1]#_g374578_|
                               'lookup:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t)))))
                   |gxc[1]#_g374597_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-operand-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374597_|)
       'lookup
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-operand
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374601_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374602_|
                               |gxc[1]#_g374578_|
                               'lookup:
                               (list |gxc[1]#_g374603_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-term-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-term
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374606_| 'lookup)
                               |gxc[1]#_g374578_|
                               'lookup:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t))))
                         (list (gx#datum->syntax
                                |gxc[1]#_g374607_|
                                'operations)
                               |gxc[1]#_g374578_|
                               'operations:
                               (list |gxc[1]#_g374608_|
                                     (list |gxc[1]#_g374609_|
                                           |gxc[1]#_g374610_|))))
                   |gxc[1]#_g374604_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-term-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374604_|)
       'lookup
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-term
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374612_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374602_|
                               |gxc[1]#_g374578_|
                               'lookup:
                               (list |gxc[1]#_g374613_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:symbol) :t))))
                         (list |gxc[1]#_g374614_|
                               |gxc[1]#_g374578_|
                               'operations:
                               (list |gxc[1]#_g374613_|
                                     (list |gxc[1]#_g374609_|
                                           |gxc[1]#_g374610_|))))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-call-atoms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'call-atoms
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-unchecked-call-atoms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'call-atoms
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-call-atoms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'call-atoms
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-unchecked-call-atoms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'call-atoms
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-conjuncts-unchecked-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-conjuncts
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g374617_|
                                'call-atoms)
                               |gxc[1]#_g374578_|
                               'call-atoms:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) (Maybe List)))))
                         (list (gx#datum->syntax
                                |gxc[1]#_g374618_|
                                'operations)
                               |gxc[1]#_g374578_|
                               'operations:
                               (list |gxc[1]#_g374619_|
                                     (list |gxc[1]#_g374620_|
                                           |gxc[1]#_g374610_|)))
                         (list (gx#datum->syntax |gxc[1]#_g374621_| 'lookup)
                               |gxc[1]#_g374578_|
                               'lookup:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:symbol) :t)))))
                   |gxc[1]#_g374615_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-call-atoms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'call-atoms
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-conjuncts-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374615_|)
       'lookup
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-conjuncts
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374623_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374624_|
                               |gxc[1]#_g374578_|
                               'call-atoms:
                               (list |gxc[1]#_g374625_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (List) (Maybe List)))))
                         (list |gxc[1]#_g374614_|
                               |gxc[1]#_g374578_|
                               'operations:
                               (list |gxc[1]#_g374625_|
                                     (list |gxc[1]#_g374620_|
                                           |gxc[1]#_g374610_|)))
                         (list |gxc[1]#_g374602_|
                               |gxc[1]#_g374578_|
                               'lookup:
                               (list |gxc[1]#_g374625_|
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374626_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-arms-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374626_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-arms-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374626_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-arms-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374626_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::predicate-arms-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374626_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::predicate-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gxc[1]#_g374628_|
                                'operations)
                               |gxc[1]#_g374578_|
                               'operations:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g374626_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::predicate-arms-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374626_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-predicate-arms
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374630_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374614_|
                               |gxc[1]#_g374578_|
                               'operations:
                               (list |gxc[1]#_g374631_| |gxc[1]#_g374610_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374632_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374633_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374633_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374633_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::result-predicate-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374633_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::result-predicate-unchecked-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374633_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::result-predicate
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374635_| 'results)
                               |gxc[1]#_g374578_|
                               'results:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g374633_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::result-predicate-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374633_|)
       'results
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-result-predicate
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374637_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374638_|
                               |gxc[1]#_g374578_|
                               'results:
                               (list |gxc[1]#_g374639_| |gxc[1]#_g374610_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-writes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'writes
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-writes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'writes
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'loops
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-writes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'writes
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-loops
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-writes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'writes
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-loops-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'loops
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::collect-source-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::collect-source-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374642_| 'visit)
                               |gxc[1]#_g374578_|
                               'visit:
                               (list |gxc[1]#_g374643_|
                                     (list |gxc[1]#_g374644_|
                                           (list |gxc[1]#_g374645_|
                                                 |gxc[1]#_g374645_|)
                                           |gxc[1]#_g374645_|)))
                         (list (gx#datum->syntax |gxc[1]#_g374646_| 'seen)
                               |gxc[1]#_g374578_|
                               'seen:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g374647_| 'calls)
                               |gxc[1]#_g374578_|
                               'calls:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g374648_| 'writes)
                               |gxc[1]#_g374578_|
                               'writes:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g374649_| 'loops)
                               |gxc[1]#_g374650_|
                               'loops:
                               '()))
                   |gxc[1]#_g374640_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'seen
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-writes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'writes
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#::collect-source-bindings-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374640_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-collect-source-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374652_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (list |gxc[1]#_g374653_|
                               |gxc[1]#_g374578_|
                               'visit:
                               (list |gxc[1]#_g374654_|
                                     (list |gxc[1]#_g374644_|
                                           (list |gxc[1]#_g374645_|
                                                 |gxc[1]#_g374645_|)
                                           |gxc[1]#_g374645_|)))
                         (list |gxc[1]#_g374655_|
                               |gxc[1]#_g374578_|
                               'seen:
                               (list |gxc[1]#_g374654_| |gxc[1]#_g374610_|))
                         (list |gxc[1]#_g374656_|
                               |gxc[1]#_g374578_|
                               'calls:
                               (list |gxc[1]#_g374654_| |gxc[1]#_g374610_|))
                         (list |gxc[1]#_g374657_|
                               |gxc[1]#_g374578_|
                               'writes:
                               (list |gxc[1]#_g374654_| |gxc[1]#_g374610_|)))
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
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-aliases
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'aliases
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-escape
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'escape
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-invoke
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'invoke
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-aliases-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'aliases
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-escape-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'escape
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-invoke-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'invoke
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-aliases
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'aliases
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-escape
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'escape
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-invoke
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'invoke
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-aliases-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'aliases
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-escape-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'escape
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-invoke-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'invoke
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#&::argument-escape-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-predicates~0~types#make-::argument-escape
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374660_| 'aliases)
                               |gxc[1]#_g374650_|
                               'aliases:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g374661_| 'escape)
                               |gxc[1]#_g374650_|
                               'escape:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g374662_| 'invoke)
                               |gxc[1]#_g374650_|
                               'invoke:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g374663_| 'rules)
                               |gxc[1]#_g374578_|
                               'rules:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g374658_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-predicates~0~types#::argument-escape-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g374658_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-predicates~0~types#apply-argument-escape
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g374665_| 'stx)
                               |gxc[1]#_g374578_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(aliases required aliases: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(escape required escape: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(invoke required invoke: ()))
                         (list |gxc[1]#_g374666_|
                               |gxc[1]#_g374578_|
                               'rules:
                               (list |gxc[1]#_g374667_| |gxc[1]#_g374610_|)))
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
