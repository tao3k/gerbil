(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g453454_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453455_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453456_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453457_|
    (##structure
     gx#syntax-quote::t
     'make-::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453458_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453459_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453460_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453461_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453462_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453463_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453464_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453465_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453466_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453467_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453468_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453469_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453470_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-unchecked-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453471_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453472_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453475_|
    (gx#core-deserialize-mark
     '(0
       ($%declarations449579 . _%$%declarations449579449587%_)
       ($obj . _%$obj449466%_)
       ($%sources449578 . _%$%sources449578449585%_)
       (declarations . _%declarations449538%_)
       ($%sources449521 . _%$%sources449521449528%_)
       ($%declarations449522 . _%$%declarations449522449530%_)
       ($%specializers449523 . _%$%specializers449523449532%_)
       ($%specializers449580 . _%$%specializers449580449589%_)
       (specializers . _%specializers449468%_)
       (sources . _%sources449535%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453476_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453475_|)
     #f))
  (define |gxc[1]#_g453478_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453475_|)
     #f))
  (define |gxc[1]#_g453480_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453475_|)
     #f))
  (define |gxc[1]#_g453485_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453475_|)
     #f))
  (define |gxc[1]#_g453487_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453475_|)
     #f))
  (define |gxc[1]#_g453493_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx449352%_) (self . _%self449447%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453494_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453493_|)
     #f))
  (define |gxc[1]#_g453496_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453493_|)
     #f))
  (define |gxc[1]#_g453499_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453500_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453501_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453502_|
    (##structure
     gx#syntax-quote::t
     'make-::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453503_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453504_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453505_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453506_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453507_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453508_|
    (gx#core-deserialize-mark
     '(0
       (projections . _%projections449152%_)
       ($obj . _%$obj449150%_)
       ($%projections449213 . _%$%projections449213449218%_)
       ($%projections449264 . _%$%projections449264449269%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453509_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453508_|)
     #f))
  (define |gxc[1]#_g453510_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453508_|)
     #f))
  (define |gxc[1]#_g453513_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453508_|)
     #f))
  (define |gxc[1]#_g453520_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453508_|)
     #f))
  (define |gxc[1]#_g453529_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx449036%_) (self . _%self449131%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453530_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453529_|)
     #f))
  (define |gxc[1]#_g453532_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453529_|)
     #f))
  (define |gxc[1]#_g453541_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453542_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutable-type-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453543_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453544_|
    (##structure
     gx#syntax-quote::t
     'make-::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453545_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453546_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453547_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453548_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453549_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453550_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453551_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453552_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453553_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453554_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453555_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453556_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453557_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453558_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453559_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453560_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453561_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453564_|
    (gx#core-deserialize-mark
     '(0
       ($%changed?447000 . _%$%changed?447000447008%_)
       ($obj . _%$obj446825%_)
       ($%widen?446935 . _%$%widen?446935446944%_)
       (widen? . _%widen?446954%_)
       (guards . _%guards446827%_)
       (changed? . _%changed?446951%_)
       ($%changed?446934 . _%$%changed?446934446942%_)
       ($%guards446937 . _%$%guards446937446948%_)
       ($%widen?447001 . _%$%widen?447001447010%_)
       ($%guards447003 . _%$%guards447003447014%_)
       ($%sources446936 . _%$%sources446936446946%_)
       ($%sources447002 . _%$%sources447002447012%_)
       (sources . _%sources446881%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453565_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453564_|)
     #f))
  (define |gxc[1]#_g453567_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453564_|)
     #f))
  (define |gxc[1]#_g453569_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453564_|)
     #f))
  (define |gxc[1]#_g453571_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453564_|)
     #f))
  (define |gxc[1]#_g453576_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453564_|)
     #f))
  (define |gxc[1]#_g453578_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453564_|)
     #f))
  (define |gxc[1]#_g453590_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx446698%_) (self . _%self446806%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453591_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453590_|)
     #f))
  (define |gxc[1]#_g453593_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453590_|)
     #f))
  (define |gxc[1]#_g453600_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453601_|
    (##structure
     gx#syntax-quote::t
     'call-specializer::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453602_|
    (##structure
     gx#syntax-quote::t
     'make-call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453603_|
    (##structure
     gx#syntax-quote::t
     'call-specializer?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453604_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453605_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453606_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453607_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453608_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453609_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453610_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453611_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453612_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453613_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453614_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453615_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453616_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453617_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453618_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453619_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453620_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453621_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453622_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453623_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453624_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453625_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453626_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453627_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453628_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453629_|
    (##structure
     gx#syntax-quote::t
     '!fn-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453632_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj445011%_)
       (domain . _%domain445013%_)
       (arm . _%arm445072%_)
       (raw . _%raw445130%_)
       (stricter . _%stricter445136%_)
       (name . _%name445128%_)
       (bit . _%bit445134%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453633_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453635_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453637_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453639_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453641_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453643_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453648_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453650_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453632_|)
     #f))
  (define |gxc[1]#_g453708_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453709_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453710_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453711_|
    (##structure
     gx#syntax-quote::t
     'make-::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453712_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453713_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453714_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453715_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453716_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453717_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453718_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453719_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453720_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453721_|
    (gx#core-deserialize-mark
     '(0
       (projections . _%projections431673%_)
       ($obj . _%$obj431671%_)
       ($%expected431734 . _%$%expected431734431740%_)
       ($%projections431735 . _%$%projections431735431742%_)
       ($%projections431793 . _%$%projections431793431800%_)
       ($%expected431792 . _%$%expected431792431798%_)
       (expected . _%expected431745%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453722_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453721_|)
     #f))
  (define |gxc[1]#_g453723_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453721_|)
     #f))
  (define |gxc[1]#_g453726_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453721_|)
     #f))
  (define |gxc[1]#_g453728_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453721_|)
     #f))
  (define |gxc[1]#_g453735_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453721_|)
     #f))
  (define |gxc[1]#_g453744_|
    (gx#core-deserialize-mark
     '(0 (stx . _%stx431545%_) (self . _%self431652%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453745_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453744_|)
     #f))
  (define |gxc[1]#_g453747_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453744_|)
     #f))
  (begin
    (define |gxc[:0:]#::optimize-call|
      (let ((__obj452675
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
         __obj452675
         'gxc#::optimize-call::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj452675 '::optimize-call '3 '#f '#f)
        (##unchecked-structure-set! __obj452675 |gxc[1]#_g453454_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj452675
         '(sources declarations specializers)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452675
         '(sources declarations specializers)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452675
         (cons |gxc[1]#_g453455_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452675 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452675 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452675 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452675 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452675 |gxc[1]#_g453456_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452675 |gxc[1]#_g453457_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452675 |gxc[1]#_g453458_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452675
         (cons (cons 'sources |gxc[1]#_g453459_|)
               (cons (cons 'declarations |gxc[1]#_g453460_|)
                     (cons (cons 'specializers |gxc[1]#_g453461_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452675
         (cons (cons 'sources |gxc[1]#_g453462_|)
               (cons (cons 'declarations |gxc[1]#_g453463_|)
                     (cons (cons 'specializers |gxc[1]#_g453464_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452675
         (cons (cons 'sources |gxc[1]#_g453465_|)
               (cons (cons 'declarations |gxc[1]#_g453466_|)
                     (cons (cons 'specializers |gxc[1]#_g453467_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452675
         (cons (cons 'sources |gxc[1]#_g453468_|)
               (cons (cons 'declarations |gxc[1]#_g453469_|)
                     (cons (cons 'specializers |gxc[1]#_g453470_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452675
         (cons (cons 'specializers |gxc[1]#_g453471_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452675
         (cons (cons 'specializers
                     (list |gxc[1]#_g453472_| |gxc[1]#_g453471_|))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452675 '() '22 '#f '#f)
        __obj452675))
    (define |gxc[:0:]#@make-::optimize-call|
      (let ((__tmp453482
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::optimize-call)))
            (__tmp453481
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::optimize-call)))
            (__tmp453473
             (cons 'sources:
                   (cons (cons (let ((__tmp453474 |gxc[1]#_g453476_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453474
                                  'sources
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'declarations:
                               (cons (cons (let ((__tmp453477
                                                  |gxc[1]#_g453478_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453477
                                              'declarations
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'specializers:
                                           (cons (cons (let ((__tmp453479
                                                              |gxc[1]#_g453480_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453479
                                                          'specializers
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453482
         __tmp453481
         __tmp453473)))
    (define |gxc[:0:]#@::optimize-call-specializers-set!|
      (let ((__tmp453490
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '::optimize-call-specializers-set!)))
            (__tmp453489
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::optimize-call-unchecked-specializers-set!)))
            (__tmp453483
             (cons (cons (let ((__tmp453484 |gxc[1]#_g453485_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453484 '$obj '#f '#f))
                         (cons (let ((__tmp453486 |gxc[1]#_g453487_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453486 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (cons (let ((__tmp453488 |gxc[1]#_g453480_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453488
                                  'specializers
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
         __tmp453490
         __tmp453489
         __tmp453483)))
    (define |gxc[:0:]#@apply-optimize-call/method|
      (let ((__tmp453498
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-optimize-call/method)))
            (__tmp453497
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-optimize-call/method)))
            (__tmp453491
             (cons (let ((__tmp453492 |gxc[1]#_g453494_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453492 'stx '#f '#f))
                   (cons 'declarations:
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'declarations))
                               (cons 'specializers:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'specializers))
                                                 (cons (let ((__tmp453495
                                                              |gxc[1]#_g453496_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453495
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g453471_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453498
         __tmp453497
         __tmp453491)))
    (define |gxc[:0:]#::check-return-type|
      (let ((__obj452679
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
         __obj452679
         'gxc#::check-return-type::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452679
         '::check-return-type
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj452679 |gxc[1]#_g453499_| '5 '#f '#f)
        (##unchecked-structure-set! __obj452679 '(projections) '7 '#f '#f)
        (##unchecked-structure-set! __obj452679 '(projections) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj452679
         (cons |gxc[1]#_g453500_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452679 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452679 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452679 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452679 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452679 |gxc[1]#_g453501_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452679 |gxc[1]#_g453502_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452679 |gxc[1]#_g453503_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452679
         (cons (cons 'projections |gxc[1]#_g453504_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452679
         (cons (cons 'projections |gxc[1]#_g453505_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452679
         (cons (cons 'projections |gxc[1]#_g453506_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452679
         (cons (cons 'projections |gxc[1]#_g453507_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452679
         (cons (cons 'projections (list |gxc[1]#_g453509_| |gxc[1]#_g453471_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452679
         (cons (cons 'projections
                     (list |gxc[1]#_g453510_|
                           (list |gxc[1]#_g453509_| |gxc[1]#_g453471_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452679 '() '22 '#f '#f)
        __obj452679))
    (define |gxc[:0:]#@make-::check-return-type|
      (let ((__tmp453517
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::check-return-type)))
            (__tmp453516
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::check-return-type)))
            (__tmp453511
             (cons 'projections:
                   (cons (cons (let ((__tmp453512 |gxc[1]#_g453513_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453512
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp453514 |gxc[1]#_g453510_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453514
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp453515
                                                        |gxc[1]#_g453509_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453515
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453517
         __tmp453516
         __tmp453511)))
    (define |gxc[:0:]#@::check-return-type-projections-set!|
      (let ((__tmp453526
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::check-return-type-projections-set!)))
            (__tmp453525
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::check-return-type-unchecked-projections-set!)))
            (__tmp453518
             (cons (cons (let ((__tmp453519 |gxc[1]#_g453520_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453519 '$obj '#f '#f))
                         (cons (let ((__tmp453521 |gxc[1]#_g453510_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453521 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (cons (let ((__tmp453522 |gxc[1]#_g453513_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453522
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp453523 |gxc[1]#_g453510_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453523
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp453524
                                                        |gxc[1]#_g453509_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453524
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453526
         __tmp453525
         __tmp453518)))
    (define |gxc[:0:]#@verify-return-types|
      (let ((__tmp453534
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-return-types)))
            (__tmp453533
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-return-types)))
            (__tmp453527
             (cons (let ((__tmp453528 |gxc[1]#_g453530_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453528 'stx '#f '#f))
                   (cons 'projections:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'projections))
                                     (cons (let ((__tmp453531
                                                  |gxc[1]#_g453532_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453531
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons |gxc[1]#_g453509_|
                                                       (cons |gxc[1]#_g453471_|
                                                             '()))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453534
         __tmp453533
         __tmp453527)))
    (define |gxc[:0:]#@procedure-argument-source|
      (let ((__tmp453537
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'procedure-argument-source)))
            (__tmp453536
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__procedure-argument-source)))
            (__tmp453535
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453537
         __tmp453536
         __tmp453535)))
    (define |gxc[:0:]#@optimize-parallel-let%|
      (let ((__tmp453540
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'optimize-parallel-let%)))
            (__tmp453539
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__optimize-parallel-let%)))
            (__tmp453538
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453540
         __tmp453539
         __tmp453538)))
    (define |gxc[:0:]#::collect-mutations-and-guards|
      (let ((__obj452682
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
         __obj452682
         'gxc#::collect-mutations-and-guards::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452682
         '::collect-mutations-and-guards
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj452682 |gxc[1]#_g453541_| '5 '#f '#f)
        (##unchecked-structure-set! __obj452682 '(sources guards) '7 '#f '#f)
        (##unchecked-structure-set!
         __obj452682
         '(changed? widen? sources guards)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452682
         (cons |gxc[1]#_g453542_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452682 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452682 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452682 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452682 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452682 |gxc[1]#_g453543_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452682 |gxc[1]#_g453544_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452682 |gxc[1]#_g453545_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452682
         (cons (cons 'sources |gxc[1]#_g453546_|)
               (cons (cons 'guards |gxc[1]#_g453547_|)
                     (cons (cons 'changed? |gxc[1]#_g453548_|)
                           (cons (cons 'widen? |gxc[1]#_g453549_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452682
         (cons (cons 'sources |gxc[1]#_g453550_|)
               (cons (cons 'guards |gxc[1]#_g453551_|)
                     (cons (cons 'changed? |gxc[1]#_g453552_|)
                           (cons (cons 'widen? |gxc[1]#_g453553_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452682
         (cons (cons 'sources |gxc[1]#_g453554_|)
               (cons (cons 'guards |gxc[1]#_g453555_|)
                     (cons (cons 'changed? |gxc[1]#_g453556_|)
                           (cons (cons 'widen? |gxc[1]#_g453557_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452682
         (cons (cons 'sources |gxc[1]#_g453558_|)
               (cons (cons 'guards |gxc[1]#_g453559_|)
                     (cons (cons 'changed? |gxc[1]#_g453560_|)
                           (cons (cons 'widen? |gxc[1]#_g453561_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452682
         (cons (cons 'guards |gxc[1]#_g453471_|)
               (cons (cons 'sources |gxc[1]#_g453471_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452682
         (cons (cons 'guards (list |gxc[1]#_g453472_| |gxc[1]#_g453471_|))
               (cons (cons 'sources
                           (list |gxc[1]#_g453472_| |gxc[1]#_g453471_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452682 '() '22 '#f '#f)
        __obj452682))
    (define |gxc[:0:]#@make-::collect-mutations-and-guards|
      (let ((__tmp453573
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::collect-mutations-and-guards)))
            (__tmp453572
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__make-::collect-mutations-and-guards)))
            (__tmp453562
             (cons 'changed?:
                   (cons (cons (let ((__tmp453563 |gxc[1]#_g453565_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453563
                                  'changed?
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'widen?:
                               (cons (cons (let ((__tmp453566
                                                  |gxc[1]#_g453567_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453566
                                              'widen?
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'sources:
                                           (cons (cons (let ((__tmp453568
                                                              |gxc[1]#_g453569_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453568
                                                          'sources
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons 'guards:
                                                       (cons (cons (let ((__tmp453570
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  |gxc[1]#_g453571_|))
                             (declare (not safe))
                             (gx#datum->syntax__% __tmp453570 'guards '#f '#f))
                           (cons (let ()
                                   (declare (not safe))
                                   (gx#datum->syntax__0 '#f ':))
                                 (cons (let ()
                                         (declare (not safe))
                                         (gx#datum->syntax__0 '#f 'HashTable))
                                       '())))
                     '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453573
         __tmp453572
         __tmp453562)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-sources-set!|
      (let ((__tmp453581
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-sources-set!)))
            (__tmp453580
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-sources-set!)))
            (__tmp453574
             (cons (cons (let ((__tmp453575 |gxc[1]#_g453576_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453575 '$obj '#f '#f))
                         (cons (let ((__tmp453577 |gxc[1]#_g453578_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453577 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp453579 |gxc[1]#_g453569_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453579
                                  'sources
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
         __tmp453581
         __tmp453580
         __tmp453574)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-guards-set!|
      (let ((__tmp453587
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-guards-set!)))
            (__tmp453586
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-guards-set!)))
            (__tmp453582
             (cons (cons (let ((__tmp453583 |gxc[1]#_g453576_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453583 '$obj '#f '#f))
                         (cons (let ((__tmp453584 |gxc[1]#_g453578_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453584 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp453585 |gxc[1]#_g453571_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453585
                                  'guards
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
         __tmp453587
         __tmp453586
         __tmp453582)))
    (define |gxc[:0:]#@collect-mutations-and-guards|
      (let ((__tmp453596
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-mutations-and-guards)))
            (__tmp453595
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-mutations-and-guards)))
            (__tmp453588
             (cons (let ((__tmp453589 |gxc[1]#_g453591_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453589 'stx '#f '#f))
                   (cons 'sources:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'sources))
                                     (cons (let ((__tmp453592
                                                  |gxc[1]#_g453593_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453592
                                              ':
                                              '#f
                                              '#f))
                                           (cons |gxc[1]#_g453471_| '())))
                               (cons 'guards:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'guards))
                                                 (cons (let ((__tmp453594
                                                              |gxc[1]#_g453593_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453594
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g453471_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453596
         __tmp453595
         __tmp453588)))
    (define |gxc[:0:]#@collect-component-guard%|
      (let ((__tmp453599
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-component-guard%)))
            (__tmp453598
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-component-guard%)))
            (__tmp453597
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453599
         __tmp453598
         __tmp453597)))
    (define |gxc[:0:]#call-specializer|
      (let ((__obj452694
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
         __obj452694
         'gxc#call-specializer::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj452694 'call-specializer '3 '#f '#f)
        (##unchecked-structure-set! __obj452694 |gxc[1]#_g453600_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj452694
         '(name raw arm domain bit stricter)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452694
         '(name raw arm domain bit stricter)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj452694 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj452694 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj452694 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452694 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452694 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452694 |gxc[1]#_g453601_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452694 |gxc[1]#_g453602_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452694 |gxc[1]#_g453603_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452694
         (cons (cons 'name |gxc[1]#_g453604_|)
               (cons (cons 'raw |gxc[1]#_g453605_|)
                     (cons (cons 'arm |gxc[1]#_g453606_|)
                           (cons (cons 'domain |gxc[1]#_g453607_|)
                                 (cons (cons 'bit |gxc[1]#_g453608_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453609_|)
                                             '()))))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452694
         (cons (cons 'name |gxc[1]#_g453610_|)
               (cons (cons 'raw |gxc[1]#_g453611_|)
                     (cons (cons 'arm |gxc[1]#_g453612_|)
                           (cons (cons 'domain |gxc[1]#_g453613_|)
                                 (cons (cons 'bit |gxc[1]#_g453614_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453615_|)
                                             '()))))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452694
         (cons (cons 'name |gxc[1]#_g453616_|)
               (cons (cons 'raw |gxc[1]#_g453617_|)
                     (cons (cons 'arm |gxc[1]#_g453618_|)
                           (cons (cons 'domain |gxc[1]#_g453619_|)
                                 (cons (cons 'bit |gxc[1]#_g453620_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453621_|)
                                             '()))))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452694
         (cons (cons 'name |gxc[1]#_g453622_|)
               (cons (cons 'raw |gxc[1]#_g453623_|)
                     (cons (cons 'arm |gxc[1]#_g453624_|)
                           (cons (cons 'domain |gxc[1]#_g453625_|)
                                 (cons (cons 'bit |gxc[1]#_g453626_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453627_|)
                                             '()))))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452694
         (cons (cons 'domain |gxc[1]#_g453628_|)
               (cons (cons 'arm |gxc[1]#_g453629_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452694
         (cons (cons 'domain (list |gxc[1]#_g453472_| |gxc[1]#_g453628_|))
               (cons (cons 'arm (list |gxc[1]#_g453472_| |gxc[1]#_g453629_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452694 '() '22 '#f '#f)
        __obj452694))
    (define |gxc[:0:]#@make-call-specializer|
      (let ((__tmp453645
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-call-specializer)))
            (__tmp453644
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-call-specializer)))
            (__tmp453630
             (cons (let ((__tmp453631 |gxc[1]#_g453633_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453631 'name '#f '#f))
                   (cons (let ((__tmp453634 |gxc[1]#_g453635_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453634 'raw '#f '#f))
                         (cons (cons (let ((__tmp453636 |gxc[1]#_g453637_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453636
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
                                                    '!fn-arm))
                                                 '())))
                               (cons (cons (let ((__tmp453638
                                                  |gxc[1]#_g453639_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453638
                                              'domain
                                              '#f
                                              '#f))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'List))
                                                       '())))
                                     (cons (let ((__tmp453640
                                                  |gxc[1]#_g453641_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453640
                                              'bit
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp453642
                                                        |gxc[1]#_g453643_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453642
                                                    'stricter
                                                    '#f
                                                    '#f))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453645
         __tmp453644
         __tmp453630)))
    (define |gxc[:0:]#@call-specializer-arm-set!|
      (let ((__tmp453653
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-arm-set!)))
            (__tmp453652
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-arm-set!)))
            (__tmp453646
             (cons (cons (let ((__tmp453647 |gxc[1]#_g453648_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453647 '$obj '#f '#f))
                         (cons (let ((__tmp453649 |gxc[1]#_g453650_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453649 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp453651 |gxc[1]#_g453637_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453651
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
                                              '!fn-arm))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453653
         __tmp453652
         __tmp453646)))
    (define |gxc[:0:]#@call-specializer-domain-set!|
      (let ((__tmp453659
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-domain-set!)))
            (__tmp453658
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-domain-set!)))
            (__tmp453654
             (cons (cons (let ((__tmp453655 |gxc[1]#_g453648_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453655 '$obj '#f '#f))
                         (cons (let ((__tmp453656 |gxc[1]#_g453650_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453656 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp453657 |gxc[1]#_g453639_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453657
                                  'domain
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
         __tmp453659
         __tmp453658
         __tmp453654)))
    (define |gxc[:0:]#@visible-call-specializers|
      (let ((__tmp453662
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'visible-call-specializers)))
            (__tmp453661
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__visible-call-specializers)))
            (__tmp453660
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'name))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'rules))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453662
         __tmp453661
         __tmp453660)))
    (define |gxc[:0:]#@select-procedure-specializer|
      (let ((__tmp453665
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'select-procedure-specializer)))
            (__tmp453664
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__select-procedure-specializer)))
            (__tmp453663
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'id))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'args))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453665
         __tmp453664
         __tmp453663)))
    (define |gxc[:0:]#@primitive-initializer?|
      (let ((__tmp453668
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'primitive-initializer?)))
            (__tmp453667
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__primitive-initializer?)))
            (__tmp453666
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'ctx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'id))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453668
         __tmp453667
         __tmp453666)))
    (define |gxc[:0:]#@lambda-cast-arm|
      (let ((__tmp453671
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'lambda-cast-arm)))
            (__tmp453670
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__lambda-cast-arm)))
            (__tmp453669
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'proc))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!lambda))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453671
         __tmp453670
         __tmp453669)))
    (define |gxc[:0:]#@cast-source-arms|
      (let ((__tmp453674
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'cast-source-arms)))
            (__tmp453673
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__cast-source-arms)))
            (__tmp453672
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '!type))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453674
         __tmp453673
         __tmp453672)))
    (define |gxc[:0:]#@callable-cast-arms|
      (let ((__tmp453677
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-arms)))
            (__tmp453676
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-arms)))
            (__tmp453675
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'type))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':?))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!type))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453677
         __tmp453676
         __tmp453675)))
    (define |gxc[:0:]#@accepts-positional-arity?|
      (let ((__tmp453680
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'accepts-positional-arity?)))
            (__tmp453679
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__accepts-positional-arity?)))
            (__tmp453678
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'arm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!fn-arm))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'n))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453680
         __tmp453679
         __tmp453678)))
    (define |gxc[:0:]#@callable-cast-mismatch|
      (let ((__tmp453683
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-mismatch)))
            (__tmp453682
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-mismatch)))
            (__tmp453681
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'expected-arms))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'arms))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'require-proof?))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':-))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':boolean))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453683
         __tmp453682
         __tmp453681)))
    (define |gxc[:0:]#@quantified-cast-mismatch|
      (let ((__tmp453686
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-cast-mismatch)))
            (__tmp453685
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-cast-mismatch)))
            (__tmp453684
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'target))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'source))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!forall))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453686
         __tmp453685
         __tmp453684)))
    (define |gxc[:0:]#@quantified-call-result|
      (let ((__tmp453689
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-call-result)))
            (__tmp453688
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-call-result)))
            (__tmp453687
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'arm))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!fn-arm))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'tail?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'result))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'context))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'operand-type))
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'domain?))
                           (cons '#f '()))
                     '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453689
         __tmp453688
         __tmp453687)))
    (define |gxc[:0:]#@quantified-application-type|
      (let ((__tmp453692
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-application-type)))
            (__tmp453691
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-application-type)))
            (__tmp453690
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'tail?))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'expected))
                                                 (cons '#f '()))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'infer-operand))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'apply-basic-expression-type))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453692
         __tmp453691
         __tmp453690)))
    (define |gxc[:0:]#@instantiate-method-implementation|
      (let ((__tmp453695
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'instantiate-method-implementation)))
            (__tmp453694
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__instantiate-method-implementation)))
            (__tmp453693
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'source))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'call))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!fn-arm))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453695
         __tmp453694
         __tmp453693)))
    (define |gxc[:0:]#@check-callable-cast!|
      (let ((__tmp453698
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-callable-cast!)))
            (__tmp453697
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-callable-cast!)))
            (__tmp453696
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'expected-arms))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'union))
                                           (cons '#f '()))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453698
         __tmp453697
         __tmp453696)))
    (define |gxc[:0:]#@fn-union?|
      (let ((__tmp453701
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fn-union?)))
            (__tmp453700
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fn-union?)))
            (__tmp453699
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'type))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':?))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!type))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453701
         __tmp453700
         __tmp453699)))
    (define |gxc[:0:]#@check-fn-union-call!|
      (let ((__tmp453704
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-fn-union-call!)))
            (__tmp453703
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-fn-union-call!)))
            (__tmp453702
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '!type))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'args))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453704
         __tmp453703
         __tmp453702)))
    (define |gxc[:0:]#@apply-check-return-type-begin-annotation%|
      (let ((__tmp453707
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                'apply-check-return-type-begin-annotation%)))
            (__tmp453706
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__apply-check-return-type-begin-annotation%)))
            (__tmp453705
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453707
         __tmp453706
         __tmp453705)))
    (define |gxc[:0:]#::contextual-result|
      (let ((__obj452716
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
         __obj452716
         'gxc#::contextual-result::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         '::contextual-result
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj452716 |gxc[1]#_g453708_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj452716
         '(expected projections)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         '(expected projections)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         (cons |gxc[1]#_g453709_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452716 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452716 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452716 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452716 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452716 |gxc[1]#_g453710_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452716 |gxc[1]#_g453711_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452716 |gxc[1]#_g453712_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452716
         (cons (cons 'expected |gxc[1]#_g453713_|)
               (cons (cons 'projections |gxc[1]#_g453714_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         (cons (cons 'expected |gxc[1]#_g453715_|)
               (cons (cons 'projections |gxc[1]#_g453716_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         (cons (cons 'expected |gxc[1]#_g453717_|)
               (cons (cons 'projections |gxc[1]#_g453718_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         (cons (cons 'expected |gxc[1]#_g453719_|)
               (cons (cons 'projections |gxc[1]#_g453720_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         (cons (cons 'projections (list |gxc[1]#_g453722_| |gxc[1]#_g453471_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452716
         (cons (cons 'projections
                     (list |gxc[1]#_g453723_|
                           (list |gxc[1]#_g453722_| |gxc[1]#_g453471_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452716 '() '22 '#f '#f)
        __obj452716))
    (define |gxc[:0:]#@make-::contextual-result|
      (let ((__tmp453732
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::contextual-result)))
            (__tmp453731
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::contextual-result)))
            (__tmp453724
             (cons 'expected:
                   (cons (cons (let ((__tmp453725 |gxc[1]#_g453726_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453725
                                  'expected
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'projections:
                               (cons (cons (let ((__tmp453727
                                                  |gxc[1]#_g453728_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453727
                                              'projections
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp453729
                                                        |gxc[1]#_g453723_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453729
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp453730
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g453722_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp453730 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453732
         __tmp453731
         __tmp453724)))
    (define |gxc[:0:]#@::contextual-result-projections-set!|
      (let ((__tmp453741
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::contextual-result-projections-set!)))
            (__tmp453740
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::contextual-result-unchecked-projections-set!)))
            (__tmp453733
             (cons (cons (let ((__tmp453734 |gxc[1]#_g453735_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453734 '$obj '#f '#f))
                         (cons (let ((__tmp453736 |gxc[1]#_g453723_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453736 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (cons (let ((__tmp453737 |gxc[1]#_g453728_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453737
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp453738 |gxc[1]#_g453723_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453738
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp453739
                                                        |gxc[1]#_g453722_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453739
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453741
         __tmp453740
         __tmp453733)))
    (define |gxc[:0:]#@apply-contextual-result|
      (let ((__tmp453749
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-contextual-result)))
            (__tmp453748
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-contextual-result)))
            (__tmp453742
             (cons (let ((__tmp453743 |gxc[1]#_g453745_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453743 'stx '#f '#f))
                   (cons 'expected:
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'expected))
                               (cons 'projections:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'projections))
                                                 (cons (let ((__tmp453746
                                                              |gxc[1]#_g453747_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453746
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons (cons |gxc[1]#_g453722_|
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons |gxc[1]#_g453471_| '()))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453749
         __tmp453748
         __tmp453742)))
    (define |gxc[:0:]#@contextual-result-if%|
      (let ((__tmp453752
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-if%)))
            (__tmp453751
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-if%)))
            (__tmp453750
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453752
         __tmp453751
         __tmp453750)))
    (define |gxc[:0:]#@contextual-result-call%|
      (let ((__tmp453755
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-call%)))
            (__tmp453754
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-call%)))
            (__tmp453753
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453755
         __tmp453754
         __tmp453753)))))
