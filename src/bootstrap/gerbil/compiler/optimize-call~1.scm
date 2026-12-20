(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g453113_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453114_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453115_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453116_|
    (##structure
     gx#syntax-quote::t
     'make-::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453117_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453118_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453119_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453120_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453121_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453122_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453123_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453124_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453125_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453126_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453127_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453128_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453129_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-unchecked-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453130_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453131_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453134_|
    (gx#core-deserialize-mark
     '(0
       ($%declarations449241 . _%$%declarations449241449249%_)
       ($%specializers449242 . _%$%specializers449242449251%_)
       (sources . _%sources449197%_)
       (specializers . _%specializers449130%_)
       ($%sources449240 . _%$%sources449240449247%_)
       ($%sources449183 . _%$%sources449183449190%_)
       ($%declarations449184 . _%$%declarations449184449192%_)
       ($%specializers449185 . _%$%specializers449185449194%_)
       ($obj . _%$obj449128%_)
       (declarations . _%declarations449200%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453135_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453134_|)
     #f))
  (define |gxc[1]#_g453137_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453134_|)
     #f))
  (define |gxc[1]#_g453139_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453134_|)
     #f))
  (define |gxc[1]#_g453144_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453134_|)
     #f))
  (define |gxc[1]#_g453146_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453134_|)
     #f))
  (define |gxc[1]#_g453152_|
    (gx#core-deserialize-mark
     '(0 (self . _%self449109%_) (stx . _%stx449014%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453153_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453152_|)
     #f))
  (define |gxc[1]#_g453155_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453152_|)
     #f))
  (define |gxc[1]#_g453158_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453159_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453160_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453161_|
    (##structure
     gx#syntax-quote::t
     'make-::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453162_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453163_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453164_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453165_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453166_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453167_|
    (gx#core-deserialize-mark
     '(0
       (projections . _%projections448814%_)
       ($%projections448875 . _%$%projections448875448880%_)
       ($%projections448926 . _%$%projections448926448931%_)
       ($obj . _%$obj448812%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453168_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453167_|)
     #f))
  (define |gxc[1]#_g453169_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453167_|)
     #f))
  (define |gxc[1]#_g453172_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453167_|)
     #f))
  (define |gxc[1]#_g453179_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453167_|)
     #f))
  (define |gxc[1]#_g453188_|
    (gx#core-deserialize-mark
     '(0 (self . _%self448793%_) (stx . _%stx448698%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453189_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453188_|)
     #f))
  (define |gxc[1]#_g453191_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453188_|)
     #f))
  (define |gxc[1]#_g453200_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453201_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutable-type-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453202_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453203_|
    (##structure
     gx#syntax-quote::t
     'make-::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453204_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453205_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453206_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453207_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453208_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453209_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453210_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453211_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453212_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453213_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453214_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453215_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453216_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453217_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453218_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453219_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453220_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453223_|
    (gx#core-deserialize-mark
     '(0
       ($%widen?446597 . _%$%widen?446597446606%_)
       ($%widen?446663 . _%$%widen?446663446672%_)
       ($%changed?446662 . _%$%changed?446662446670%_)
       (widen? . _%widen?446616%_)
       (changed? . _%changed?446613%_)
       ($%guards446599 . _%$%guards446599446610%_)
       ($%sources446598 . _%$%sources446598446608%_)
       (sources . _%sources446543%_)
       ($%sources446664 . _%$%sources446664446674%_)
       ($%changed?446596 . _%$%changed?446596446604%_)
       (guards . _%guards446489%_)
       ($obj . _%$obj446487%_)
       ($%guards446665 . _%$%guards446665446676%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453224_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453223_|)
     #f))
  (define |gxc[1]#_g453226_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453223_|)
     #f))
  (define |gxc[1]#_g453228_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453223_|)
     #f))
  (define |gxc[1]#_g453230_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453223_|)
     #f))
  (define |gxc[1]#_g453235_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453223_|)
     #f))
  (define |gxc[1]#_g453237_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453223_|)
     #f))
  (define |gxc[1]#_g453249_|
    (gx#core-deserialize-mark
     '(0 (self . _%self446468%_) (stx . _%stx446360%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453250_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453249_|)
     #f))
  (define |gxc[1]#_g453252_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453249_|)
     #f))
  (define |gxc[1]#_g453259_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453260_|
    (##structure
     gx#syntax-quote::t
     'call-specializer::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453261_|
    (##structure
     gx#syntax-quote::t
     'make-call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453262_|
    (##structure
     gx#syntax-quote::t
     'call-specializer?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453263_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453264_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453265_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453266_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453267_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453268_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453269_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453270_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453271_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453272_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453273_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453274_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453275_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453276_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453277_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453278_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453279_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453280_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453281_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453282_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453283_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453284_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453285_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453286_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453287_|
    (##structure
     gx#syntax-quote::t
     '!fn-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453288_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453291_|
    (gx#core-deserialize-mark
     '(0
       (arm . _%arm444734%_)
       (domain . _%domain444675%_)
       (name . _%name444790%_)
       (raw . _%raw444792%_)
       (bit . _%bit444796%_)
       (stricter . _%stricter444798%_)
       ($obj . _%$obj444673%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453292_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453294_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453296_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453298_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453300_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453302_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453307_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453309_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453291_|)
     #f))
  (define |gxc[1]#_g453367_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453368_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453369_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453370_|
    (##structure
     gx#syntax-quote::t
     'make-::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453371_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453372_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453373_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453374_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453375_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453376_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453377_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453378_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453379_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g453380_|
    (gx#core-deserialize-mark
     '(0
       ($%projections431397 . _%$%projections431397431404%_)
       (projections . _%projections431335%_)
       ($%expected431454 . _%$%expected431454431460%_)
       (expected . _%expected431407%_)
       ($%projections431455 . _%$%projections431455431462%_)
       ($obj . _%$obj431333%_)
       ($%expected431396 . _%$%expected431396431402%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g453381_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453380_|)
     #f))
  (define |gxc[1]#_g453382_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453380_|)
     #f))
  (define |gxc[1]#_g453385_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453380_|)
     #f))
  (define |gxc[1]#_g453387_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453380_|)
     #f))
  (define |gxc[1]#_g453394_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453380_|)
     #f))
  (define |gxc[1]#_g453403_|
    (gx#core-deserialize-mark
     '(0 (self . _%self431314%_) (stx . _%stx431207%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g453404_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453403_|)
     #f))
  (define |gxc[1]#_g453406_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g453403_|)
     #f))
  (begin
    (define |gxc[:0:]#::optimize-call|
      (let ((__obj452337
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
         __obj452337
         'gxc#::optimize-call::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj452337 '::optimize-call '3 '#f '#f)
        (##unchecked-structure-set! __obj452337 |gxc[1]#_g453113_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj452337
         '(sources declarations specializers)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452337
         '(sources declarations specializers)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452337
         (cons |gxc[1]#_g453114_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452337 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452337 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452337 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452337 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452337 |gxc[1]#_g453115_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452337 |gxc[1]#_g453116_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452337 |gxc[1]#_g453117_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452337
         (cons (cons 'sources |gxc[1]#_g453118_|)
               (cons (cons 'declarations |gxc[1]#_g453119_|)
                     (cons (cons 'specializers |gxc[1]#_g453120_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452337
         (cons (cons 'sources |gxc[1]#_g453121_|)
               (cons (cons 'declarations |gxc[1]#_g453122_|)
                     (cons (cons 'specializers |gxc[1]#_g453123_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452337
         (cons (cons 'sources |gxc[1]#_g453124_|)
               (cons (cons 'declarations |gxc[1]#_g453125_|)
                     (cons (cons 'specializers |gxc[1]#_g453126_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452337
         (cons (cons 'sources |gxc[1]#_g453127_|)
               (cons (cons 'declarations |gxc[1]#_g453128_|)
                     (cons (cons 'specializers |gxc[1]#_g453129_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452337
         (cons (cons 'specializers |gxc[1]#_g453130_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452337
         (cons (cons 'specializers
                     (list |gxc[1]#_g453131_| |gxc[1]#_g453130_|))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452337 '() '22 '#f '#f)
        __obj452337))
    (define |gxc[:0:]#@make-::optimize-call|
      (let ((__tmp453141
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::optimize-call)))
            (__tmp453140
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::optimize-call)))
            (__tmp453132
             (cons 'sources:
                   (cons (cons (let ((__tmp453133 |gxc[1]#_g453135_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453133
                                  'sources
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'declarations:
                               (cons (cons (let ((__tmp453136
                                                  |gxc[1]#_g453137_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453136
                                              'declarations
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'specializers:
                                           (cons (cons (let ((__tmp453138
                                                              |gxc[1]#_g453139_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453138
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
         __tmp453141
         __tmp453140
         __tmp453132)))
    (define |gxc[:0:]#@::optimize-call-specializers-set!|
      (let ((__tmp453149
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '::optimize-call-specializers-set!)))
            (__tmp453148
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::optimize-call-unchecked-specializers-set!)))
            (__tmp453142
             (cons (cons (let ((__tmp453143 |gxc[1]#_g453144_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453143 '$obj '#f '#f))
                         (cons (let ((__tmp453145 |gxc[1]#_g453146_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453145 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (cons (let ((__tmp453147 |gxc[1]#_g453139_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453147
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
         __tmp453149
         __tmp453148
         __tmp453142)))
    (define |gxc[:0:]#@apply-optimize-call/method|
      (let ((__tmp453157
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-optimize-call/method)))
            (__tmp453156
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-optimize-call/method)))
            (__tmp453150
             (cons (let ((__tmp453151 |gxc[1]#_g453153_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453151 'stx '#f '#f))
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
                                                 (cons (let ((__tmp453154
                                                              |gxc[1]#_g453155_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453154
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g453130_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453157
         __tmp453156
         __tmp453150)))
    (define |gxc[:0:]#::check-return-type|
      (let ((__obj452341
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
         __obj452341
         'gxc#::check-return-type::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452341
         '::check-return-type
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj452341 |gxc[1]#_g453158_| '5 '#f '#f)
        (##unchecked-structure-set! __obj452341 '(projections) '7 '#f '#f)
        (##unchecked-structure-set! __obj452341 '(projections) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj452341
         (cons |gxc[1]#_g453159_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452341 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452341 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452341 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452341 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452341 |gxc[1]#_g453160_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452341 |gxc[1]#_g453161_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452341 |gxc[1]#_g453162_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452341
         (cons (cons 'projections |gxc[1]#_g453163_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452341
         (cons (cons 'projections |gxc[1]#_g453164_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452341
         (cons (cons 'projections |gxc[1]#_g453165_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452341
         (cons (cons 'projections |gxc[1]#_g453166_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452341
         (cons (cons 'projections (list |gxc[1]#_g453168_| |gxc[1]#_g453130_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452341
         (cons (cons 'projections
                     (list |gxc[1]#_g453169_|
                           (list |gxc[1]#_g453168_| |gxc[1]#_g453130_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452341 '() '22 '#f '#f)
        __obj452341))
    (define |gxc[:0:]#@make-::check-return-type|
      (let ((__tmp453176
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::check-return-type)))
            (__tmp453175
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::check-return-type)))
            (__tmp453170
             (cons 'projections:
                   (cons (cons (let ((__tmp453171 |gxc[1]#_g453172_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453171
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp453173 |gxc[1]#_g453169_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453173
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp453174
                                                        |gxc[1]#_g453168_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453174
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
         __tmp453176
         __tmp453175
         __tmp453170)))
    (define |gxc[:0:]#@::check-return-type-projections-set!|
      (let ((__tmp453185
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::check-return-type-projections-set!)))
            (__tmp453184
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::check-return-type-unchecked-projections-set!)))
            (__tmp453177
             (cons (cons (let ((__tmp453178 |gxc[1]#_g453179_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453178 '$obj '#f '#f))
                         (cons (let ((__tmp453180 |gxc[1]#_g453169_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453180 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (cons (let ((__tmp453181 |gxc[1]#_g453172_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453181
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp453182 |gxc[1]#_g453169_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453182
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp453183
                                                        |gxc[1]#_g453168_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453183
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
         __tmp453185
         __tmp453184
         __tmp453177)))
    (define |gxc[:0:]#@verify-return-types|
      (let ((__tmp453193
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-return-types)))
            (__tmp453192
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-return-types)))
            (__tmp453186
             (cons (let ((__tmp453187 |gxc[1]#_g453189_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453187 'stx '#f '#f))
                   (cons 'projections:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'projections))
                                     (cons (let ((__tmp453190
                                                  |gxc[1]#_g453191_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453190
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons |gxc[1]#_g453168_|
                                                       (cons |gxc[1]#_g453130_|
                                                             '()))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453193
         __tmp453192
         __tmp453186)))
    (define |gxc[:0:]#@procedure-argument-source|
      (let ((__tmp453196
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'procedure-argument-source)))
            (__tmp453195
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__procedure-argument-source)))
            (__tmp453194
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
         __tmp453196
         __tmp453195
         __tmp453194)))
    (define |gxc[:0:]#@optimize-parallel-let%|
      (let ((__tmp453199
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'optimize-parallel-let%)))
            (__tmp453198
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__optimize-parallel-let%)))
            (__tmp453197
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
         __tmp453199
         __tmp453198
         __tmp453197)))
    (define |gxc[:0:]#::collect-mutations-and-guards|
      (let ((__obj452344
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
         __obj452344
         'gxc#::collect-mutations-and-guards::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452344
         '::collect-mutations-and-guards
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj452344 |gxc[1]#_g453200_| '5 '#f '#f)
        (##unchecked-structure-set! __obj452344 '(sources guards) '7 '#f '#f)
        (##unchecked-structure-set!
         __obj452344
         '(changed? widen? sources guards)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452344
         (cons |gxc[1]#_g453201_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452344 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452344 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452344 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452344 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452344 |gxc[1]#_g453202_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452344 |gxc[1]#_g453203_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452344 |gxc[1]#_g453204_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452344
         (cons (cons 'sources |gxc[1]#_g453205_|)
               (cons (cons 'guards |gxc[1]#_g453206_|)
                     (cons (cons 'changed? |gxc[1]#_g453207_|)
                           (cons (cons 'widen? |gxc[1]#_g453208_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452344
         (cons (cons 'sources |gxc[1]#_g453209_|)
               (cons (cons 'guards |gxc[1]#_g453210_|)
                     (cons (cons 'changed? |gxc[1]#_g453211_|)
                           (cons (cons 'widen? |gxc[1]#_g453212_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452344
         (cons (cons 'sources |gxc[1]#_g453213_|)
               (cons (cons 'guards |gxc[1]#_g453214_|)
                     (cons (cons 'changed? |gxc[1]#_g453215_|)
                           (cons (cons 'widen? |gxc[1]#_g453216_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452344
         (cons (cons 'sources |gxc[1]#_g453217_|)
               (cons (cons 'guards |gxc[1]#_g453218_|)
                     (cons (cons 'changed? |gxc[1]#_g453219_|)
                           (cons (cons 'widen? |gxc[1]#_g453220_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452344
         (cons (cons 'sources |gxc[1]#_g453130_|)
               (cons (cons 'guards |gxc[1]#_g453130_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452344
         (cons (cons 'sources (list |gxc[1]#_g453131_| |gxc[1]#_g453130_|))
               (cons (cons 'guards
                           (list |gxc[1]#_g453131_| |gxc[1]#_g453130_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452344 '() '22 '#f '#f)
        __obj452344))
    (define |gxc[:0:]#@make-::collect-mutations-and-guards|
      (let ((__tmp453232
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::collect-mutations-and-guards)))
            (__tmp453231
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__make-::collect-mutations-and-guards)))
            (__tmp453221
             (cons 'changed?:
                   (cons (cons (let ((__tmp453222 |gxc[1]#_g453224_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453222
                                  'changed?
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'widen?:
                               (cons (cons (let ((__tmp453225
                                                  |gxc[1]#_g453226_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453225
                                              'widen?
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'sources:
                                           (cons (cons (let ((__tmp453227
                                                              |gxc[1]#_g453228_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453227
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
                                                       (cons (cons (let ((__tmp453229
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  |gxc[1]#_g453230_|))
                             (declare (not safe))
                             (gx#datum->syntax__% __tmp453229 'guards '#f '#f))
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
         __tmp453232
         __tmp453231
         __tmp453221)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-sources-set!|
      (let ((__tmp453240
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-sources-set!)))
            (__tmp453239
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-sources-set!)))
            (__tmp453233
             (cons (cons (let ((__tmp453234 |gxc[1]#_g453235_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453234 '$obj '#f '#f))
                         (cons (let ((__tmp453236 |gxc[1]#_g453237_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453236 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp453238 |gxc[1]#_g453228_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453238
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
         __tmp453240
         __tmp453239
         __tmp453233)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-guards-set!|
      (let ((__tmp453246
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-guards-set!)))
            (__tmp453245
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-guards-set!)))
            (__tmp453241
             (cons (cons (let ((__tmp453242 |gxc[1]#_g453235_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453242 '$obj '#f '#f))
                         (cons (let ((__tmp453243 |gxc[1]#_g453237_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453243 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp453244 |gxc[1]#_g453230_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453244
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
         __tmp453246
         __tmp453245
         __tmp453241)))
    (define |gxc[:0:]#@collect-mutations-and-guards|
      (let ((__tmp453255
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-mutations-and-guards)))
            (__tmp453254
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-mutations-and-guards)))
            (__tmp453247
             (cons (let ((__tmp453248 |gxc[1]#_g453250_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453248 'stx '#f '#f))
                   (cons 'sources:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'sources))
                                     (cons (let ((__tmp453251
                                                  |gxc[1]#_g453252_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453251
                                              ':
                                              '#f
                                              '#f))
                                           (cons |gxc[1]#_g453130_| '())))
                               (cons 'guards:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'guards))
                                                 (cons (let ((__tmp453253
                                                              |gxc[1]#_g453252_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453253
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g453130_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453255
         __tmp453254
         __tmp453247)))
    (define |gxc[:0:]#@collect-component-guard%|
      (let ((__tmp453258
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-component-guard%)))
            (__tmp453257
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-component-guard%)))
            (__tmp453256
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
         __tmp453258
         __tmp453257
         __tmp453256)))
    (define |gxc[:0:]#call-specializer|
      (let ((__obj452356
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
         __obj452356
         'gxc#call-specializer::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj452356 'call-specializer '3 '#f '#f)
        (##unchecked-structure-set! __obj452356 |gxc[1]#_g453259_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj452356
         '(name raw arm domain bit stricter)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452356
         '(name raw arm domain bit stricter)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj452356 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj452356 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj452356 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452356 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452356 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452356 |gxc[1]#_g453260_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452356 |gxc[1]#_g453261_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452356 |gxc[1]#_g453262_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452356
         (cons (cons 'name |gxc[1]#_g453263_|)
               (cons (cons 'raw |gxc[1]#_g453264_|)
                     (cons (cons 'arm |gxc[1]#_g453265_|)
                           (cons (cons 'domain |gxc[1]#_g453266_|)
                                 (cons (cons 'bit |gxc[1]#_g453267_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453268_|)
                                             '()))))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452356
         (cons (cons 'name |gxc[1]#_g453269_|)
               (cons (cons 'raw |gxc[1]#_g453270_|)
                     (cons (cons 'arm |gxc[1]#_g453271_|)
                           (cons (cons 'domain |gxc[1]#_g453272_|)
                                 (cons (cons 'bit |gxc[1]#_g453273_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453274_|)
                                             '()))))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452356
         (cons (cons 'name |gxc[1]#_g453275_|)
               (cons (cons 'raw |gxc[1]#_g453276_|)
                     (cons (cons 'arm |gxc[1]#_g453277_|)
                           (cons (cons 'domain |gxc[1]#_g453278_|)
                                 (cons (cons 'bit |gxc[1]#_g453279_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453280_|)
                                             '()))))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452356
         (cons (cons 'name |gxc[1]#_g453281_|)
               (cons (cons 'raw |gxc[1]#_g453282_|)
                     (cons (cons 'arm |gxc[1]#_g453283_|)
                           (cons (cons 'domain |gxc[1]#_g453284_|)
                                 (cons (cons 'bit |gxc[1]#_g453285_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g453286_|)
                                             '()))))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452356
         (cons (cons 'arm |gxc[1]#_g453287_|)
               (cons (cons 'domain |gxc[1]#_g453288_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452356
         (cons (cons 'arm (list |gxc[1]#_g453131_| |gxc[1]#_g453287_|))
               (cons (cons 'domain
                           (list |gxc[1]#_g453131_| |gxc[1]#_g453288_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452356 '() '22 '#f '#f)
        __obj452356))
    (define |gxc[:0:]#@make-call-specializer|
      (let ((__tmp453304
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-call-specializer)))
            (__tmp453303
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-call-specializer)))
            (__tmp453289
             (cons (let ((__tmp453290 |gxc[1]#_g453292_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453290 'name '#f '#f))
                   (cons (let ((__tmp453293 |gxc[1]#_g453294_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453293 'raw '#f '#f))
                         (cons (cons (let ((__tmp453295 |gxc[1]#_g453296_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453295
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
                               (cons (cons (let ((__tmp453297
                                                  |gxc[1]#_g453298_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453297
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
                                     (cons (let ((__tmp453299
                                                  |gxc[1]#_g453300_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453299
                                              'bit
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp453301
                                                        |gxc[1]#_g453302_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453301
                                                    'stricter
                                                    '#f
                                                    '#f))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453304
         __tmp453303
         __tmp453289)))
    (define |gxc[:0:]#@call-specializer-arm-set!|
      (let ((__tmp453312
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-arm-set!)))
            (__tmp453311
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-arm-set!)))
            (__tmp453305
             (cons (cons (let ((__tmp453306 |gxc[1]#_g453307_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453306 '$obj '#f '#f))
                         (cons (let ((__tmp453308 |gxc[1]#_g453309_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453308 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp453310 |gxc[1]#_g453296_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453310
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
         __tmp453312
         __tmp453311
         __tmp453305)))
    (define |gxc[:0:]#@call-specializer-domain-set!|
      (let ((__tmp453318
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-domain-set!)))
            (__tmp453317
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-domain-set!)))
            (__tmp453313
             (cons (cons (let ((__tmp453314 |gxc[1]#_g453307_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453314 '$obj '#f '#f))
                         (cons (let ((__tmp453315 |gxc[1]#_g453309_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453315 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp453316 |gxc[1]#_g453298_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453316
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
         __tmp453318
         __tmp453317
         __tmp453313)))
    (define |gxc[:0:]#@visible-call-specializers|
      (let ((__tmp453321
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'visible-call-specializers)))
            (__tmp453320
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__visible-call-specializers)))
            (__tmp453319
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
         __tmp453321
         __tmp453320
         __tmp453319)))
    (define |gxc[:0:]#@select-procedure-specializer|
      (let ((__tmp453324
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'select-procedure-specializer)))
            (__tmp453323
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__select-procedure-specializer)))
            (__tmp453322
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
         __tmp453324
         __tmp453323
         __tmp453322)))
    (define |gxc[:0:]#@primitive-initializer?|
      (let ((__tmp453327
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'primitive-initializer?)))
            (__tmp453326
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__primitive-initializer?)))
            (__tmp453325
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
         __tmp453327
         __tmp453326
         __tmp453325)))
    (define |gxc[:0:]#@lambda-cast-arm|
      (let ((__tmp453330
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'lambda-cast-arm)))
            (__tmp453329
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__lambda-cast-arm)))
            (__tmp453328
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
         __tmp453330
         __tmp453329
         __tmp453328)))
    (define |gxc[:0:]#@cast-source-arms|
      (let ((__tmp453333
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'cast-source-arms)))
            (__tmp453332
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__cast-source-arms)))
            (__tmp453331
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
         __tmp453333
         __tmp453332
         __tmp453331)))
    (define |gxc[:0:]#@callable-cast-arms|
      (let ((__tmp453336
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-arms)))
            (__tmp453335
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-arms)))
            (__tmp453334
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
         __tmp453336
         __tmp453335
         __tmp453334)))
    (define |gxc[:0:]#@accepts-positional-arity?|
      (let ((__tmp453339
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'accepts-positional-arity?)))
            (__tmp453338
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__accepts-positional-arity?)))
            (__tmp453337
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
         __tmp453339
         __tmp453338
         __tmp453337)))
    (define |gxc[:0:]#@callable-cast-mismatch|
      (let ((__tmp453342
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-mismatch)))
            (__tmp453341
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-mismatch)))
            (__tmp453340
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
         __tmp453342
         __tmp453341
         __tmp453340)))
    (define |gxc[:0:]#@quantified-cast-mismatch|
      (let ((__tmp453345
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-cast-mismatch)))
            (__tmp453344
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-cast-mismatch)))
            (__tmp453343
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
         __tmp453345
         __tmp453344
         __tmp453343)))
    (define |gxc[:0:]#@quantified-call-result|
      (let ((__tmp453348
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-call-result)))
            (__tmp453347
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-call-result)))
            (__tmp453346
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
         __tmp453348
         __tmp453347
         __tmp453346)))
    (define |gxc[:0:]#@quantified-application-type|
      (let ((__tmp453351
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-application-type)))
            (__tmp453350
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-application-type)))
            (__tmp453349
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
         __tmp453351
         __tmp453350
         __tmp453349)))
    (define |gxc[:0:]#@instantiate-method-implementation|
      (let ((__tmp453354
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'instantiate-method-implementation)))
            (__tmp453353
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__instantiate-method-implementation)))
            (__tmp453352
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
         __tmp453354
         __tmp453353
         __tmp453352)))
    (define |gxc[:0:]#@check-callable-cast!|
      (let ((__tmp453357
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-callable-cast!)))
            (__tmp453356
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-callable-cast!)))
            (__tmp453355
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
         __tmp453357
         __tmp453356
         __tmp453355)))
    (define |gxc[:0:]#@fn-union?|
      (let ((__tmp453360
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fn-union?)))
            (__tmp453359
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fn-union?)))
            (__tmp453358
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
         __tmp453360
         __tmp453359
         __tmp453358)))
    (define |gxc[:0:]#@check-fn-union-call!|
      (let ((__tmp453363
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-fn-union-call!)))
            (__tmp453362
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-fn-union-call!)))
            (__tmp453361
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
         __tmp453363
         __tmp453362
         __tmp453361)))
    (define |gxc[:0:]#@apply-check-return-type-begin-annotation%|
      (let ((__tmp453366
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                'apply-check-return-type-begin-annotation%)))
            (__tmp453365
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__apply-check-return-type-begin-annotation%)))
            (__tmp453364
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
         __tmp453366
         __tmp453365
         __tmp453364)))
    (define |gxc[:0:]#::contextual-result|
      (let ((__obj452378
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
         __obj452378
         'gxc#::contextual-result::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         '::contextual-result
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj452378 |gxc[1]#_g453367_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj452378
         '(expected projections)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         '(expected projections)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         (cons |gxc[1]#_g453368_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj452378 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj452378 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj452378 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj452378 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj452378 |gxc[1]#_g453369_| '4 '#f '#f)
        (##unchecked-structure-set! __obj452378 |gxc[1]#_g453370_| '15 '#f '#f)
        (##unchecked-structure-set! __obj452378 |gxc[1]#_g453371_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj452378
         (cons (cons 'expected |gxc[1]#_g453372_|)
               (cons (cons 'projections |gxc[1]#_g453373_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         (cons (cons 'expected |gxc[1]#_g453374_|)
               (cons (cons 'projections |gxc[1]#_g453375_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         (cons (cons 'expected |gxc[1]#_g453376_|)
               (cons (cons 'projections |gxc[1]#_g453377_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         (cons (cons 'expected |gxc[1]#_g453378_|)
               (cons (cons 'projections |gxc[1]#_g453379_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         (cons (cons 'projections (list |gxc[1]#_g453381_| |gxc[1]#_g453130_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj452378
         (cons (cons 'projections
                     (list |gxc[1]#_g453382_|
                           (list |gxc[1]#_g453381_| |gxc[1]#_g453130_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj452378 '() '22 '#f '#f)
        __obj452378))
    (define |gxc[:0:]#@make-::contextual-result|
      (let ((__tmp453391
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::contextual-result)))
            (__tmp453390
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::contextual-result)))
            (__tmp453383
             (cons 'expected:
                   (cons (cons (let ((__tmp453384 |gxc[1]#_g453385_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453384
                                  'expected
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'projections:
                               (cons (cons (let ((__tmp453386
                                                  |gxc[1]#_g453387_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp453386
                                              'projections
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp453388
                                                        |gxc[1]#_g453382_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453388
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp453389
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g453381_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp453389 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453391
         __tmp453390
         __tmp453383)))
    (define |gxc[:0:]#@::contextual-result-projections-set!|
      (let ((__tmp453400
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::contextual-result-projections-set!)))
            (__tmp453399
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::contextual-result-unchecked-projections-set!)))
            (__tmp453392
             (cons (cons (let ((__tmp453393 |gxc[1]#_g453394_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp453393 '$obj '#f '#f))
                         (cons (let ((__tmp453395 |gxc[1]#_g453382_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp453395 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (cons (let ((__tmp453396 |gxc[1]#_g453387_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp453396
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp453397 |gxc[1]#_g453382_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp453397
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp453398
                                                        |gxc[1]#_g453381_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp453398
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
         __tmp453400
         __tmp453399
         __tmp453392)))
    (define |gxc[:0:]#@apply-contextual-result|
      (let ((__tmp453408
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-contextual-result)))
            (__tmp453407
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-contextual-result)))
            (__tmp453401
             (cons (let ((__tmp453402 |gxc[1]#_g453404_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp453402 'stx '#f '#f))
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
                                                 (cons (let ((__tmp453405
                                                              |gxc[1]#_g453406_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp453405
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons (cons |gxc[1]#_g453381_|
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons |gxc[1]#_g453130_| '()))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp453408
         __tmp453407
         __tmp453401)))
    (define |gxc[:0:]#@contextual-result-call%|
      (let ((__tmp453411
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-call%)))
            (__tmp453410
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-call%)))
            (__tmp453409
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
         __tmp453411
         __tmp453410
         __tmp453409)))))
