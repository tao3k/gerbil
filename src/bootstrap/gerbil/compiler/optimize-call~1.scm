(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g454247_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454248_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454249_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454250_|
    (##structure
     gx#syntax-quote::t
     'make-::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454251_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454252_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454253_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454254_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454255_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454256_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454257_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454258_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454259_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454260_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454261_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454262_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454263_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-unchecked-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454264_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454265_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454268_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj450259%_)
       (specializers . _%specializers450261%_)
       ($%sources450314 . _%$%sources450314450321%_)
       ($%declarations450315 . _%$%declarations450315450323%_)
       ($%specializers450316 . _%$%specializers450316450325%_)
       ($%sources450371 . _%$%sources450371450378%_)
       ($%declarations450372 . _%$%declarations450372450380%_)
       (declarations . _%declarations450331%_)
       ($%specializers450373 . _%$%specializers450373450382%_)
       (sources . _%sources450328%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454269_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454268_|)
     #f))
  (define |gxc[1]#_g454271_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454268_|)
     #f))
  (define |gxc[1]#_g454273_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454268_|)
     #f))
  (define |gxc[1]#_g454278_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454268_|)
     #f))
  (define |gxc[1]#_g454280_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454268_|)
     #f))
  (define |gxc[1]#_g454286_|
    (gx#core-deserialize-mark
     '(0 (self . _%self450240%_) (stx . _%stx450145%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454287_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454286_|)
     #f))
  (define |gxc[1]#_g454289_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454286_|)
     #f))
  (define |gxc[1]#_g454292_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454293_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454294_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454295_|
    (##structure
     gx#syntax-quote::t
     'make-::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454296_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454297_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454298_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454299_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454300_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454301_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj449943%_)
       ($%projections450006 . _%$%projections450006450011%_)
       ($%projections450057 . _%$%projections450057450062%_)
       (projections . _%projections449945%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454302_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454301_|)
     #f))
  (define |gxc[1]#_g454303_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454301_|)
     #f))
  (define |gxc[1]#_g454306_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454301_|)
     #f))
  (define |gxc[1]#_g454313_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454301_|)
     #f))
  (define |gxc[1]#_g454322_|
    (gx#core-deserialize-mark
     '(0 (self . _%self449924%_) (stx . _%stx449829%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454323_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454322_|)
     #f))
  (define |gxc[1]#_g454325_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454322_|)
     #f))
  (define |gxc[1]#_g454334_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454335_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutable-type-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454336_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454337_|
    (##structure
     gx#syntax-quote::t
     'make-::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454338_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454339_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454340_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454341_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454342_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454343_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454344_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454345_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454346_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454347_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454348_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454349_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454350_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454351_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454352_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454353_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454354_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454357_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj447618%_)
       ($%sources447795 . _%$%sources447795447805%_)
       ($%changed?447727 . _%$%changed?447727447735%_)
       ($%sources447729 . _%$%sources447729447739%_)
       ($%changed?447793 . _%$%changed?447793447801%_)
       ($%guards447730 . _%$%guards447730447741%_)
       (changed? . _%changed?447744%_)
       (widen? . _%widen?447747%_)
       (guards . _%guards447620%_)
       ($%widen?447728 . _%$%widen?447728447737%_)
       ($%widen?447794 . _%$%widen?447794447803%_)
       ($%guards447796 . _%$%guards447796447807%_)
       (sources . _%sources447674%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454358_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454357_|)
     #f))
  (define |gxc[1]#_g454360_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454357_|)
     #f))
  (define |gxc[1]#_g454362_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454357_|)
     #f))
  (define |gxc[1]#_g454364_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454357_|)
     #f))
  (define |gxc[1]#_g454369_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454357_|)
     #f))
  (define |gxc[1]#_g454371_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454357_|)
     #f))
  (define |gxc[1]#_g454383_|
    (gx#core-deserialize-mark
     '(0 (self . _%self447599%_) (stx . _%stx447491%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454384_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454383_|)
     #f))
  (define |gxc[1]#_g454386_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454383_|)
     #f))
  (define |gxc[1]#_g454393_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454394_|
    (##structure
     gx#syntax-quote::t
     'call-specializer::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454395_|
    (##structure
     gx#syntax-quote::t
     'make-call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454396_|
    (##structure
     gx#syntax-quote::t
     'call-specializer?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454397_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454398_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454399_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454400_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454401_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454402_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454403_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454404_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454405_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454406_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454407_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454408_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454409_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454410_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454411_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454412_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454413_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454414_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454415_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454416_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454417_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454418_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454419_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454420_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454421_|
    (##structure
     gx#syntax-quote::t
     '!fn-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454422_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454425_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj445804%_)
       (arm . _%arm445865%_)
       (bit . _%bit445927%_)
       (raw . _%raw445923%_)
       (stricter . _%stricter445929%_)
       (name . _%name445921%_)
       (domain . _%domain445806%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454426_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454428_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454430_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454432_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454434_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454436_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454441_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454443_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454425_|)
     #f))
  (define |gxc[1]#_g454501_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454502_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454503_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454504_|
    (##structure
     gx#syntax-quote::t
     'make-::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454505_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454506_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454507_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454508_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454509_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454510_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454511_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454512_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454513_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g454514_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj432464%_)
       ($%expected432527 . _%$%expected432527432533%_)
       (expected . _%expected432538%_)
       ($%expected432585 . _%$%expected432585432591%_)
       ($%projections432528 . _%$%projections432528432535%_)
       (projections . _%projections432466%_)
       ($%projections432586 . _%$%projections432586432593%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g454515_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454514_|)
     #f))
  (define |gxc[1]#_g454516_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454514_|)
     #f))
  (define |gxc[1]#_g454519_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454514_|)
     #f))
  (define |gxc[1]#_g454521_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454514_|)
     #f))
  (define |gxc[1]#_g454528_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454514_|)
     #f))
  (define |gxc[1]#_g454537_|
    (gx#core-deserialize-mark
     '(0 (self . _%self432445%_) (stx . _%stx432338%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g454538_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454537_|)
     #f))
  (define |gxc[1]#_g454540_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g454537_|)
     #f))
  (begin
    (define |gxc[:0:]#::optimize-call|
      (let ((__obj453468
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
         __obj453468
         'gxc#::optimize-call::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj453468 '::optimize-call '3 '#f '#f)
        (##unchecked-structure-set! __obj453468 |gxc[1]#_g454247_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj453468
         '(sources declarations specializers)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453468
         '(sources declarations specializers)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453468
         (cons |gxc[1]#_g454248_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj453468 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj453468 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj453468 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj453468 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj453468 |gxc[1]#_g454249_| '4 '#f '#f)
        (##unchecked-structure-set! __obj453468 |gxc[1]#_g454250_| '15 '#f '#f)
        (##unchecked-structure-set! __obj453468 |gxc[1]#_g454251_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj453468
         (cons (cons 'sources |gxc[1]#_g454252_|)
               (cons (cons 'declarations |gxc[1]#_g454253_|)
                     (cons (cons 'specializers |gxc[1]#_g454254_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453468
         (cons (cons 'sources |gxc[1]#_g454255_|)
               (cons (cons 'declarations |gxc[1]#_g454256_|)
                     (cons (cons 'specializers |gxc[1]#_g454257_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453468
         (cons (cons 'sources |gxc[1]#_g454258_|)
               (cons (cons 'declarations |gxc[1]#_g454259_|)
                     (cons (cons 'specializers |gxc[1]#_g454260_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453468
         (cons (cons 'sources |gxc[1]#_g454261_|)
               (cons (cons 'declarations |gxc[1]#_g454262_|)
                     (cons (cons 'specializers |gxc[1]#_g454263_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453468
         (cons (cons 'specializers |gxc[1]#_g454264_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453468
         (cons (cons 'specializers
                     (list |gxc[1]#_g454265_| |gxc[1]#_g454264_|))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj453468 '() '22 '#f '#f)
        __obj453468))
    (define |gxc[:0:]#@make-::optimize-call|
      (let ((__tmp454275
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::optimize-call)))
            (__tmp454274
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::optimize-call)))
            (__tmp454266
             (cons 'sources:
                   (cons (cons (let ((__tmp454267 |gxc[1]#_g454269_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454267
                                  'sources
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'declarations:
                               (cons (cons (let ((__tmp454270
                                                  |gxc[1]#_g454271_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp454270
                                              'declarations
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'specializers:
                                           (cons (cons (let ((__tmp454272
                                                              |gxc[1]#_g454273_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp454272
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
         __tmp454275
         __tmp454274
         __tmp454266)))
    (define |gxc[:0:]#@::optimize-call-specializers-set!|
      (let ((__tmp454283
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '::optimize-call-specializers-set!)))
            (__tmp454282
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::optimize-call-unchecked-specializers-set!)))
            (__tmp454276
             (cons (cons (let ((__tmp454277 |gxc[1]#_g454278_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454277 '$obj '#f '#f))
                         (cons (let ((__tmp454279 |gxc[1]#_g454280_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp454279 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (cons (let ((__tmp454281 |gxc[1]#_g454273_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454281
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
         __tmp454283
         __tmp454282
         __tmp454276)))
    (define |gxc[:0:]#@apply-optimize-call/method|
      (let ((__tmp454291
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-optimize-call/method)))
            (__tmp454290
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-optimize-call/method)))
            (__tmp454284
             (cons (let ((__tmp454285 |gxc[1]#_g454287_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp454285 'stx '#f '#f))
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
                                                 (cons (let ((__tmp454288
                                                              |gxc[1]#_g454289_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp454288
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g454264_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp454291
         __tmp454290
         __tmp454284)))
    (define |gxc[:0:]#::check-return-type|
      (let ((__obj453472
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
         __obj453472
         'gxc#::check-return-type::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453472
         '::check-return-type
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj453472 |gxc[1]#_g454292_| '5 '#f '#f)
        (##unchecked-structure-set! __obj453472 '(projections) '7 '#f '#f)
        (##unchecked-structure-set! __obj453472 '(projections) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj453472
         (cons |gxc[1]#_g454293_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj453472 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj453472 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj453472 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj453472 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj453472 |gxc[1]#_g454294_| '4 '#f '#f)
        (##unchecked-structure-set! __obj453472 |gxc[1]#_g454295_| '15 '#f '#f)
        (##unchecked-structure-set! __obj453472 |gxc[1]#_g454296_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj453472
         (cons (cons 'projections |gxc[1]#_g454297_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453472
         (cons (cons 'projections |gxc[1]#_g454298_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453472
         (cons (cons 'projections |gxc[1]#_g454299_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453472
         (cons (cons 'projections |gxc[1]#_g454300_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453472
         (cons (cons 'projections (list |gxc[1]#_g454302_| |gxc[1]#_g454264_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453472
         (cons (cons 'projections
                     (list |gxc[1]#_g454303_|
                           (list |gxc[1]#_g454302_| |gxc[1]#_g454264_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj453472 '() '22 '#f '#f)
        __obj453472))
    (define |gxc[:0:]#@make-::check-return-type|
      (let ((__tmp454310
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::check-return-type)))
            (__tmp454309
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::check-return-type)))
            (__tmp454304
             (cons 'projections:
                   (cons (cons (let ((__tmp454305 |gxc[1]#_g454306_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454305
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp454307 |gxc[1]#_g454303_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp454307
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp454308
                                                        |gxc[1]#_g454302_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp454308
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
         __tmp454310
         __tmp454309
         __tmp454304)))
    (define |gxc[:0:]#@::check-return-type-projections-set!|
      (let ((__tmp454319
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::check-return-type-projections-set!)))
            (__tmp454318
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::check-return-type-unchecked-projections-set!)))
            (__tmp454311
             (cons (cons (let ((__tmp454312 |gxc[1]#_g454313_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454312 '$obj '#f '#f))
                         (cons (let ((__tmp454314 |gxc[1]#_g454303_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp454314 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (cons (let ((__tmp454315 |gxc[1]#_g454306_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454315
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp454316 |gxc[1]#_g454303_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp454316
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp454317
                                                        |gxc[1]#_g454302_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp454317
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
         __tmp454319
         __tmp454318
         __tmp454311)))
    (define |gxc[:0:]#@verify-return-types|
      (let ((__tmp454327
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-return-types)))
            (__tmp454326
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-return-types)))
            (__tmp454320
             (cons (let ((__tmp454321 |gxc[1]#_g454323_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp454321 'stx '#f '#f))
                   (cons 'projections:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'projections))
                                     (cons (let ((__tmp454324
                                                  |gxc[1]#_g454325_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp454324
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons |gxc[1]#_g454302_|
                                                       (cons |gxc[1]#_g454264_|
                                                             '()))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp454327
         __tmp454326
         __tmp454320)))
    (define |gxc[:0:]#@procedure-argument-source|
      (let ((__tmp454330
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'procedure-argument-source)))
            (__tmp454329
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__procedure-argument-source)))
            (__tmp454328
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
         __tmp454330
         __tmp454329
         __tmp454328)))
    (define |gxc[:0:]#@optimize-parallel-let%|
      (let ((__tmp454333
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'optimize-parallel-let%)))
            (__tmp454332
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__optimize-parallel-let%)))
            (__tmp454331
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
         __tmp454333
         __tmp454332
         __tmp454331)))
    (define |gxc[:0:]#::collect-mutations-and-guards|
      (let ((__obj453475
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
         __obj453475
         'gxc#::collect-mutations-and-guards::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453475
         '::collect-mutations-and-guards
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj453475 |gxc[1]#_g454334_| '5 '#f '#f)
        (##unchecked-structure-set! __obj453475 '(sources guards) '7 '#f '#f)
        (##unchecked-structure-set!
         __obj453475
         '(changed? widen? sources guards)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453475
         (cons |gxc[1]#_g454335_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj453475 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj453475 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj453475 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj453475 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj453475 |gxc[1]#_g454336_| '4 '#f '#f)
        (##unchecked-structure-set! __obj453475 |gxc[1]#_g454337_| '15 '#f '#f)
        (##unchecked-structure-set! __obj453475 |gxc[1]#_g454338_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj453475
         (cons (cons 'sources |gxc[1]#_g454339_|)
               (cons (cons 'guards |gxc[1]#_g454340_|)
                     (cons (cons 'changed? |gxc[1]#_g454341_|)
                           (cons (cons 'widen? |gxc[1]#_g454342_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453475
         (cons (cons 'sources |gxc[1]#_g454343_|)
               (cons (cons 'guards |gxc[1]#_g454344_|)
                     (cons (cons 'changed? |gxc[1]#_g454345_|)
                           (cons (cons 'widen? |gxc[1]#_g454346_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453475
         (cons (cons 'sources |gxc[1]#_g454347_|)
               (cons (cons 'guards |gxc[1]#_g454348_|)
                     (cons (cons 'changed? |gxc[1]#_g454349_|)
                           (cons (cons 'widen? |gxc[1]#_g454350_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453475
         (cons (cons 'sources |gxc[1]#_g454351_|)
               (cons (cons 'guards |gxc[1]#_g454352_|)
                     (cons (cons 'changed? |gxc[1]#_g454353_|)
                           (cons (cons 'widen? |gxc[1]#_g454354_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453475
         (cons (cons 'guards |gxc[1]#_g454264_|)
               (cons (cons 'sources |gxc[1]#_g454264_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453475
         (cons (cons 'guards (list |gxc[1]#_g454265_| |gxc[1]#_g454264_|))
               (cons (cons 'sources
                           (list |gxc[1]#_g454265_| |gxc[1]#_g454264_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj453475 '() '22 '#f '#f)
        __obj453475))
    (define |gxc[:0:]#@make-::collect-mutations-and-guards|
      (let ((__tmp454366
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::collect-mutations-and-guards)))
            (__tmp454365
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__make-::collect-mutations-and-guards)))
            (__tmp454355
             (cons 'changed?:
                   (cons (cons (let ((__tmp454356 |gxc[1]#_g454358_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454356
                                  'changed?
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'widen?:
                               (cons (cons (let ((__tmp454359
                                                  |gxc[1]#_g454360_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp454359
                                              'widen?
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'sources:
                                           (cons (cons (let ((__tmp454361
                                                              |gxc[1]#_g454362_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp454361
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
                                                       (cons (cons (let ((__tmp454363
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  |gxc[1]#_g454364_|))
                             (declare (not safe))
                             (gx#datum->syntax__% __tmp454363 'guards '#f '#f))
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
         __tmp454366
         __tmp454365
         __tmp454355)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-sources-set!|
      (let ((__tmp454374
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-sources-set!)))
            (__tmp454373
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-sources-set!)))
            (__tmp454367
             (cons (cons (let ((__tmp454368 |gxc[1]#_g454369_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454368 '$obj '#f '#f))
                         (cons (let ((__tmp454370 |gxc[1]#_g454371_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp454370 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp454372 |gxc[1]#_g454362_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454372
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
         __tmp454374
         __tmp454373
         __tmp454367)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-guards-set!|
      (let ((__tmp454380
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-guards-set!)))
            (__tmp454379
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-guards-set!)))
            (__tmp454375
             (cons (cons (let ((__tmp454376 |gxc[1]#_g454369_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454376 '$obj '#f '#f))
                         (cons (let ((__tmp454377 |gxc[1]#_g454371_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp454377 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp454378 |gxc[1]#_g454364_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454378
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
         __tmp454380
         __tmp454379
         __tmp454375)))
    (define |gxc[:0:]#@collect-mutations-and-guards|
      (let ((__tmp454389
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-mutations-and-guards)))
            (__tmp454388
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-mutations-and-guards)))
            (__tmp454381
             (cons (let ((__tmp454382 |gxc[1]#_g454384_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp454382 'stx '#f '#f))
                   (cons 'sources:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'sources))
                                     (cons (let ((__tmp454385
                                                  |gxc[1]#_g454386_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp454385
                                              ':
                                              '#f
                                              '#f))
                                           (cons |gxc[1]#_g454264_| '())))
                               (cons 'guards:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'guards))
                                                 (cons (let ((__tmp454387
                                                              |gxc[1]#_g454386_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp454387
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g454264_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp454389
         __tmp454388
         __tmp454381)))
    (define |gxc[:0:]#@collect-component-guard%|
      (let ((__tmp454392
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-component-guard%)))
            (__tmp454391
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-component-guard%)))
            (__tmp454390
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
         __tmp454392
         __tmp454391
         __tmp454390)))
    (define |gxc[:0:]#call-specializer|
      (let ((__obj453487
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
         __obj453487
         'gxc#call-specializer::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj453487 'call-specializer '3 '#f '#f)
        (##unchecked-structure-set! __obj453487 |gxc[1]#_g454393_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj453487
         '(name raw arm domain bit stricter)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453487
         '(name raw arm domain bit stricter)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj453487 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj453487 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj453487 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj453487 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj453487 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj453487 |gxc[1]#_g454394_| '4 '#f '#f)
        (##unchecked-structure-set! __obj453487 |gxc[1]#_g454395_| '15 '#f '#f)
        (##unchecked-structure-set! __obj453487 |gxc[1]#_g454396_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj453487
         (cons (cons 'name |gxc[1]#_g454397_|)
               (cons (cons 'raw |gxc[1]#_g454398_|)
                     (cons (cons 'arm |gxc[1]#_g454399_|)
                           (cons (cons 'domain |gxc[1]#_g454400_|)
                                 (cons (cons 'bit |gxc[1]#_g454401_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g454402_|)
                                             '()))))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453487
         (cons (cons 'name |gxc[1]#_g454403_|)
               (cons (cons 'raw |gxc[1]#_g454404_|)
                     (cons (cons 'arm |gxc[1]#_g454405_|)
                           (cons (cons 'domain |gxc[1]#_g454406_|)
                                 (cons (cons 'bit |gxc[1]#_g454407_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g454408_|)
                                             '()))))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453487
         (cons (cons 'name |gxc[1]#_g454409_|)
               (cons (cons 'raw |gxc[1]#_g454410_|)
                     (cons (cons 'arm |gxc[1]#_g454411_|)
                           (cons (cons 'domain |gxc[1]#_g454412_|)
                                 (cons (cons 'bit |gxc[1]#_g454413_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g454414_|)
                                             '()))))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453487
         (cons (cons 'name |gxc[1]#_g454415_|)
               (cons (cons 'raw |gxc[1]#_g454416_|)
                     (cons (cons 'arm |gxc[1]#_g454417_|)
                           (cons (cons 'domain |gxc[1]#_g454418_|)
                                 (cons (cons 'bit |gxc[1]#_g454419_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g454420_|)
                                             '()))))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453487
         (cons (cons 'arm |gxc[1]#_g454421_|)
               (cons (cons 'domain |gxc[1]#_g454422_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453487
         (cons (cons 'arm (list |gxc[1]#_g454265_| |gxc[1]#_g454421_|))
               (cons (cons 'domain
                           (list |gxc[1]#_g454265_| |gxc[1]#_g454422_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj453487 '() '22 '#f '#f)
        __obj453487))
    (define |gxc[:0:]#@make-call-specializer|
      (let ((__tmp454438
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-call-specializer)))
            (__tmp454437
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-call-specializer)))
            (__tmp454423
             (cons (let ((__tmp454424 |gxc[1]#_g454426_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp454424 'name '#f '#f))
                   (cons (let ((__tmp454427 |gxc[1]#_g454428_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454427 'raw '#f '#f))
                         (cons (cons (let ((__tmp454429 |gxc[1]#_g454430_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp454429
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
                               (cons (cons (let ((__tmp454431
                                                  |gxc[1]#_g454432_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp454431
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
                                     (cons (let ((__tmp454433
                                                  |gxc[1]#_g454434_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp454433
                                              'bit
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp454435
                                                        |gxc[1]#_g454436_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp454435
                                                    'stricter
                                                    '#f
                                                    '#f))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp454438
         __tmp454437
         __tmp454423)))
    (define |gxc[:0:]#@call-specializer-arm-set!|
      (let ((__tmp454446
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-arm-set!)))
            (__tmp454445
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-arm-set!)))
            (__tmp454439
             (cons (cons (let ((__tmp454440 |gxc[1]#_g454441_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454440 '$obj '#f '#f))
                         (cons (let ((__tmp454442 |gxc[1]#_g454443_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp454442 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp454444 |gxc[1]#_g454430_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454444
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
         __tmp454446
         __tmp454445
         __tmp454439)))
    (define |gxc[:0:]#@call-specializer-domain-set!|
      (let ((__tmp454452
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-domain-set!)))
            (__tmp454451
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-domain-set!)))
            (__tmp454447
             (cons (cons (let ((__tmp454448 |gxc[1]#_g454441_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454448 '$obj '#f '#f))
                         (cons (let ((__tmp454449 |gxc[1]#_g454443_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp454449 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp454450 |gxc[1]#_g454432_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454450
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
         __tmp454452
         __tmp454451
         __tmp454447)))
    (define |gxc[:0:]#@visible-call-specializers|
      (let ((__tmp454455
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'visible-call-specializers)))
            (__tmp454454
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__visible-call-specializers)))
            (__tmp454453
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
         __tmp454455
         __tmp454454
         __tmp454453)))
    (define |gxc[:0:]#@select-procedure-specializer|
      (let ((__tmp454458
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'select-procedure-specializer)))
            (__tmp454457
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__select-procedure-specializer)))
            (__tmp454456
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
         __tmp454458
         __tmp454457
         __tmp454456)))
    (define |gxc[:0:]#@primitive-initializer?|
      (let ((__tmp454461
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'primitive-initializer?)))
            (__tmp454460
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__primitive-initializer?)))
            (__tmp454459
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
         __tmp454461
         __tmp454460
         __tmp454459)))
    (define |gxc[:0:]#@lambda-cast-arm|
      (let ((__tmp454464
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'lambda-cast-arm)))
            (__tmp454463
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__lambda-cast-arm)))
            (__tmp454462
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
         __tmp454464
         __tmp454463
         __tmp454462)))
    (define |gxc[:0:]#@cast-source-arms|
      (let ((__tmp454467
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'cast-source-arms)))
            (__tmp454466
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__cast-source-arms)))
            (__tmp454465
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
         __tmp454467
         __tmp454466
         __tmp454465)))
    (define |gxc[:0:]#@callable-cast-arms|
      (let ((__tmp454470
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-arms)))
            (__tmp454469
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-arms)))
            (__tmp454468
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
         __tmp454470
         __tmp454469
         __tmp454468)))
    (define |gxc[:0:]#@accepts-positional-arity?|
      (let ((__tmp454473
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'accepts-positional-arity?)))
            (__tmp454472
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__accepts-positional-arity?)))
            (__tmp454471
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
         __tmp454473
         __tmp454472
         __tmp454471)))
    (define |gxc[:0:]#@callable-cast-mismatch|
      (let ((__tmp454476
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-mismatch)))
            (__tmp454475
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-mismatch)))
            (__tmp454474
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
         __tmp454476
         __tmp454475
         __tmp454474)))
    (define |gxc[:0:]#@quantified-cast-mismatch|
      (let ((__tmp454479
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-cast-mismatch)))
            (__tmp454478
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-cast-mismatch)))
            (__tmp454477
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
         __tmp454479
         __tmp454478
         __tmp454477)))
    (define |gxc[:0:]#@quantified-call-result|
      (let ((__tmp454482
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-call-result)))
            (__tmp454481
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-call-result)))
            (__tmp454480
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
         __tmp454482
         __tmp454481
         __tmp454480)))
    (define |gxc[:0:]#@quantified-application-type|
      (let ((__tmp454485
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-application-type)))
            (__tmp454484
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-application-type)))
            (__tmp454483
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
         __tmp454485
         __tmp454484
         __tmp454483)))
    (define |gxc[:0:]#@instantiate-method-implementation|
      (let ((__tmp454488
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'instantiate-method-implementation)))
            (__tmp454487
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__instantiate-method-implementation)))
            (__tmp454486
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
         __tmp454488
         __tmp454487
         __tmp454486)))
    (define |gxc[:0:]#@check-callable-cast!|
      (let ((__tmp454491
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-callable-cast!)))
            (__tmp454490
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-callable-cast!)))
            (__tmp454489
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
         __tmp454491
         __tmp454490
         __tmp454489)))
    (define |gxc[:0:]#@fn-union?|
      (let ((__tmp454494
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fn-union?)))
            (__tmp454493
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fn-union?)))
            (__tmp454492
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
         __tmp454494
         __tmp454493
         __tmp454492)))
    (define |gxc[:0:]#@check-fn-union-call!|
      (let ((__tmp454497
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-fn-union-call!)))
            (__tmp454496
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-fn-union-call!)))
            (__tmp454495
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
         __tmp454497
         __tmp454496
         __tmp454495)))
    (define |gxc[:0:]#@apply-check-return-type-begin-annotation%|
      (let ((__tmp454500
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                'apply-check-return-type-begin-annotation%)))
            (__tmp454499
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__apply-check-return-type-begin-annotation%)))
            (__tmp454498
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
         __tmp454500
         __tmp454499
         __tmp454498)))
    (define |gxc[:0:]#::contextual-result|
      (let ((__obj453509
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
         __obj453509
         'gxc#::contextual-result::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         '::contextual-result
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj453509 |gxc[1]#_g454501_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj453509
         '(expected projections)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         '(expected projections)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         (cons |gxc[1]#_g454502_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj453509 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj453509 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj453509 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj453509 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj453509 |gxc[1]#_g454503_| '4 '#f '#f)
        (##unchecked-structure-set! __obj453509 |gxc[1]#_g454504_| '15 '#f '#f)
        (##unchecked-structure-set! __obj453509 |gxc[1]#_g454505_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj453509
         (cons (cons 'expected |gxc[1]#_g454506_|)
               (cons (cons 'projections |gxc[1]#_g454507_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         (cons (cons 'expected |gxc[1]#_g454508_|)
               (cons (cons 'projections |gxc[1]#_g454509_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         (cons (cons 'expected |gxc[1]#_g454510_|)
               (cons (cons 'projections |gxc[1]#_g454511_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         (cons (cons 'expected |gxc[1]#_g454512_|)
               (cons (cons 'projections |gxc[1]#_g454513_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         (cons (cons 'projections (list |gxc[1]#_g454515_| |gxc[1]#_g454264_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj453509
         (cons (cons 'projections
                     (list |gxc[1]#_g454516_|
                           (list |gxc[1]#_g454515_| |gxc[1]#_g454264_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj453509 '() '22 '#f '#f)
        __obj453509))
    (define |gxc[:0:]#@make-::contextual-result|
      (let ((__tmp454525
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::contextual-result)))
            (__tmp454524
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::contextual-result)))
            (__tmp454517
             (cons 'expected:
                   (cons (cons (let ((__tmp454518 |gxc[1]#_g454519_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454518
                                  'expected
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'projections:
                               (cons (cons (let ((__tmp454520
                                                  |gxc[1]#_g454521_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp454520
                                              'projections
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp454522
                                                        |gxc[1]#_g454516_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp454522
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp454523
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g454515_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp454523 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp454525
         __tmp454524
         __tmp454517)))
    (define |gxc[:0:]#@::contextual-result-projections-set!|
      (let ((__tmp454534
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::contextual-result-projections-set!)))
            (__tmp454533
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::contextual-result-unchecked-projections-set!)))
            (__tmp454526
             (cons (cons (let ((__tmp454527 |gxc[1]#_g454528_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp454527 '$obj '#f '#f))
                         (cons (let ((__tmp454529 |gxc[1]#_g454516_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp454529 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (cons (let ((__tmp454530 |gxc[1]#_g454521_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp454530
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp454531 |gxc[1]#_g454516_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp454531
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp454532
                                                        |gxc[1]#_g454515_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp454532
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
         __tmp454534
         __tmp454533
         __tmp454526)))
    (define |gxc[:0:]#@apply-contextual-result|
      (let ((__tmp454542
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-contextual-result)))
            (__tmp454541
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-contextual-result)))
            (__tmp454535
             (cons (let ((__tmp454536 |gxc[1]#_g454538_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp454536 'stx '#f '#f))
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
                                                 (cons (let ((__tmp454539
                                                              |gxc[1]#_g454540_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp454539
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons (cons |gxc[1]#_g454515_|
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons |gxc[1]#_g454264_| '()))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp454542
         __tmp454541
         __tmp454535)))
    (define |gxc[:0:]#@contextual-result-if%|
      (let ((__tmp454545
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-if%)))
            (__tmp454544
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-if%)))
            (__tmp454543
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
         __tmp454545
         __tmp454544
         __tmp454543)))
    (define |gxc[:0:]#@contextual-result-call%|
      (let ((__tmp454548
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-call%)))
            (__tmp454547
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-call%)))
            (__tmp454546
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
         __tmp454548
         __tmp454547
         __tmp454546)))))
