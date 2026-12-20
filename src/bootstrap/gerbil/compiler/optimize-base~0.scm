(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-optimizer-info (make-parameter '#f))
  (define gxc#current-compile-local-type (make-parameter '#f))
  (define gxc#current-compile-path-type (make-parameter '()))
  (define gxc#optimizer-info::t
    (let ((__tmp292131 (list)) (__tmp292130 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#optimizer-info::t
       'optimizer-info
       __tmp292131
       '(type classes
              ssxi
              methods
              nominal-types
              rigid-parameters
              case-dispatch
              fixed-entries
              inference-rules
              predicates
              higher-order-summaries
              structural-families
              component-operations)
       __tmp292130
       ':init!)))
  (define gxc#optimizer-info?
    (let () (##fast-call __make-class-predicate gxc#optimizer-info::t)))
  (define gxc#make-optimizer-info
    (lambda _%$args291492%_
      (##apply make-instance gxc#optimizer-info::t _%$args291492%_)))
  (define gxc#optimizer-info-type
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'type)))
  (define gxc#optimizer-info-classes
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'classes)))
  (define gxc#optimizer-info-ssxi
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'ssxi)))
  (define gxc#optimizer-info-methods
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'methods)))
  (define gxc#optimizer-info-nominal-types
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#optimizer-info-rigid-parameters
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#optimizer-info-case-dispatch
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#optimizer-info-fixed-entries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#optimizer-info-inference-rules
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#optimizer-info-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#optimizer-info-higher-order-summaries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#optimizer-info-structural-families
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#optimizer-info-component-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#optimizer-info-unchecked-type-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'type)))
  (define gxc#optimizer-info-unchecked-classes-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'classes)))
  (define gxc#optimizer-info-unchecked-ssxi-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'ssxi)))
  (define gxc#optimizer-info-unchecked-methods-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'methods)))
  (define gxc#optimizer-info-unchecked-nominal-types-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#optimizer-info-unchecked-rigid-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#optimizer-info-unchecked-case-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#optimizer-info-unchecked-fixed-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#optimizer-info-unchecked-inference-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#optimizer-info-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#optimizer-info-unchecked-higher-order-summaries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#optimizer-info-unchecked-structural-families-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#optimizer-info-unchecked-component-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#&optimizer-info-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'type)))
  (define gxc#&optimizer-info-classes
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'classes)))
  (define gxc#&optimizer-info-ssxi
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'ssxi)))
  (define gxc#&optimizer-info-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'methods)))
  (define gxc#&optimizer-info-nominal-types
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#&optimizer-info-rigid-parameters
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#&optimizer-info-case-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#&optimizer-info-fixed-entries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#&optimizer-info-inference-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#&optimizer-info-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#&optimizer-info-higher-order-summaries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#&optimizer-info-structural-families
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#&optimizer-info-component-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#&optimizer-info-unchecked-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'type)))
  (define gxc#&optimizer-info-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'classes)))
  (define gxc#&optimizer-info-unchecked-ssxi-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'ssxi)))
  (define gxc#&optimizer-info-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'methods)))
  (define gxc#&optimizer-info-unchecked-nominal-types-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#&optimizer-info-unchecked-rigid-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#&optimizer-info-unchecked-case-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#&optimizer-info-unchecked-fixed-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#&optimizer-info-unchecked-inference-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#&optimizer-info-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#&optimizer-info-unchecked-higher-order-summaries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#&optimizer-info-unchecked-structural-families-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#&optimizer-info-unchecked-component-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#__optimizer-info-type-set!
    (lambda (_%$obj291467%_ _%type291468%_)
      (let* ((_%$obj291477%_ _%$obj291467%_) (_%type291482%_ _%type291468%_))
        (##unchecked-structure-set!
         _%$obj291477%_
         _%type291482%_
         '1
         '#f
         '#f))))
  (define gxc#optimizer-info-type-set!
    (lambda (_%$obj291438%_ _%type291439%_)
      (let* ((_%$obj291452%_
              (let ((_%val291449%_ _%$obj291438%_))
                (if (##structure-instance-of?
                     _%val291449%_
                     'gxc#optimizer-info::t)
                    _%val291449%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291449%_))
                      '#!void))))
             (_%type291457%_
              (let ((_g292055_ _%type291439%_))
                (if (##structure-direct-instance-of? _g292055_ 'HashTable::t)
                    _g292055_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292055_))))))
        (gxc#__optimizer-info-type-set! _%$obj291452%_ _%type291457%_))))
  (define gxc#__optimizer-info-classes-set!
    (lambda (_%$obj291413%_ _%classes291414%_)
      (let* ((_%$obj291423%_ _%$obj291413%_)
             (_%classes291428%_ _%classes291414%_))
        (##unchecked-structure-set!
         _%$obj291423%_
         _%classes291428%_
         '2
         '#f
         '#f))))
  (define gxc#optimizer-info-classes-set!
    (lambda (_%$obj291384%_ _%classes291385%_)
      (let* ((_%$obj291398%_
              (let ((_%val291395%_ _%$obj291384%_))
                (if (##structure-instance-of?
                     _%val291395%_
                     'gxc#optimizer-info::t)
                    _%val291395%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291395%_))
                      '#!void))))
             (_%classes291403%_
              (let ((_g292056_ _%classes291385%_))
                (if (##structure-direct-instance-of? _g292056_ 'HashTable::t)
                    _g292056_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292056_))))))
        (gxc#__optimizer-info-classes-set! _%$obj291398%_ _%classes291403%_))))
  (define gxc#__optimizer-info-ssxi-set!
    (lambda (_%$obj291359%_ _%ssxi291360%_)
      (let* ((_%$obj291369%_ _%$obj291359%_) (_%ssxi291374%_ _%ssxi291360%_))
        (##unchecked-structure-set!
         _%$obj291369%_
         _%ssxi291374%_
         '3
         '#f
         '#f))))
  (define gxc#optimizer-info-ssxi-set!
    (lambda (_%$obj291330%_ _%ssxi291331%_)
      (let* ((_%$obj291344%_
              (let ((_%val291341%_ _%$obj291330%_))
                (if (##structure-instance-of?
                     _%val291341%_
                     'gxc#optimizer-info::t)
                    _%val291341%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291341%_))
                      '#!void))))
             (_%ssxi291349%_
              (let ((_g292057_ _%ssxi291331%_))
                (if (##structure-direct-instance-of? _g292057_ 'HashTable::t)
                    _g292057_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292057_))))))
        (gxc#__optimizer-info-ssxi-set! _%$obj291344%_ _%ssxi291349%_))))
  (define gxc#__optimizer-info-methods-set!
    (lambda (_%$obj291305%_ _%methods291306%_)
      (let* ((_%$obj291315%_ _%$obj291305%_)
             (_%methods291320%_ _%methods291306%_))
        (##unchecked-structure-set!
         _%$obj291315%_
         _%methods291320%_
         '4
         '#f
         '#f))))
  (define gxc#optimizer-info-methods-set!
    (lambda (_%$obj291276%_ _%methods291277%_)
      (let* ((_%$obj291290%_
              (let ((_%val291287%_ _%$obj291276%_))
                (if (##structure-instance-of?
                     _%val291287%_
                     'gxc#optimizer-info::t)
                    _%val291287%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291287%_))
                      '#!void))))
             (_%methods291295%_
              (let ((_g292058_ _%methods291277%_))
                (if (##structure-direct-instance-of? _g292058_ 'HashTable::t)
                    _g292058_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292058_))))))
        (gxc#__optimizer-info-methods-set! _%$obj291290%_ _%methods291295%_))))
  (define gxc#__optimizer-info-nominal-types-set!
    (lambda (_%$obj291251%_ _%nominal-types291252%_)
      (let* ((_%$obj291261%_ _%$obj291251%_)
             (_%nominal-types291266%_ _%nominal-types291252%_))
        (##unchecked-structure-set!
         _%$obj291261%_
         _%nominal-types291266%_
         '5
         '#f
         '#f))))
  (define gxc#optimizer-info-nominal-types-set!
    (lambda (_%$obj291222%_ _%nominal-types291223%_)
      (let* ((_%$obj291236%_
              (let ((_%val291233%_ _%$obj291222%_))
                (if (##structure-instance-of?
                     _%val291233%_
                     'gxc#optimizer-info::t)
                    _%val291233%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291233%_))
                      '#!void))))
             (_%nominal-types291241%_
              (let ((_g292059_ _%nominal-types291223%_))
                (if (##structure-direct-instance-of? _g292059_ 'HashTable::t)
                    _g292059_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292059_))))))
        (gxc#__optimizer-info-nominal-types-set!
         _%$obj291236%_
         _%nominal-types291241%_))))
  (define gxc#__optimizer-info-rigid-parameters-set!
    (lambda (_%$obj291197%_ _%rigid-parameters291198%_)
      (let* ((_%$obj291207%_ _%$obj291197%_)
             (_%rigid-parameters291212%_ _%rigid-parameters291198%_))
        (##unchecked-structure-set!
         _%$obj291207%_
         _%rigid-parameters291212%_
         '6
         '#f
         '#f))))
  (define gxc#optimizer-info-rigid-parameters-set!
    (lambda (_%$obj291168%_ _%rigid-parameters291169%_)
      (let* ((_%$obj291182%_
              (let ((_%val291179%_ _%$obj291168%_))
                (if (##structure-instance-of?
                     _%val291179%_
                     'gxc#optimizer-info::t)
                    _%val291179%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291179%_))
                      '#!void))))
             (_%rigid-parameters291187%_
              (let ((_g292060_ _%rigid-parameters291169%_))
                (if (##structure-direct-instance-of? _g292060_ 'HashTable::t)
                    _g292060_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292060_))))))
        (gxc#__optimizer-info-rigid-parameters-set!
         _%$obj291182%_
         _%rigid-parameters291187%_))))
  (define gxc#__optimizer-info-case-dispatch-set!
    (lambda (_%$obj291143%_ _%case-dispatch291144%_)
      (let* ((_%$obj291153%_ _%$obj291143%_)
             (_%case-dispatch291158%_ _%case-dispatch291144%_))
        (##unchecked-structure-set!
         _%$obj291153%_
         _%case-dispatch291158%_
         '7
         '#f
         '#f))))
  (define gxc#optimizer-info-case-dispatch-set!
    (lambda (_%$obj291114%_ _%case-dispatch291115%_)
      (let* ((_%$obj291128%_
              (let ((_%val291125%_ _%$obj291114%_))
                (if (##structure-instance-of?
                     _%val291125%_
                     'gxc#optimizer-info::t)
                    _%val291125%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291125%_))
                      '#!void))))
             (_%case-dispatch291133%_
              (let ((_g292061_ _%case-dispatch291115%_))
                (if (##structure-direct-instance-of? _g292061_ 'HashTable::t)
                    _g292061_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292061_))))))
        (gxc#__optimizer-info-case-dispatch-set!
         _%$obj291128%_
         _%case-dispatch291133%_))))
  (define gxc#__optimizer-info-fixed-entries-set!
    (lambda (_%$obj291089%_ _%fixed-entries291090%_)
      (let* ((_%$obj291099%_ _%$obj291089%_)
             (_%fixed-entries291104%_ _%fixed-entries291090%_))
        (##unchecked-structure-set!
         _%$obj291099%_
         _%fixed-entries291104%_
         '8
         '#f
         '#f))))
  (define gxc#optimizer-info-fixed-entries-set!
    (lambda (_%$obj291060%_ _%fixed-entries291061%_)
      (let* ((_%$obj291074%_
              (let ((_%val291071%_ _%$obj291060%_))
                (if (##structure-instance-of?
                     _%val291071%_
                     'gxc#optimizer-info::t)
                    _%val291071%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291071%_))
                      '#!void))))
             (_%fixed-entries291079%_
              (let ((_g292062_ _%fixed-entries291061%_))
                (if (##structure-direct-instance-of? _g292062_ 'HashTable::t)
                    _g292062_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292062_))))))
        (gxc#__optimizer-info-fixed-entries-set!
         _%$obj291074%_
         _%fixed-entries291079%_))))
  (define gxc#__optimizer-info-inference-rules-set!
    (lambda (_%$obj291035%_ _%inference-rules291036%_)
      (let* ((_%$obj291045%_ _%$obj291035%_)
             (_%inference-rules291050%_ _%inference-rules291036%_))
        (##unchecked-structure-set!
         _%$obj291045%_
         _%inference-rules291050%_
         '9
         '#f
         '#f))))
  (define gxc#optimizer-info-inference-rules-set!
    (lambda (_%$obj291006%_ _%inference-rules291007%_)
      (let* ((_%$obj291020%_
              (let ((_%val291017%_ _%$obj291006%_))
                (if (##structure-instance-of?
                     _%val291017%_
                     'gxc#optimizer-info::t)
                    _%val291017%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val291017%_))
                      '#!void))))
             (_%inference-rules291025%_
              (let ((_g292063_ _%inference-rules291007%_))
                (if (##structure-direct-instance-of? _g292063_ 'HashTable::t)
                    _g292063_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292063_))))))
        (gxc#__optimizer-info-inference-rules-set!
         _%$obj291020%_
         _%inference-rules291025%_))))
  (define gxc#__optimizer-info-predicates-set!
    (lambda (_%$obj290981%_ _%predicates290982%_)
      (let* ((_%$obj290991%_ _%$obj290981%_)
             (_%predicates290996%_ _%predicates290982%_))
        (##unchecked-structure-set!
         _%$obj290991%_
         _%predicates290996%_
         '10
         '#f
         '#f))))
  (define gxc#optimizer-info-predicates-set!
    (lambda (_%$obj290952%_ _%predicates290953%_)
      (let* ((_%$obj290966%_
              (let ((_%val290963%_ _%$obj290952%_))
                (if (##structure-instance-of?
                     _%val290963%_
                     'gxc#optimizer-info::t)
                    _%val290963%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val290963%_))
                      '#!void))))
             (_%predicates290971%_
              (let ((_g292064_ _%predicates290953%_))
                (if (##structure-direct-instance-of? _g292064_ 'HashTable::t)
                    _g292064_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292064_))))))
        (gxc#__optimizer-info-predicates-set!
         _%$obj290966%_
         _%predicates290971%_))))
  (define gxc#__optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj290927%_ _%higher-order-summaries290928%_)
      (let* ((_%$obj290937%_ _%$obj290927%_)
             (_%higher-order-summaries290942%_
              _%higher-order-summaries290928%_))
        (##unchecked-structure-set!
         _%$obj290937%_
         _%higher-order-summaries290942%_
         '11
         '#f
         '#f))))
  (define gxc#optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj290898%_ _%higher-order-summaries290899%_)
      (let* ((_%$obj290912%_
              (let ((_%val290909%_ _%$obj290898%_))
                (if (##structure-instance-of?
                     _%val290909%_
                     'gxc#optimizer-info::t)
                    _%val290909%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val290909%_))
                      '#!void))))
             (_%higher-order-summaries290917%_
              (let ((_g292065_ _%higher-order-summaries290899%_))
                (if (##structure-direct-instance-of? _g292065_ 'HashTable::t)
                    _g292065_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292065_))))))
        (gxc#__optimizer-info-higher-order-summaries-set!
         _%$obj290912%_
         _%higher-order-summaries290917%_))))
  (define gxc#__optimizer-info-structural-families-set!
    (lambda (_%$obj290873%_ _%structural-families290874%_)
      (let* ((_%$obj290883%_ _%$obj290873%_)
             (_%structural-families290888%_ _%structural-families290874%_))
        (##unchecked-structure-set!
         _%$obj290883%_
         _%structural-families290888%_
         '12
         '#f
         '#f))))
  (define gxc#optimizer-info-structural-families-set!
    (lambda (_%$obj290844%_ _%structural-families290845%_)
      (let* ((_%$obj290858%_
              (let ((_%val290855%_ _%$obj290844%_))
                (if (##structure-instance-of?
                     _%val290855%_
                     'gxc#optimizer-info::t)
                    _%val290855%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val290855%_))
                      '#!void))))
             (_%structural-families290863%_
              (let ((_g292066_ _%structural-families290845%_))
                (if (##structure-direct-instance-of? _g292066_ 'HashTable::t)
                    _g292066_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292066_))))))
        (gxc#__optimizer-info-structural-families-set!
         _%$obj290858%_
         _%structural-families290863%_))))
  (define gxc#__optimizer-info-component-operations-set!
    (lambda (_%$obj290819%_ _%component-operations290820%_)
      (let* ((_%$obj290829%_ _%$obj290819%_)
             (_%component-operations290834%_ _%component-operations290820%_))
        (##unchecked-structure-set!
         _%$obj290829%_
         _%component-operations290834%_
         '13
         '#f
         '#f))))
  (define gxc#optimizer-info-component-operations-set!
    (lambda (_%$obj290789%_ _%component-operations290791%_)
      (let* ((_%$obj290804%_
              (let ((_%val290801%_ _%$obj290789%_))
                (if (##structure-instance-of?
                     _%val290801%_
                     'gxc#optimizer-info::t)
                    _%val290801%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val290801%_))
                      '#!void))))
             (_%component-operations290809%_
              (let ((_g292067_ _%component-operations290791%_))
                (if (##structure-direct-instance-of? _g292067_ 'HashTable::t)
                    _g292067_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292067_))))))
        (gxc#__optimizer-info-component-operations-set!
         _%$obj290804%_
         _%component-operations290809%_))))
  (define gxc#optimizer-info:::init!
    (lambda (_%self290504%_)
      (let ((_%self290514%_ _%self290504%_))
        (let* ((_%$obj290527%_ _%self290514%_)
               (_%type290530%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290537%_
                (let ((_%val290534%_ _%$obj290527%_)) _%val290534%_))
               (_%type290545%_ _%type290530%_))
          (##unchecked-structure-set!
           _%$obj290537%_
           _%type290545%_
           '1
           '#f
           '#f))
        (let* ((_%$obj290549%_ _%self290514%_)
               (_%classes290552%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290559%_
                (let ((_%val290556%_ _%$obj290549%_)) _%val290556%_))
               (_%classes290565%_ _%classes290552%_))
          (##unchecked-structure-set!
           _%$obj290559%_
           _%classes290565%_
           '2
           '#f
           '#f))
        (let* ((_%$obj290569%_ _%self290514%_)
               (_%ssxi290572%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290579%_
                (let ((_%val290576%_ _%$obj290569%_)) _%val290576%_))
               (_%ssxi290585%_ _%ssxi290572%_))
          (##unchecked-structure-set!
           _%$obj290579%_
           _%ssxi290585%_
           '3
           '#f
           '#f))
        (let* ((_%$obj290589%_ _%self290514%_)
               (_%methods290592%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290599%_
                (let ((_%val290596%_ _%$obj290589%_)) _%val290596%_))
               (_%methods290605%_ _%methods290592%_))
          (##unchecked-structure-set!
           _%$obj290599%_
           _%methods290605%_
           '4
           '#f
           '#f))
        (let* ((_%$obj290609%_ _%self290514%_)
               (_%nominal-types290612%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290619%_
                (let ((_%val290616%_ _%$obj290609%_)) _%val290616%_))
               (_%nominal-types290625%_ _%nominal-types290612%_))
          (##unchecked-structure-set!
           _%$obj290619%_
           _%nominal-types290625%_
           '5
           '#f
           '#f))
        (let* ((_%$obj290629%_ _%self290514%_)
               (_%rigid-parameters290632%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290639%_
                (let ((_%val290636%_ _%$obj290629%_)) _%val290636%_))
               (_%rigid-parameters290645%_ _%rigid-parameters290632%_))
          (##unchecked-structure-set!
           _%$obj290639%_
           _%rigid-parameters290645%_
           '6
           '#f
           '#f))
        (let* ((_%$obj290649%_ _%self290514%_)
               (_%case-dispatch290652%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290659%_
                (let ((_%val290656%_ _%$obj290649%_)) _%val290656%_))
               (_%case-dispatch290665%_ _%case-dispatch290652%_))
          (##unchecked-structure-set!
           _%$obj290659%_
           _%case-dispatch290665%_
           '7
           '#f
           '#f))
        (let* ((_%$obj290669%_ _%self290514%_)
               (_%fixed-entries290672%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290679%_
                (let ((_%val290676%_ _%$obj290669%_)) _%val290676%_))
               (_%fixed-entries290685%_ _%fixed-entries290672%_))
          (##unchecked-structure-set!
           _%$obj290679%_
           _%fixed-entries290685%_
           '8
           '#f
           '#f))
        (let* ((_%$obj290689%_ _%self290514%_)
               (_%inference-rules290692%_
                (let () (##fast-call gxc#make-inference-rules)))
               (_%$obj290699%_
                (let ((_%val290696%_ _%$obj290689%_)) _%val290696%_))
               (_%inference-rules290705%_ _%inference-rules290692%_))
          (##unchecked-structure-set!
           _%$obj290699%_
           _%inference-rules290705%_
           '9
           '#f
           '#f))
        (let* ((_%$obj290709%_ _%self290514%_)
               (_%predicates290712%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290719%_
                (let ((_%val290716%_ _%$obj290709%_)) _%val290716%_))
               (_%predicates290725%_ _%predicates290712%_))
          (##unchecked-structure-set!
           _%$obj290719%_
           _%predicates290725%_
           '10
           '#f
           '#f))
        (let* ((_%$obj290729%_ _%self290514%_)
               (_%higher-order-summaries290732%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290739%_
                (let ((_%val290736%_ _%$obj290729%_)) _%val290736%_))
               (_%higher-order-summaries290745%_
                _%higher-order-summaries290732%_))
          (##unchecked-structure-set!
           _%$obj290739%_
           _%higher-order-summaries290745%_
           '11
           '#f
           '#f))
        (let* ((_%$obj290749%_ _%self290514%_)
               (_%structural-families290752%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290759%_
                (let ((_%val290756%_ _%$obj290749%_)) _%val290756%_))
               (_%structural-families290765%_ _%structural-families290752%_))
          (##unchecked-structure-set!
           _%$obj290759%_
           _%structural-families290765%_
           '12
           '#f
           '#f))
        (let* ((_%$obj290769%_ _%self290514%_)
               (_%component-operations290772%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj290779%_
                (let ((_%val290776%_ _%$obj290769%_)) _%val290776%_))
               (_%component-operations290785%_ _%component-operations290772%_))
          (##unchecked-structure-set!
           _%$obj290779%_
           _%component-operations290785%_
           '13
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#optimizer-info::t
     ':init!
     gxc#optimizer-info:::init!
     '#f))
  (define gxc#optimizer-higher-order-summaries
    (lambda ()
      (##structure-ref
       (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
       '11
       gxc#optimizer-info::t
       '#f)))
  (define gxc#optimizer-case-dispatch
    (lambda ()
      (##structure-ref
       (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
       '7
       gxc#optimizer-info::t
       '#f)))
  (define gxc#binding-unchecked-entry
    (lambda (_%id290364%_)
      (let ((_%$%binding290365290367%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id290364%_))))
        (if _%$%binding290365290367%_
            (let* ((_%binding290371%_ _%$%binding290365290367%_)
                   (_%$%props290373290375%_
                    (##unchecked-structure-ref _%binding290371%_ '4 '#f '#f)))
              (if _%$%props290373290375%_
                  (let ((_%props290377%_ _%$%props290373290375%_))
                    (##fast-call pgetq__0 'unchecked-entry: _%props290377%_))
                  '#f))
            '#f))))
  (define gxc#!type::t
    (let ((__tmp292133 (list))
          (__tmp292132
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!type::t
       '!type
       __tmp292133
       '(id)
       __tmp292132
       '#f)))
  (define gxc#!type?
    (let () (##fast-call __make-class-predicate gxc#!type::t)))
  (define gxc#make-!type
    (lambda _%$args290361%_
      (##apply make-instance gxc#!type::t _%$args290361%_)))
  (define gxc#!type-id
    (let () (##fast-call __make-class-slot-accessor gxc#!type::t 'id)))
  (define gxc#!type-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!type::t 'id)))
  (define gxc#&!type-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!type::t 'id)))
  (define gxc#&!type-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!type::t 'id)))
  (define gxc#!abort::t
    (let ((__tmp292135 (list gxc#!type::t))
          (__tmp292134 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!abort::t
       '!abort
       __tmp292135
       '()
       __tmp292134
       ':init!)))
  (define gxc#!abort?
    (let () (##fast-call __make-class-predicate gxc#!abort::t)))
  (define gxc#make-!abort
    (lambda _%$args290358%_
      (##apply make-instance gxc#!abort::t _%$args290358%_)))
  (define gxc#!abort-id
    (let () (##fast-call __make-class-slot-accessor gxc#!abort::t 'id)))
  (define gxc#!abort-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!abort::t 'id)))
  (define gxc#&!abort-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!abort::t 'id)))
  (define gxc#&!abort-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!abort::t 'id)))
  (define gxc#!unspecified::t
    (let ((__tmp292137 (list gxc#!type::t))
          (__tmp292136
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#!unspecified::t
       '!unspecified
       __tmp292137
       '()
       __tmp292136
       '#f)))
  (define gxc#!unspecified?
    (let () (##fast-call __make-class-predicate gxc#!unspecified::t)))
  (define gxc#make-!unspecified
    (lambda _%$args290355%_
      (##apply make-instance gxc#!unspecified::t _%$args290355%_)))
  (define gxc#!unspecified-id
    (let () (##fast-call __make-class-slot-accessor gxc#!unspecified::t 'id)))
  (define gxc#!unspecified-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!unspecified::t 'id)))
  (define gxc#&!unspecified-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!unspecified::t
       'id)))
  (define gxc#&!unspecified-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!unspecified::t
       'id)))
  (define gxc#unspecified-result
    (##structure gxc#!unspecified::t 'unspecified))
  (define gxc#!alias::t
    (let ((__tmp292139 (list gxc#!type::t))
          (__tmp292138 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!alias::t
       '!alias
       __tmp292139
       '()
       __tmp292138
       '#f)))
  (define gxc#!alias?
    (let () (##fast-call __make-class-predicate gxc#!alias::t)))
  (define gxc#make-!alias
    (lambda _%$args290352%_
      (##apply make-instance gxc#!alias::t _%$args290352%_)))
  (define gxc#!alias-id
    (let () (##fast-call __make-class-slot-accessor gxc#!alias::t 'id)))
  (define gxc#!alias-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!alias::t 'id)))
  (define gxc#&!alias-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!alias::t 'id)))
  (define gxc#&!alias-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!alias::t 'id)))
  (define gxc#!union::t
    (let ((__tmp292141 (list gxc#!type::t))
          (__tmp292140 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!union::t
       '!union
       __tmp292141
       '(members)
       __tmp292140
       '#f)))
  (define gxc#!union?
    (let () (##fast-call __make-class-predicate gxc#!union::t)))
  (define gxc#make-!union
    (lambda _%$args290349%_
      (##apply make-instance gxc#!union::t _%$args290349%_)))
  (define gxc#!union-members
    (let () (##fast-call __make-class-slot-accessor gxc#!union::t 'members)))
  (define gxc#!union-id
    (let () (##fast-call __make-class-slot-accessor gxc#!union::t 'id)))
  (define gxc#!union-members-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!union::t 'members)))
  (define gxc#!union-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!union::t 'id)))
  (define gxc#&!union-members
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!union::t
       'members)))
  (define gxc#&!union-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!union::t 'id)))
  (define gxc#&!union-members-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!union::t
       'members)))
  (define gxc#&!union-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!union::t 'id)))
  (define gxc#union-type
    (lambda (_%types290276%_)
      (letrec* ((_%nullable?290278%_ '#f)
                (_%add290279%_
                 (lambda (_%type290334%_ _%members290335%_)
                   (if (##structure-instance-of? _%type290334%_ 'gxc#!abort::t)
                       _%members290335%_
                       (if (##structure-instance-of?
                            _%type290334%_
                            'gxc#!union::t)
                           (let ((__tmp292142
                                  (##unchecked-structure-ref
                                   _%type290334%_
                                   '2
                                   '#f
                                   '#f)))
                             (##fast-call
                              foldl__0
                              _%add290279%_
                              _%members290335%_
                              __tmp292142))
                           (if (##structure-instance-of?
                                _%type290334%_
                                'gxc#!nullable::t)
                               (let ()
                                 (set! _%nullable?290278%_ '#t)
                                 (let ((__tmp292143
                                        (##unchecked-structure-ref
                                         _%type290334%_
                                         '2
                                         '#f
                                         '#f)))
                                   (declare (not safe))
                                   (_%add290279%_
                                    __tmp292143
                                    _%members290335%_)))
                               (if (eq? (##structure-ref
                                         _%type290334%_
                                         '1
                                         gxc#!type::t
                                         '#f)
                                        'false)
                                   (let ()
                                     (set! _%nullable?290278%_ '#t)
                                     _%members290335%_)
                                   (if (let ((__tmp292144
                                              (lambda (_%$%g290340290342%_)
                                                (gxc#!type-subtype?
                                                 _%type290334%_
                                                 _%$%g290340290342%_))))
                                         (##fast-call
                                          ormap__0
                                          __tmp292144
                                          _%members290335%_))
                                       _%members290335%_
                                       (cons _%type290334%_
                                             (filter (lambda (_%old290347%_)
                                                       (not (gxc#!type-subtype?
                                                             _%old290347%_
                                                             _%type290334%_)))
                                                     _%members290335%_))))))))))
        (if (memq gxc#unspecified-result _%types290276%_)
            gxc#unspecified-result
            (if (memq '#f _%types290276%_)
                '#f
                (let ((_%base290332%_
                       (let* ((_%$%g290283290294%_
                               (let ()
                                 (##fast-call
                                  foldl__0
                                  _%add290279%_
                                  '()
                                  _%types290276%_)))
                              (_%$%E290287290298%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%g290283290294%_
                                          '([])
                                          '([type])
                                          '(members)))
                                 '#!void)))
                         (let ((_%$%K290292290329%_
                                (lambda ()
                                  (let ((__obj292073
                                         (##structure gxc#!abort::t '#f)))
                                    (gxc#!abort:::init! __obj292073)
                                    __obj292073)))
                               (_%$%K290289290315%_
                                (lambda (_%type290313%_) _%type290313%_))
                               (_%$%K290288290304%_
                                (lambda (_%members290302%_)
                                  (##structure
                                   gxc#!union::t
                                   'union
                                   (reverse! _%members290302%_)))))
                           (let ((_%$%try-match290285290325%_
                                  (lambda ()
                                    (if (pair? _%$%g290283290294%_)
                                        (let ((_%$%tl290291290320%_
                                               (##cdr _%$%g290283290294%_))
                                              (_%$%hd290290290318%_
                                               (##car _%$%g290283290294%_)))
                                          (if (null? _%$%tl290291290320%_)
                                              (let ((_%type290323%_
                                                     _%$%hd290290290318%_))
                                                (declare (not safe))
                                                (_%$%K290289290315%_
                                                 _%type290323%_))
                                              (let ((_%members290307%_
                                                     _%$%g290283290294%_))
                                                (declare (not safe))
                                                (_%$%K290288290304%_
                                                 _%members290307%_))))
                                        (let ((_%members290307%_
                                               _%$%g290283290294%_))
                                          (declare (not safe))
                                          (_%$%K290288290304%_
                                           _%members290307%_))))))
                             (if (null? _%$%g290283290294%_)
                                 (let ((__obj292074
                                        (##structure gxc#!abort::t '#f)))
                                   (gxc#!abort:::init! __obj292074)
                                   __obj292074)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%try-match290285290325%_))))))))
                  (if _%nullable?290278%_
                      (gxc#nullable-type _%base290332%_)
                      _%base290332%_)))))))
  (define gxc#!values::t
    (let ((__tmp292146 (list gxc#!type::t))
          (__tmp292145 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!values::t
       '!values
       __tmp292146
       '(components)
       __tmp292145
       '#f)))
  (define gxc#!values?
    (let () (##fast-call __make-class-predicate gxc#!values::t)))
  (define gxc#make-!values
    (lambda _%$args290273%_
      (##apply make-instance gxc#!values::t _%$args290273%_)))
  (define gxc#!values-components
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!values::t 'components)))
  (define gxc#!values-id
    (let () (##fast-call __make-class-slot-accessor gxc#!values::t 'id)))
  (define gxc#!values-components-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!values::t 'components)))
  (define gxc#!values-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!values::t 'id)))
  (define gxc#&!values-components
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!values::t
       'components)))
  (define gxc#&!values-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!values::t 'id)))
  (define gxc#&!values-components-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!values::t
       'components)))
  (define gxc#&!values-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!values::t 'id)))
  (define gxc#!application::t
    (let ((__tmp292148 (list gxc#!type::t))
          (__tmp292147 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!application::t
       '!application
       __tmp292148
       '(constructor runtime arguments)
       __tmp292147
       '#f)))
  (define gxc#!application?
    (let () (##fast-call __make-class-predicate gxc#!application::t)))
  (define gxc#make-!application
    (lambda _%$args290270%_
      (##apply make-instance gxc#!application::t _%$args290270%_)))
  (define gxc#!application-constructor
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!application::t
       'constructor)))
  (define gxc#!application-runtime
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!application::t 'runtime)))
  (define gxc#!application-arguments
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!application::t 'arguments)))
  (define gxc#!application-id
    (let () (##fast-call __make-class-slot-accessor gxc#!application::t 'id)))
  (define gxc#!application-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!application::t
       'constructor)))
  (define gxc#!application-runtime-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!application::t 'runtime)))
  (define gxc#!application-arguments-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!application::t 'arguments)))
  (define gxc#!application-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!application::t 'id)))
  (define gxc#&!application-constructor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'constructor)))
  (define gxc#&!application-runtime
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'runtime)))
  (define gxc#&!application-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'arguments)))
  (define gxc#&!application-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'id)))
  (define gxc#&!application-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'constructor)))
  (define gxc#&!application-runtime-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'runtime)))
  (define gxc#&!application-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'arguments)))
  (define gxc#&!application-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'id)))
  (define gxc#values-type
    (lambda (_%components290268%_)
      (if (and (pair? _%components290268%_)
               (null? (##cdr _%components290268%_)))
          (##car _%components290268%_)
          (##structure gxc#!values::t 'values-type _%components290268%_))))
  (define gxc#!nullable::t
    (let ((__tmp292150 (list gxc#!type::t))
          (__tmp292149 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!nullable::t
       '!nullable
       __tmp292150
       '(base)
       __tmp292149
       '#f)))
  (define gxc#!nullable?
    (let () (##fast-call __make-class-predicate gxc#!nullable::t)))
  (define gxc#make-!nullable
    (lambda _%$args290265%_
      (##apply make-instance gxc#!nullable::t _%$args290265%_)))
  (define gxc#!nullable-base
    (let () (##fast-call __make-class-slot-accessor gxc#!nullable::t 'base)))
  (define gxc#!nullable-id
    (let () (##fast-call __make-class-slot-accessor gxc#!nullable::t 'id)))
  (define gxc#!nullable-base-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!nullable::t 'base)))
  (define gxc#!nullable-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!nullable::t 'id)))
  (define gxc#&!nullable-base
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!nullable::t
       'base)))
  (define gxc#&!nullable-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!nullable::t 'id)))
  (define gxc#&!nullable-base-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!nullable::t
       'base)))
  (define gxc#&!nullable-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!nullable::t 'id)))
  (define gxc#nullable-type
    (lambda (_%type290255%_)
      (if (or (not _%type290255%_)
              (##structure-direct-instance-of?
               _%type290255%_
               'gxc#!unspecified::t))
          _%type290255%_
          (if (##structure-instance-of? _%type290255%_ 'gxc#!abort::t)
              (gxc#optimizer-resolve-class 'nullable-type 'false::t)
              (if (##structure-instance-of? _%type290255%_ 'gxc#!nullable::t)
                  _%type290255%_
                  (if (gxc#!type-subtype?
                       (gxc#optimizer-resolve-class 'nullable-type 'false::t)
                       _%type290255%_)
                      _%type290255%_
                      (##structure
                       gxc#!nullable::t
                       'nullable
                       _%type290255%_)))))))
  (define gxc#!signature::t
    (let ((__tmp292152 (list))
          (__tmp292151
           (cons (cons 'final: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!signature::t
       '!signature
       __tmp292152
       '(return effect arguments unchecked origin declared-return?)
       __tmp292151
       '#f)))
  (define gxc#!signature?
    (let () (##fast-call __make-class-predicate gxc#!signature::t)))
  (define gxc#make-!signature
    (lambda _%$args290252%_
      (##apply make-instance gxc#!signature::t _%$args290252%_)))
  (define gxc#!signature-return
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'return)))
  (define gxc#!signature-effect
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'effect)))
  (define gxc#!signature-arguments
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'arguments)))
  (define gxc#!signature-unchecked
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'unchecked)))
  (define gxc#!signature-origin
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'origin)))
  (define gxc#!signature-declared-return?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!signature::t
       'declared-return?)))
  (define gxc#!signature-return-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'return)))
  (define gxc#!signature-effect-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'effect)))
  (define gxc#!signature-arguments-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!signature::t 'arguments)))
  (define gxc#!signature-unchecked-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!signature::t 'unchecked)))
  (define gxc#!signature-origin-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'origin)))
  (define gxc#!signature-declared-return?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!signature::t
       'declared-return?)))
  (define gxc#&!signature-return
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'return)))
  (define gxc#&!signature-effect
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'effect)))
  (define gxc#&!signature-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'arguments)))
  (define gxc#&!signature-unchecked
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'unchecked)))
  (define gxc#&!signature-origin
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'origin)))
  (define gxc#&!signature-declared-return?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'declared-return?)))
  (define gxc#&!signature-return-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'return)))
  (define gxc#&!signature-effect-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'effect)))
  (define gxc#&!signature-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'arguments)))
  (define gxc#&!signature-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'unchecked)))
  (define gxc#&!signature-origin-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'origin)))
  (define gxc#&!signature-declared-return?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'declared-return?)))
  (define gxc#!procedure::t
    (let ((__tmp292154 (list gxc#!type::t))
          (__tmp292153
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!procedure::t
       '!procedure
       __tmp292154
       '(signature)
       __tmp292153
       '#f)))
  (define gxc#!procedure?
    (let () (##fast-call __make-class-predicate gxc#!procedure::t)))
  (define gxc#!procedure-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!procedure::t 'signature)))
  (define gxc#!procedure-id
    (let () (##fast-call __make-class-slot-accessor gxc#!procedure::t 'id)))
  (define gxc#!procedure-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!procedure::t 'signature)))
  (define gxc#!procedure-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!procedure::t 'id)))
  (define gxc#&!procedure-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!procedure::t
       'signature)))
  (define gxc#&!procedure-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!procedure::t
       'id)))
  (define gxc#&!procedure-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!procedure::t
       'signature)))
  (define gxc#&!procedure-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!procedure::t 'id)))
  (define gxc#__make-!procedure
    (lambda (_%id290230%_ _%signature290231%_)
      (let ((_%signature290240%_ _%signature290231%_))
        (##structure gxc#!procedure::t _%id290230%_ _%signature290240%_))))
  (define gxc#make-!procedure
    (lambda (_%id290199%_ _%signature290201%_)
      (let ((_%signature290218%_
             (let ((_%val290210%_ _%signature290201%_))
               (if (or (not _%val290210%_)
                       (##structure-direct-instance-of?
                        _%val290210%_
                        'gxc#!signature::t))
                   _%val290210%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-base
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val290210%_))
                     '#!void)))))
        (gxc#__make-!procedure _%id290199%_ _%signature290218%_))))
  (define gxc#__!procedure-signature-set!
    (lambda (_%$obj290174%_ _%signature290175%_)
      (let* ((_%$obj290184%_ _%$obj290174%_)
             (_%signature290189%_ _%signature290175%_))
        (##unchecked-structure-set!
         _%$obj290184%_
         _%signature290189%_
         '2
         '#f
         '#f))))
  (define gxc#!procedure-signature-set!
    (lambda (_%$obj290136%_ _%signature290138%_)
      (let* ((_%$obj290151%_
              (let ((_%val290148%_ _%$obj290136%_))
                (if (##structure-instance-of? _%val290148%_ 'gxc#!procedure::t)
                    _%val290148%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!procedure? val)
                         'value:
                         _%val290148%_))
                      '#!void))))
             (_%signature290164%_
              (let ((_%val290156%_ _%signature290138%_))
                (if (or (not _%val290156%_)
                        (##structure-direct-instance-of?
                         _%val290156%_
                         'gxc#!signature::t))
                    _%val290156%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val290156%_))
                      '#!void)))))
        (gxc#__!procedure-signature-set! _%$obj290151%_ _%signature290164%_))))
  (define gxc#!class-meta::t
    (let ((__tmp292156 (list gxc#!type::t))
          (__tmp292155 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!class-meta::t
       '!class-meta
       __tmp292156
       '(class)
       __tmp292155
       ':init!)))
  (define gxc#!class-meta?
    (let () (##fast-call __make-class-predicate gxc#!class-meta::t)))
  (define gxc#make-!class-meta
    (lambda _%$args290133%_
      (##apply make-instance gxc#!class-meta::t _%$args290133%_)))
  (define gxc#!class-meta-class
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class-meta::t 'class)))
  (define gxc#!class-meta-id
    (let () (##fast-call __make-class-slot-accessor gxc#!class-meta::t 'id)))
  (define gxc#!class-meta-class-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class-meta::t 'class)))
  (define gxc#!class-meta-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class-meta::t 'id)))
  (define gxc#&!class-meta-class
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class-meta::t
       'class)))
  (define gxc#&!class-meta-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class-meta::t
       'id)))
  (define gxc#&!class-meta-class-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class-meta::t
       'class)))
  (define gxc#&!class-meta-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class-meta::t
       'id)))
  (define gxc#!class::t
    (let ((__tmp292158 (list gxc#!type::t))
          (__tmp292157
           (cons (cons 'struct: '#t)
                 '((equal: . #t) (print: super precedence-list)))))
      (##fast-call
       make-class-type
       'gxc#!class::t
       '!class
       __tmp292158
       '(super precedence-list
               slots
               fields
               constructor
               struct?
               final?
               system?
               metaclass
               methods
               template
               interface-descriptor)
       __tmp292157
       ':init!)))
  (define gxc#!class?
    (let () (##fast-call __make-class-predicate gxc#!class::t)))
  (define gxc#make-!class
    (lambda _%$args290130%_
      (##apply make-instance gxc#!class::t _%$args290130%_)))
  (define gxc#!class-super
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'super)))
  (define gxc#!class-precedence-list
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class::t 'precedence-list)))
  (define gxc#!class-slots
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'slots)))
  (define gxc#!class-fields
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'fields)))
  (define gxc#!class-constructor
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class::t 'constructor)))
  (define gxc#!class-struct?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'struct?)))
  (define gxc#!class-final?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'final?)))
  (define gxc#!class-system?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'system?)))
  (define gxc#!class-metaclass
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'metaclass)))
  (define gxc#!class-methods
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'methods)))
  (define gxc#!class-template
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'template)))
  (define gxc#!class-interface-descriptor
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#!class-id
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'id)))
  (define gxc#!class-super-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'super)))
  (define gxc#!class-precedence-list-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!class::t 'precedence-list)))
  (define gxc#!class-slots-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'slots)))
  (define gxc#!class-fields-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'fields)))
  (define gxc#!class-constructor-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!class::t 'constructor)))
  (define gxc#!class-struct?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'struct?)))
  (define gxc#!class-final?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'final?)))
  (define gxc#!class-system?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'system?)))
  (define gxc#!class-metaclass-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'metaclass)))
  (define gxc#!class-unchecked-methods-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'methods)))
  (define gxc#!class-template-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'template)))
  (define gxc#!class-interface-descriptor-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#!class-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'id)))
  (define gxc#&!class-super
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'super)))
  (define gxc#&!class-precedence-list
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'precedence-list)))
  (define gxc#&!class-slots
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'slots)))
  (define gxc#&!class-fields
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'fields)))
  (define gxc#&!class-constructor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'constructor)))
  (define gxc#&!class-struct?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'struct?)))
  (define gxc#&!class-final?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'final?)))
  (define gxc#&!class-system?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'system?)))
  (define gxc#&!class-metaclass
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'metaclass)))
  (define gxc#&!class-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'methods)))
  (define gxc#&!class-template
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'template)))
  (define gxc#&!class-interface-descriptor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#&!class-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'id)))
  (define gxc#&!class-super-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'super)))
  (define gxc#&!class-precedence-list-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'precedence-list)))
  (define gxc#&!class-slots-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'slots)))
  (define gxc#&!class-fields-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'fields)))
  (define gxc#&!class-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'constructor)))
  (define gxc#&!class-struct?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'struct?)))
  (define gxc#&!class-final?-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'final?)))
  (define gxc#&!class-system?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'system?)))
  (define gxc#&!class-metaclass-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'metaclass)))
  (define gxc#&!class-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'methods)))
  (define gxc#&!class-template-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'template)))
  (define gxc#&!class-interface-descriptor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#&!class-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'id)))
  (define gxc#__!class-methods-set!
    (lambda (_%$obj290105%_ _%methods290106%_)
      (let* ((_%$obj290115%_ _%$obj290105%_)
             (_%methods290120%_ _%methods290106%_))
        (##unchecked-structure-set!
         _%$obj290115%_
         _%methods290120%_
         '11
         '#f
         '#f))))
  (define gxc#!class-methods-set!
    (lambda (_%$obj290067%_ _%methods290069%_)
      (let* ((_%$obj290082%_
              (let ((_%val290079%_ _%$obj290067%_))
                (if (##structure-instance-of? _%val290079%_ 'gxc#!class::t)
                    _%val290079%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!class? val)
                         'value:
                         _%val290079%_))
                      '#!void))))
             (_%methods290095%_
              (let ((_%val290087%_ _%methods290069%_))
                (if (or (not _%val290087%_)
                        (##structure-direct-instance-of?
                         _%val290087%_
                         'HashTable::t))
                    _%val290087%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         'value:
                         _%val290087%_))
                      '#!void)))))
        (gxc#__!class-methods-set! _%$obj290082%_ _%methods290095%_))))
  (define gxc#!predicate::t
    (let ((__tmp292160 (list gxc#!procedure::t))
          (__tmp292159 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!predicate::t
       '!predicate
       __tmp292160
       '()
       __tmp292159
       ':init!)))
  (define gxc#!predicate?
    (let () (##fast-call __make-class-predicate gxc#!predicate::t)))
  (define gxc#make-!predicate
    (lambda _%$args290064%_
      (##apply make-instance gxc#!predicate::t _%$args290064%_)))
  (define gxc#!predicate-id
    (let () (##fast-call __make-class-slot-accessor gxc#!predicate::t 'id)))
  (define gxc#!predicate-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!predicate::t 'signature)))
  (define gxc#!predicate-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!predicate::t 'id)))
  (define gxc#!predicate-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!predicate::t 'signature)))
  (define gxc#&!predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!predicate::t
       'id)))
  (define gxc#&!predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!predicate::t
       'signature)))
  (define gxc#&!predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!predicate::t 'id)))
  (define gxc#&!predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!predicate::t
       'signature)))
  (define gxc#__!predicate-signature-set!
    (lambda (_%$obj290039%_ _%signature290040%_)
      (let* ((_%$obj290049%_ _%$obj290039%_)
             (_%signature290054%_ _%signature290040%_))
        (##unchecked-structure-set!
         _%$obj290049%_
         _%signature290054%_
         '2
         '#f
         '#f))))
  (define gxc#!predicate-signature-set!
    (lambda (_%$obj290001%_ _%signature290003%_)
      (let* ((_%$obj290016%_
              (let ((_%val290013%_ _%$obj290001%_))
                (if (##structure-instance-of? _%val290013%_ 'gxc#!predicate::t)
                    _%val290013%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!predicate? val)
                         'value:
                         _%val290013%_))
                      '#!void))))
             (_%signature290029%_
              (let ((_%val290021%_ _%signature290003%_))
                (if (or (not _%val290021%_)
                        (##structure-direct-instance-of?
                         _%val290021%_
                         'gxc#!signature::t))
                    _%val290021%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val290021%_))
                      '#!void)))))
        (gxc#__!predicate-signature-set! _%$obj290016%_ _%signature290029%_))))
  (define gxc#!instance-predicate::t
    (let ((__tmp292162 (list gxc#!predicate::t))
          (__tmp292161 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!instance-predicate::t
       '!instance-predicate
       __tmp292162
       '()
       __tmp292161
       ':init!)))
  (define gxc#!instance-predicate?
    (let () (##fast-call __make-class-predicate gxc#!instance-predicate::t)))
  (define gxc#make-!instance-predicate
    (lambda _%$args289998%_
      (##apply make-instance gxc#!instance-predicate::t _%$args289998%_)))
  (define gxc#!instance-predicate-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!instance-predicate::t 'id)))
  (define gxc#!instance-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#!instance-predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!instance-predicate::t 'id)))
  (define gxc#!instance-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#&!instance-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!instance-predicate::t
       'id)))
  (define gxc#&!instance-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#&!instance-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!instance-predicate::t
       'id)))
  (define gxc#&!instance-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#__!instance-predicate-signature-set!
    (lambda (_%$obj289973%_ _%signature289974%_)
      (let* ((_%$obj289983%_ _%$obj289973%_)
             (_%signature289988%_ _%signature289974%_))
        (##unchecked-structure-set!
         _%$obj289983%_
         _%signature289988%_
         '2
         '#f
         '#f))))
  (define gxc#!instance-predicate-signature-set!
    (lambda (_%$obj289935%_ _%signature289937%_)
      (let* ((_%$obj289950%_
              (let ((_%val289947%_ _%$obj289935%_))
                (if (##structure-instance-of?
                     _%val289947%_
                     'gxc#!instance-predicate::t)
                    _%val289947%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!instance-predicate? val)
                         'value:
                         _%val289947%_))
                      '#!void))))
             (_%signature289963%_
              (let ((_%val289955%_ _%signature289937%_))
                (if (or (not _%val289955%_)
                        (##structure-direct-instance-of?
                         _%val289955%_
                         'gxc#!signature::t))
                    _%val289955%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val289955%_))
                      '#!void)))))
        (gxc#__!instance-predicate-signature-set!
         _%$obj289950%_
         _%signature289963%_))))
  (define gxc#!interface-satisfiability-predicate::t
    (let ((__tmp292164 (list gxc#!procedure::t))
          (__tmp292163 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!interface-satisfiability-predicate::t
       '!interface-satisfiability-predicate
       __tmp292164
       '()
       __tmp292163
       ':init!)))
  (define gxc#!interface-satisfiability-predicate?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#!interface-satisfiability-predicate::t)))
  (define gxc#make-!interface-satisfiability-predicate
    (lambda _%$args289932%_
      (##apply make-instance
               gxc#!interface-satisfiability-predicate::t
               _%$args289932%_)))
  (define gxc#!interface-satisfiability-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#!interface-satisfiability-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#!interface-satisfiability-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#!interface-satisfiability-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#&!interface-satisfiability-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#&!interface-satisfiability-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#&!interface-satisfiability-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#&!interface-satisfiability-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#__!interface-satisfiability-predicate-signature-set!
    (lambda (_%$obj289907%_ _%signature289908%_)
      (let* ((_%$obj289917%_ _%$obj289907%_)
             (_%signature289922%_ _%signature289908%_))
        (##unchecked-structure-set!
         _%$obj289917%_
         _%signature289922%_
         '2
         '#f
         '#f))))
  (define gxc#!interface-satisfiability-predicate-signature-set!
    (lambda (_%$obj289869%_ _%signature289871%_)
      (let* ((_%$obj289884%_
              (let ((_%val289881%_ _%$obj289869%_))
                (if (##structure-instance-of?
                     _%val289881%_
                     'gxc#!interface-satisfiability-predicate::t)
                    _%val289881%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!interface-satisfiability-predicate? val)
                         'value:
                         _%val289881%_))
                      '#!void))))
             (_%signature289897%_
              (let ((_%val289889%_ _%signature289871%_))
                (if (or (not _%val289889%_)
                        (##structure-direct-instance-of?
                         _%val289889%_
                         'gxc#!signature::t))
                    _%val289889%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val289889%_))
                      '#!void)))))
        (gxc#__!interface-satisfiability-predicate-signature-set!
         _%$obj289884%_
         _%signature289897%_))))
  (define gxc#!constructor::t
    (let ((__tmp292166 (list gxc#!procedure::t))
          (__tmp292165 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!constructor::t
       '!constructor
       __tmp292166
       '()
       __tmp292165
       ':init!)))
  (define gxc#!constructor?
    (let () (##fast-call __make-class-predicate gxc#!constructor::t)))
  (define gxc#make-!constructor
    (lambda _%$args289866%_
      (##apply make-instance gxc#!constructor::t _%$args289866%_)))
  (define gxc#!constructor-id
    (let () (##fast-call __make-class-slot-accessor gxc#!constructor::t 'id)))
  (define gxc#!constructor-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!constructor::t 'signature)))
  (define gxc#!constructor-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!constructor::t 'id)))
  (define gxc#!constructor-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!constructor::t 'signature)))
  (define gxc#&!constructor-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!constructor::t
       'id)))
  (define gxc#&!constructor-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!constructor::t
       'signature)))
  (define gxc#&!constructor-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!constructor::t
       'id)))
  (define gxc#&!constructor-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!constructor::t
       'signature)))
  (define gxc#__!constructor-signature-set!
    (lambda (_%$obj289841%_ _%signature289842%_)
      (let* ((_%$obj289851%_ _%$obj289841%_)
             (_%signature289856%_ _%signature289842%_))
        (##unchecked-structure-set!
         _%$obj289851%_
         _%signature289856%_
         '2
         '#f
         '#f))))
  (define gxc#!constructor-signature-set!
    (lambda (_%$obj289803%_ _%signature289805%_)
      (let* ((_%$obj289818%_
              (let ((_%val289815%_ _%$obj289803%_))
                (if (##structure-instance-of?
                     _%val289815%_
                     'gxc#!constructor::t)
                    _%val289815%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!constructor? val)
                         'value:
                         _%val289815%_))
                      '#!void))))
             (_%signature289831%_
              (let ((_%val289823%_ _%signature289805%_))
                (if (or (not _%val289823%_)
                        (##structure-direct-instance-of?
                         _%val289823%_
                         'gxc#!signature::t))
                    _%val289823%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val289823%_))
                      '#!void)))))
        (gxc#__!constructor-signature-set!
         _%$obj289818%_
         _%signature289831%_))))
  (define gxc#!accessor::t
    (let ((__tmp292168 (list gxc#!procedure::t))
          (__tmp292167 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!accessor::t
       '!accessor
       __tmp292168
       '(slot checked?)
       __tmp292167
       ':init!)))
  (define gxc#!accessor?
    (let () (##fast-call __make-class-predicate gxc#!accessor::t)))
  (define gxc#make-!accessor
    (lambda _%$args289800%_
      (##apply make-instance gxc#!accessor::t _%$args289800%_)))
  (define gxc#!accessor-slot
    (let () (##fast-call __make-class-slot-accessor gxc#!accessor::t 'slot)))
  (define gxc#!accessor-checked?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!accessor::t 'checked?)))
  (define gxc#!accessor-id
    (let () (##fast-call __make-class-slot-accessor gxc#!accessor::t 'id)))
  (define gxc#!accessor-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!accessor::t 'signature)))
  (define gxc#!accessor-slot-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!accessor::t 'slot)))
  (define gxc#!accessor-checked?-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!accessor::t 'checked?)))
  (define gxc#!accessor-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!accessor::t 'id)))
  (define gxc#!accessor-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!accessor::t 'signature)))
  (define gxc#&!accessor-slot
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'slot)))
  (define gxc#&!accessor-checked?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'checked?)))
  (define gxc#&!accessor-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!accessor::t 'id)))
  (define gxc#&!accessor-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'signature)))
  (define gxc#&!accessor-slot-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'slot)))
  (define gxc#&!accessor-checked?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'checked?)))
  (define gxc#&!accessor-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!accessor::t 'id)))
  (define gxc#&!accessor-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'signature)))
  (define gxc#__!accessor-signature-set!
    (lambda (_%$obj289775%_ _%signature289776%_)
      (let* ((_%$obj289785%_ _%$obj289775%_)
             (_%signature289790%_ _%signature289776%_))
        (##unchecked-structure-set!
         _%$obj289785%_
         _%signature289790%_
         '2
         '#f
         '#f))))
  (define gxc#!accessor-signature-set!
    (lambda (_%$obj289737%_ _%signature289739%_)
      (let* ((_%$obj289752%_
              (let ((_%val289749%_ _%$obj289737%_))
                (if (##structure-instance-of? _%val289749%_ 'gxc#!accessor::t)
                    _%val289749%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!accessor? val)
                         'value:
                         _%val289749%_))
                      '#!void))))
             (_%signature289765%_
              (let ((_%val289757%_ _%signature289739%_))
                (if (or (not _%val289757%_)
                        (##structure-direct-instance-of?
                         _%val289757%_
                         'gxc#!signature::t))
                    _%val289757%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val289757%_))
                      '#!void)))))
        (gxc#__!accessor-signature-set! _%$obj289752%_ _%signature289765%_))))
  (define gxc#!mutator::t
    (let ((__tmp292170 (list gxc#!procedure::t))
          (__tmp292169 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!mutator::t
       '!mutator
       __tmp292170
       '(slot checked?)
       __tmp292169
       ':init!)))
  (define gxc#!mutator?
    (let () (##fast-call __make-class-predicate gxc#!mutator::t)))
  (define gxc#make-!mutator
    (lambda _%$args289734%_
      (##apply make-instance gxc#!mutator::t _%$args289734%_)))
  (define gxc#!mutator-slot
    (let () (##fast-call __make-class-slot-accessor gxc#!mutator::t 'slot)))
  (define gxc#!mutator-checked?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!mutator::t 'checked?)))
  (define gxc#!mutator-id
    (let () (##fast-call __make-class-slot-accessor gxc#!mutator::t 'id)))
  (define gxc#!mutator-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!mutator::t 'signature)))
  (define gxc#!mutator-slot-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'slot)))
  (define gxc#!mutator-checked?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'checked?)))
  (define gxc#!mutator-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'id)))
  (define gxc#!mutator-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!mutator::t 'signature)))
  (define gxc#&!mutator-slot
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'slot)))
  (define gxc#&!mutator-checked?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'checked?)))
  (define gxc#&!mutator-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!mutator::t 'id)))
  (define gxc#&!mutator-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'signature)))
  (define gxc#&!mutator-slot-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!mutator::t 'slot)))
  (define gxc#&!mutator-checked?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!mutator::t
       'checked?)))
  (define gxc#&!mutator-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!mutator::t 'id)))
  (define gxc#&!mutator-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!mutator::t
       'signature)))
  (define gxc#__!mutator-signature-set!
    (lambda (_%$obj289709%_ _%signature289710%_)
      (let* ((_%$obj289719%_ _%$obj289709%_)
             (_%signature289724%_ _%signature289710%_))
        (##unchecked-structure-set!
         _%$obj289719%_
         _%signature289724%_
         '2
         '#f
         '#f))))
  (define gxc#!mutator-signature-set!
    (lambda (_%$obj289671%_ _%signature289673%_)
      (let* ((_%$obj289686%_
              (let ((_%val289683%_ _%$obj289671%_))
                (if (##structure-instance-of? _%val289683%_ 'gxc#!mutator::t)
                    _%val289683%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!mutator? val)
                         'value:
                         _%val289683%_))
                      '#!void))))
             (_%signature289699%_
              (let ((_%val289691%_ _%signature289673%_))
                (if (or (not _%val289691%_)
                        (##structure-direct-instance-of?
                         _%val289691%_
                         'gxc#!signature::t))
                    _%val289691%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val289691%_))
                      '#!void)))))
        (gxc#__!mutator-signature-set! _%$obj289686%_ _%signature289699%_))))
  (define gxc#!fn::t
    (let ((__tmp292172 (list gxc#!procedure::t))
          (__tmp292171 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn::t
       '!fn
       __tmp292172
       '(arms verified?)
       __tmp292171
       '#f)))
  (define gxc#!fn? (let () (##fast-call __make-class-predicate gxc#!fn::t)))
  (define gxc#!fn-arms
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'arms)))
  (define gxc#!fn-verified?
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'verified?)))
  (define gxc#!fn-id
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'id)))
  (define gxc#!fn-signature
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'signature)))
  (define gxc#!fn-arms-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'arms)))
  (define gxc#!fn-verified?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'verified?)))
  (define gxc#!fn-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'id)))
  (define gxc#!fn-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'signature)))
  (define gxc#&!fn-arms
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!fn::t 'arms)))
  (define gxc#&!fn-verified?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn::t
       'verified?)))
  (define gxc#&!fn-id
    (let () (##fast-call __make-class-slot-unchecked-accessor gxc#!fn::t 'id)))
  (define gxc#&!fn-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn::t
       'signature)))
  (define gxc#&!fn-arms-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'arms)))
  (define gxc#&!fn-verified?-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'verified?)))
  (define gxc#&!fn-id-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'id)))
  (define gxc#&!fn-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'signature)))
  (define gxc#__make-!fn
    (lambda (_%id289647%_
             _%signature289648%_
             _%arms289649%_
             _%verified?289650%_)
      (let ((_%signature289659%_ _%signature289648%_))
        (##structure
         gxc#!fn::t
         _%id289647%_
         _%signature289659%_
         _%arms289649%_
         _%verified?289650%_))))
  (define gxc#make-!fn
    (lambda (_%id289612%_
             _%signature289614%_
             _%arms289615%_
             _%verified?289617%_)
      (let ((_%signature289635%_
             (let ((_%val289627%_ _%signature289614%_))
               (if (or (not _%val289627%_)
                       (##structure-direct-instance-of?
                        _%val289627%_
                        'gxc#!signature::t))
                   _%val289627%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-base
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val289627%_))
                     '#!void)))))
        (gxc#__make-!fn
         _%id289612%_
         _%signature289635%_
         _%arms289615%_
         _%verified?289617%_))))
  (define gxc#__!fn-signature-set!
    (lambda (_%$obj289587%_ _%signature289588%_)
      (let* ((_%$obj289597%_ _%$obj289587%_)
             (_%signature289602%_ _%signature289588%_))
        (##unchecked-structure-set!
         _%$obj289597%_
         _%signature289602%_
         '2
         '#f
         '#f))))
  (define gxc#!fn-signature-set!
    (lambda (_%$obj289549%_ _%signature289551%_)
      (let* ((_%$obj289564%_
              (let ((_%val289561%_ _%$obj289549%_))
                (if (##structure-instance-of? _%val289561%_ 'gxc#!fn::t)
                    _%val289561%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!fn? val)
                         'value:
                         _%val289561%_))
                      '#!void))))
             (_%signature289577%_
              (let ((_%val289569%_ _%signature289551%_))
                (if (or (not _%val289569%_)
                        (##structure-direct-instance-of?
                         _%val289569%_
                         'gxc#!signature::t))
                    _%val289569%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val289569%_))
                      '#!void)))))
        (gxc#__!fn-signature-set! _%$obj289564%_ _%signature289577%_))))
  (define gxc#!fn-arm::t
    (let ((__tmp292174 (list))
          (__tmp292173 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn-arm::t
       '!fn-arm
       __tmp292174
       '(minimum positional rest keywords other-keys? result)
       __tmp292173
       '#f)))
  (define gxc#!fn-arm?
    (let () (##fast-call __make-class-predicate gxc#!fn-arm::t)))
  (define gxc#make-!fn-arm
    (lambda _%$args289546%_
      (##apply make-instance gxc#!fn-arm::t _%$args289546%_)))
  (define gxc#!fn-arm-minimum
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'minimum)))
  (define gxc#!fn-arm-positional
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'positional)))
  (define gxc#!fn-arm-rest
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'rest)))
  (define gxc#!fn-arm-keywords
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'keywords)))
  (define gxc#!fn-arm-other-keys?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'other-keys?)))
  (define gxc#!fn-arm-result
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'result)))
  (define gxc#!fn-arm-minimum-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'minimum)))
  (define gxc#!fn-arm-positional-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'positional)))
  (define gxc#!fn-arm-rest-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'rest)))
  (define gxc#!fn-arm-keywords-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'keywords)))
  (define gxc#!fn-arm-other-keys?-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'other-keys?)))
  (define gxc#!fn-arm-result-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'result)))
  (define gxc#&!fn-arm-minimum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'minimum)))
  (define gxc#&!fn-arm-positional
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'positional)))
  (define gxc#&!fn-arm-rest
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!fn-arm::t 'rest)))
  (define gxc#&!fn-arm-keywords
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'keywords)))
  (define gxc#&!fn-arm-other-keys?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'other-keys?)))
  (define gxc#&!fn-arm-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'result)))
  (define gxc#&!fn-arm-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'minimum)))
  (define gxc#&!fn-arm-positional-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'positional)))
  (define gxc#&!fn-arm-rest-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn-arm::t 'rest)))
  (define gxc#&!fn-arm-keywords-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'keywords)))
  (define gxc#&!fn-arm-other-keys?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'other-keys?)))
  (define gxc#&!fn-arm-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'result)))
  (define gxc#!parameter::t
    (let ((__tmp292176 (list gxc#!type::t))
          (__tmp292175 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!parameter::t
       '!parameter
       __tmp292176
       '()
       __tmp292175
       '#f)))
  (define gxc#!parameter?
    (let () (##fast-call __make-class-predicate gxc#!parameter::t)))
  (define gxc#make-!parameter
    (lambda _%$args289543%_
      (##apply make-instance gxc#!parameter::t _%$args289543%_)))
  (define gxc#!parameter-id
    (let () (##fast-call __make-class-slot-accessor gxc#!parameter::t 'id)))
  (define gxc#!parameter-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!parameter::t 'id)))
  (define gxc#&!parameter-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!parameter::t
       'id)))
  (define gxc#&!parameter-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!parameter::t 'id)))
  (define gxc#!forall::t
    (let ((__tmp292178 (list gxc#!procedure::t))
          (__tmp292177 (cons (cons 'struct: '#t) '((equal: comparison-key)))))
      (##fast-call
       make-class-type
       'gxc#!forall::t
       '!forall
       __tmp292178
       '(parameters body comparison-key)
       __tmp292177
       '#f)))
  (define gxc#!forall?
    (let () (##fast-call __make-class-predicate gxc#!forall::t)))
  (define gxc#!forall-parameters
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'parameters)))
  (define gxc#!forall-body
    (let () (##fast-call __make-class-slot-accessor gxc#!forall::t 'body)))
  (define gxc#!forall-comparison-key
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'comparison-key)))
  (define gxc#!forall-id
    (let () (##fast-call __make-class-slot-accessor gxc#!forall::t 'id)))
  (define gxc#!forall-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'signature)))
  (define gxc#!forall-parameters-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!forall::t 'parameters)))
  (define gxc#!forall-body-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'body)))
  (define gxc#!forall-comparison-key-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!forall::t 'comparison-key)))
  (define gxc#!forall-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'id)))
  (define gxc#!forall-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'signature)))
  (define gxc#&!forall-parameters
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'parameters)))
  (define gxc#&!forall-body
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!forall::t 'body)))
  (define gxc#&!forall-comparison-key
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'comparison-key)))
  (define gxc#&!forall-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!forall::t 'id)))
  (define gxc#&!forall-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'signature)))
  (define gxc#&!forall-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'parameters)))
  (define gxc#&!forall-body-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!forall::t 'body)))
  (define gxc#&!forall-comparison-key-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'comparison-key)))
  (define gxc#&!forall-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!forall::t 'id)))
  (define gxc#&!forall-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'signature)))
  (define gxc#__make-!forall
    (lambda (_%id289518%_
             _%signature289519%_
             _%parameters289520%_
             _%body289521%_
             _%comparison-key289522%_)
      (let ((_%signature289531%_ _%signature289519%_))
        (##structure
         gxc#!forall::t
         _%id289518%_
         _%signature289531%_
         _%parameters289520%_
         _%body289521%_
         _%comparison-key289522%_))))
  (define gxc#make-!forall
    (lambda (_%id289481%_
             _%signature289483%_
             _%parameters289484%_
             _%body289486%_
             _%comparison-key289488%_)
      (let ((_%signature289506%_
             (let ((_%val289498%_ _%signature289483%_))
               (if (or (not _%val289498%_)
                       (##structure-direct-instance-of?
                        _%val289498%_
                        'gxc#!signature::t))
                   _%val289498%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-base
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val289498%_))
                     '#!void)))))
        (gxc#__make-!forall
         _%id289481%_
         _%signature289506%_
         _%parameters289484%_
         _%body289486%_
         _%comparison-key289488%_))))
  (define gxc#__!forall-signature-set!
    (lambda (_%$obj289456%_ _%signature289457%_)
      (let* ((_%$obj289466%_ _%$obj289456%_)
             (_%signature289471%_ _%signature289457%_))
        (##unchecked-structure-set!
         _%$obj289466%_
         _%signature289471%_
         '2
         '#f
         '#f))))
  (define gxc#!forall-signature-set!
    (lambda (_%$obj289418%_ _%signature289420%_)
      (let* ((_%$obj289433%_
              (let ((_%val289430%_ _%$obj289418%_))
                (if (##structure-instance-of? _%val289430%_ 'gxc#!forall::t)
                    _%val289430%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!forall? val)
                         'value:
                         _%val289430%_))
                      '#!void))))
             (_%signature289446%_
              (let ((_%val289438%_ _%signature289420%_))
                (if (or (not _%val289438%_)
                        (##structure-direct-instance-of?
                         _%val289438%_
                         'gxc#!signature::t))
                    _%val289438%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val289438%_))
                      '#!void)))))
        (gxc#__!forall-signature-set! _%$obj289433%_ _%signature289446%_))))
  (define gxc#map-fn-type-operands__%
    (lambda (_%transform289282%_ _%arm289283%_ _%transform-result289284%_)
      (let* ((_%$%arm289285289302%_ _%arm289283%_)
             (_%$%E289287289305%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%arm289285289302%_
                         '([minimum
                            positional
                            rest
                            keywords
                            other-keys?
                            result])))
                '#!void))
             (_%$%K289288289361%_
              (lambda (_%result289308%_
                       _%other-keys?289309%_
                       _%keywords289310%_
                       _%rest289311%_
                       _%positional289312%_
                       _%minimum289313%_)
                (cons _%minimum289313%_
                      (cons (map _%transform289282%_ _%positional289312%_)
                            (cons (if _%rest289311%_
                                      (_%transform289282%_ _%rest289311%_)
                                      '#f)
                                  (cons (map (lambda (_%entry289315%_)
                                               (let* ((_%$%entry289316289327%_
                                                       _%entry289315%_)
                                                      (_%$%E289318289330%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%entry289316289327%_
                          '([key required? type])))
                 '#!void))
              (_%$%K289319289337%_
               (lambda (_%type289333%_ _%required?289334%_ _%key289335%_)
                 (cons _%key289335%_
                       (cons _%required?289334%_
                             (cons (_%transform289282%_ _%type289333%_)
                                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%entry289316289327%_)
                                                     (let ((_%$%hd289320289340%_
                                                            (##car _%$%entry289316289327%_))
                                                           (_%$%tl289321289342%_
                                                            (##cdr _%$%entry289316289327%_)))
                                                       (let ((_%key289345%_
                                                              _%$%hd289320289340%_))
                                                         (if (pair? _%$%tl289321289342%_)
                                                             (let ((_%$%hd289322289347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl289321289342%_))
                           (_%$%tl289323289349%_ (##cdr _%$%tl289321289342%_)))
                       (let ((_%required?289352%_ _%$%hd289322289347%_))
                         (if (pair? _%$%tl289323289349%_)
                             (let ((_%$%hd289324289354%_
                                    (##car _%$%tl289323289349%_))
                                   (_%$%tl289325289356%_
                                    (##cdr _%$%tl289323289349%_)))
                               (let ((_%type289359%_ _%$%hd289324289354%_))
                                 (if (null? _%$%tl289325289356%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K289319289337%_
                                        _%type289359%_
                                        _%required?289352%_
                                        _%key289345%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E289318289330%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E289318289330%_)))))
                     (let () (declare (not safe)) (_%$%E289318289330%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E289318289330%_)))))
                                             _%keywords289310%_)
                                        (cons _%other-keys?289309%_
                                              (cons (if _%result289308%_
                                                        (_%transform-result289284%_
                                                         _%result289308%_)
                                                        '#f)
                                                    '())))))))))
        (if (pair? _%$%arm289285289302%_)
            (let ((_%$%hd289289289364%_ (##car _%$%arm289285289302%_))
                  (_%$%tl289290289366%_ (##cdr _%$%arm289285289302%_)))
              (let ((_%minimum289369%_ _%$%hd289289289364%_))
                (if (pair? _%$%tl289290289366%_)
                    (let ((_%$%hd289291289371%_ (##car _%$%tl289290289366%_))
                          (_%$%tl289292289373%_ (##cdr _%$%tl289290289366%_)))
                      (let ((_%positional289376%_ _%$%hd289291289371%_))
                        (if (pair? _%$%tl289292289373%_)
                            (let ((_%$%hd289293289378%_
                                   (##car _%$%tl289292289373%_))
                                  (_%$%tl289294289380%_
                                   (##cdr _%$%tl289292289373%_)))
                              (let ((_%rest289383%_ _%$%hd289293289378%_))
                                (if (pair? _%$%tl289294289380%_)
                                    (let ((_%$%hd289295289385%_
                                           (##car _%$%tl289294289380%_))
                                          (_%$%tl289296289387%_
                                           (##cdr _%$%tl289294289380%_)))
                                      (let ((_%keywords289390%_
                                             _%$%hd289295289385%_))
                                        (if (pair? _%$%tl289296289387%_)
                                            (let ((_%$%hd289297289392%_
                                                   (##car _%$%tl289296289387%_))
                                                  (_%$%tl289298289394%_
                                                   (##cdr _%$%tl289296289387%_)))
                                              (let ((_%other-keys?289397%_
                                                     _%$%hd289297289392%_))
                                                (if (pair? _%$%tl289298289394%_)
                                                    (let ((_%$%hd289299289399%_
                                                           (##car _%$%tl289298289394%_))
                                                          (_%$%tl289300289401%_
                                                           (##cdr _%$%tl289298289394%_)))
                                                      (let ((_%result289404%_
                                                             _%$%hd289299289399%_))
                                                        (if (null? _%$%tl289300289401%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%K289288289361%_
                                                               _%result289404%_
                                                               _%other-keys?289397%_
                                                               _%keywords289390%_
                                                               _%rest289383%_
                                                               _%positional289376%_
                                                               _%minimum289369%_))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%E289287289305%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E289287289305%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E289287289305%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E289287289305%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%E289287289305%_)))))
                    (let () (declare (not safe)) (_%$%E289287289305%_)))))
            (let () (declare (not safe)) (_%$%E289287289305%_))))))
  (define gxc#map-fn-type-operands__0
    (lambda (_%transform289409%_ _%arm289410%_)
      (let ((_%transform-result289412%_ _%transform289409%_))
        (gxc#map-fn-type-operands__%
         _%transform289409%_
         _%arm289410%_
         _%transform-result289412%_))))
  (define gxc#map-fn-type-operands
    (lambda (_g292179_ _g292180_ #!optional (_g292181_ '#!missing-argument))
      (cond ((##eq? _g292181_ '#!missing-argument)
             (gxc#map-fn-type-operands__0 _g292179_ _g292180_))
            (else
             (gxc#map-fn-type-operands__% _g292179_ _g292180_ _g292181_)))))
  (define gxc#map-signature-type
    (lambda (_%transform289172%_ _%expr289173%_)
      (let* ((_%$%expr289174289194%_ _%expr289173%_)
             (_%$%else289178289202%_ (lambda () _%expr289173%_)))
        (let ((_%$%K289186289257%_
               (lambda (_%args289253%_ _%runtime289254%_ _%name289255%_)
                 (cons 'application
                       (cons _%name289255%_
                             (cons (_%transform289172%_ _%runtime289254%_)
                                   (map _%transform289172%_
                                        _%args289253%_))))))
              (_%$%K289183289236%_
               (lambda (_%arms289229%_ _%tag289230%_)
                 (cons _%tag289230%_
                       (map (lambda (_%$%g289231289233%_)
                              (gxc#map-fn-type-operands__0
                               _%transform289172%_
                               _%$%g289231289233%_))
                            _%arms289229%_))))
              (_%$%K289180289209%_
               (lambda (_%types289206%_ _%tag289207%_)
                 (cons _%tag289207%_
                       (map _%transform289172%_ _%types289206%_)))))
          (let ((_%__match291540291541%_
                 (lambda (_%$%hd289184289239%_ _%$%tl289185289241%_)
                   (if (##eq? _%$%hd289184289239%_ 'verified-fn)
                       (let ((_%tag289244%_ _%$%hd289184289239%_)
                             (_%arms289248%_ _%$%tl289185289241%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K289183289236%_ _%arms289248%_ _%tag289244%_)))
                       (if (memq _%$%hd289184289239%_
                                 '(union nullable values refined soft repeat))
                           (let ((_%tag289217%_ _%$%hd289184289239%_)
                                 (_%types289223%_ _%$%tl289185289241%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K289180289209%_
                                _%types289223%_
                                _%tag289217%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else289178289202%_)))))))
            (if (pair? _%$%expr289174289194%_)
                (let ((_%$%tl289188289262%_ (##cdr _%$%expr289174289194%_))
                      (_%$%hd289187289260%_ (##car _%$%expr289174289194%_)))
                  (if (##eq? _%$%hd289187289260%_ 'application)
                      (if (pair? _%$%tl289188289262%_)
                          (let ((_%$%tl289190289267%_
                                 (##cdr _%$%tl289188289262%_))
                                (_%$%hd289189289265%_
                                 (##car _%$%tl289188289262%_)))
                            (if (pair? _%$%tl289190289267%_)
                                (let ((_%$%tl289192289274%_
                                       (##cdr _%$%tl289190289267%_))
                                      (_%$%hd289191289272%_
                                       (##car _%$%tl289190289267%_)))
                                  (let ((_%name289270%_ _%$%hd289189289265%_)
                                        (_%runtime289277%_
                                         _%$%hd289191289272%_)
                                        (_%args289279%_ _%$%tl289192289274%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289186289257%_
                                       _%args289279%_
                                       _%runtime289277%_
                                       _%name289270%_))))
                                (if (memq _%$%hd289187289260%_
                                          '(union nullable
                                                  values
                                                  refined
                                                  soft
                                                  repeat))
                                    (let ((_%tag289217%_ _%$%hd289187289260%_)
                                          (_%types289223%_
                                           _%$%tl289188289262%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K289180289209%_
                                         _%types289223%_
                                         _%tag289217%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else289178289202%_)))))
                          (if (memq _%$%hd289187289260%_
                                    '(union nullable
                                            values
                                            refined
                                            soft
                                            repeat))
                              (let ((_%tag289217%_ _%$%hd289187289260%_)
                                    (_%types289223%_ _%$%tl289188289262%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K289180289209%_
                                   _%types289223%_
                                   _%tag289217%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else289178289202%_))))
                      (if (##eq? _%$%hd289187289260%_ 'fn)
                          (let ((_%tag289244%_ _%$%hd289187289260%_)
                                (_%arms289246%_ _%$%tl289188289262%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K289183289236%_
                               _%arms289246%_
                               _%tag289244%_)))
                          (_%__match291540291541%_
                           _%$%hd289187289260%_
                           _%$%tl289188289262%_))))
                (let () (declare (not safe)) (_%$%else289178289202%_))))))))
  (define gxc#read-quantified-type
    (lambda (_%where289052%_ _%expr289053%_)
      (letrec ((_%read-type289055%_
                (lambda (_%expr289057%_ _%scopes289058%_)
                  (let* ((_%$%expr289059289085%_ _%expr289057%_)
                         (_%$%else289063289097%_
                          (lambda ()
                            (gxc#map-signature-type
                             (lambda (_%$%g289092289094%_)
                               (let ()
                                 (declare (not safe))
                                 (_%read-type289055%_
                                  _%$%g289092289094%_
                                  _%scopes289058%_)))
                             _%expr289057%_))))
                    (let ((_%$%K289075289147%_
                           (lambda (_%body289140%_ _%count289141%_)
                             (if (and (fixnum? _%count289141%_)
                                      (##fxpositive? _%count289141%_))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Expected a positive type parameter count"
                                    _%where289052%_
                                    _%expr289057%_)))
                             (let ((_%parameters289145%_
                                    (map (lambda (_%_289143%_)
                                           (##structure
                                            gxc#!parameter::t
                                            (##gensym 'parameter)))
                                         (##iota _%count289141%_))))
                               (gxc#make-quantified-type
                                _%parameters289145%_
                                (let ((__tmp292182
                                       (cons _%parameters289145%_
                                             _%scopes289058%_)))
                                  (declare (not safe))
                                  (_%read-type289055%_
                                   _%body289140%_
                                   __tmp292182))))))
                          (_%$%K289068289115%_
                           (lambda (_%index289112%_ _%depth289113%_)
                             (if (and (fixnum? _%depth289113%_)
                                      (##fx<= '0 _%depth289113%_)
                                      (##fx< _%depth289113%_
                                             (length _%scopes289058%_))
                                      (fixnum? _%index289112%_)
                                      (##fx<= '0 _%index289112%_)
                                      (##fx< _%index289112%_
                                             (length (list-ref
                                                      _%scopes289058%_
                                                      _%depth289113%_))))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Type parameter is outside its binder"
                                    _%where289052%_
                                    _%expr289057%_)))
                             (list-ref
                              (list-ref _%scopes289058%_ _%depth289113%_)
                              _%index289112%_)))
                          (_%$%K289065289102%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gxc#raise-compile-error
                                '"Malformed quantified type"
                                _%where289052%_
                                _%expr289057%_)))))
                      (if (pair? _%$%expr289059289085%_)
                          (let ((_%$%tl289077289152%_
                                 (##cdr _%$%expr289059289085%_))
                                (_%$%hd289076289150%_
                                 (##car _%$%expr289059289085%_)))
                            (if (##eq? _%$%hd289076289150%_ 'forall)
                                (if (pair? _%$%tl289077289152%_)
                                    (let ((_%$%tl289079289157%_
                                           (##cdr _%$%tl289077289152%_))
                                          (_%$%hd289078289155%_
                                           (##car _%$%tl289077289152%_)))
                                      (if (pair? _%$%tl289079289157%_)
                                          (let ((_%$%tl289081289164%_
                                                 (##cdr _%$%tl289079289157%_))
                                                (_%$%hd289080289162%_
                                                 (##car _%$%tl289079289157%_)))
                                            (if (pair? _%$%hd289080289162%_)
                                                (let ((_%$%hd289082289169%_
                                                       (##car _%$%hd289080289162%_)))
                                                  (if (##eq? _%$%hd289082289169%_
                                                             'fn)
                                                      (if (null? _%$%tl289081289164%_)
                                                          (let ((_%count289160%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd289078289155%_)
                        (_%body289167%_ _%$%hd289080289162%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K289075289147%_ _%body289167%_ _%count289160%_)))
                  (let () (declare (not safe)) (_%$%K289065289102%_)))
              (let () (declare (not safe)) (_%$%K289065289102%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K289065289102%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K289065289102%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289065289102%_)))
                                (if (##eq? _%$%hd289076289150%_ 'parameter)
                                    (if (pair? _%$%tl289077289152%_)
                                        (let ((_%$%tl289072289125%_
                                               (##cdr _%$%tl289077289152%_))
                                              (_%$%hd289071289123%_
                                               (##car _%$%tl289077289152%_)))
                                          (if (pair? _%$%tl289072289125%_)
                                              (let ((_%$%tl289074289132%_
                                                     (##cdr _%$%tl289072289125%_))
                                                    (_%$%hd289073289130%_
                                                     (##car _%$%tl289072289125%_)))
                                                (if (null? _%$%tl289074289132%_)
                                                    (let ((_%depth289128%_
                                                           _%$%hd289071289123%_)
                                                          (_%index289135%_
                                                           _%$%hd289073289130%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K289068289115%_
                                                         _%index289135%_
                                                         _%depth289128%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K289065289102%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K289065289102%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K289065289102%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else289063289097%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%else289063289097%_))))))))
        (let ()
          (declare (not safe))
          (_%read-type289055%_ _%expr289053%_ '())))))
  (define gxc#parameter-reference
    (lambda (_%parameter289000%_ _%scopes289001%_)
      (let _%loop289003%_ ((_%scopes289005%_ _%scopes289001%_)
                           (_%depth289006%_ '0))
        (let* ((_%$%scopes289007289016%_ _%scopes289005%_)
               (_%$%E289010289020%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%scopes289007289016%_
                           '([parameters . outer])
                           '([])))
                  '#!void)))
          (let ((_%$%K289012289040%_
                 (lambda (_%outer289031%_ _%parameters289032%_)
                   (let ((_%$e289034%_
                          (memq _%parameter289000%_ _%parameters289032%_)))
                     (if _%$e289034%_
                         (let ((_%tail289037%_ _%$e289034%_))
                           (cons 'parameter
                                 (cons _%depth289006%_
                                       (cons (let ((_g291507_
                                                    (length _%parameters289032%_))
                                                   (_g291508_
                                                    (length _%tail289037%_)))
                                               (let ((_g291509_
                                                      (##fx-? _g291507_
                                                              _g291508_)))
                                                 (if _g291509_
                                                     _g291509_
                                                     (- _g291507_ _g291508_))))
                                             '()))))
                         (let ((__tmp292183 (fx+ _%depth289006%_ '1)))
                           (declare (not safe))
                           (_%loop289003%_ _%outer289031%_ __tmp292183))))))
                (_%$%K289011289025%_ (lambda () '#f)))
            (let ((_%$%try-match289009289028%_
                   (lambda ()
                     (if (null? _%$%scopes289007289016%_)
                         (let () (declare (not safe)) (_%$%K289011289025%_))
                         (let ()
                           (declare (not safe))
                           (_%$%E289010289020%_))))))
              (if (pair? _%$%scopes289007289016%_)
                  (let ((_%$%tl289014289045%_ (##cdr _%$%scopes289007289016%_))
                        (_%$%hd289013289043%_
                         (##car _%$%scopes289007289016%_)))
                    (let ((_%parameters289048%_ _%$%hd289013289043%_)
                          (_%outer289050%_ _%$%tl289014289045%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K289012289040%_
                         _%outer289050%_
                         _%parameters289048%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match289009289028%_)))))))))
  (define gxc#write-quantified-type__%
    (lambda (_%type288967%_ _%local?288968%_)
      (letrec ((_%write-type288970%_
                (lambda (_%expr288972%_ _%scopes288973%_)
                  (if (##structure-instance-of? _%expr288972%_ 'gxc#!forall::t)
                      (let ((_%parameters288976%_
                             (##unchecked-structure-ref
                              _%expr288972%_
                              '3
                              '#f
                              '#f)))
                        (cons 'forall
                              (cons (length _%parameters288976%_)
                                    (cons (let ((__tmp292185
                                                 (##unchecked-structure-ref
                                                  _%expr288972%_
                                                  '4
                                                  '#f
                                                  '#f))
                                                (__tmp292184
                                                 (cons _%parameters288976%_
                                                       _%scopes288973%_)))
                                            (declare (not safe))
                                            (_%write-type288970%_
                                             __tmp292185
                                             __tmp292184))
                                          '()))))
                      (if (##structure-instance-of?
                           _%expr288972%_
                           'gxc#!parameter::t)
                          (let ((_%$e288979%_
                                 (gxc#parameter-reference
                                  _%expr288972%_
                                  _%scopes288973%_)))
                            (if _%$e288979%_
                                _%$e288979%_
                                (let ((_%$e288982%_
                                       (if _%local?288968%_
                                           _%expr288972%_
                                           '#f)))
                                  (if _%$e288982%_
                                      _%$e288982%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#raise-compile-error
                                         '"Cannot publish a free type parameter"
                                         _%expr288972%_))))))
                          (gxc#map-signature-type
                           (lambda (_%$%g288985288987%_)
                             (let ()
                               (declare (not safe))
                               (_%write-type288970%_
                                _%$%g288985288987%_
                                _%scopes288973%_)))
                           _%expr288972%_))))))
        (let ()
          (declare (not safe))
          (_%write-type288970%_ _%type288967%_ '())))))
  (define gxc#write-quantified-type__0
    (lambda (_%type288993%_)
      (let ((_%local?288995%_ '#f))
        (gxc#write-quantified-type__% _%type288993%_ _%local?288995%_))))
  (define gxc#write-quantified-type
    (lambda (_g292186_ #!optional (_g292187_ '#!missing-argument))
      (cond ((##eq? _g292187_ '#!missing-argument)
             (gxc#write-quantified-type__0 _g292186_))
            (else (gxc#write-quantified-type__% _g292186_ _g292187_)))))
  (define gxc#make-quantified-type
    (lambda (_%parameters288925%_ _%body288926%_)
      (let ((_%type288963%_
             (let* ((_%id288928%_ 'procedure)
                    (_%signature288931%_ '#f)
                    (_%parameters288934%_ _%parameters288925%_)
                    (_%body288937%_ _%body288926%_)
                    (_%comparison-key288940%_ '#f)
                    (_%signature288952%_ _%signature288931%_))
               (gxc#__make-!forall
                _%id288928%_
                _%signature288952%_
                _%parameters288934%_
                _%body288937%_
                _%comparison-key288940%_))))
        (##unchecked-structure-set!
         _%type288963%_
         (gxc#write-quantified-type__% _%type288963%_ '#t)
         '5
         '#f
         '#f)
        _%type288963%_)))
  (define gxc#repeated-input?
    (lambda (_%term288923%_)
      (if (pair? _%term288923%_) (eq? (##car _%term288923%_) 'repeat) '#f)))
  (define gxc#__variadic-quantified-type?
    (lambda (_%type288900%_)
      (let ((_%type288909%_ _%type288900%_))
        (let ((__tmp292189
               (lambda (_%arm288921%_)
                 (let ((__tmp292190 (cadr _%arm288921%_)))
                   (##fast-call ormap__0 gxc#repeated-input? __tmp292190))))
              (__tmp292188
               (cdr (##unchecked-structure-ref _%type288909%_ '4 '#f '#f))))
          (##fast-call ormap__0 __tmp292189 __tmp292188)))))
  (define gxc#variadic-quantified-type?
    (lambda (_%type288879%_)
      (let ((_%type288888%_ _%type288879%_))
        (gxc#__variadic-quantified-type? _%type288888%_))))
  (define gxc#__expand-variadic-arm
    (lambda (_%arm288729%_ _%parameter288730%_ _%count288731%_)
      (let ((_%arm288740%_ _%arm288729%_))
        (letrec* ((_%positions288752%_
                   (map (lambda (_%_288877%_)
                          (##structure
                           gxc#!parameter::t
                           (##gensym 'parameter)))
                        (iota _%count288731%_)))
                  (_%expand288755%_
                   (lambda (_%type288845%_)
                     (let* ((_%$%type288846288854%_ _%type288845%_)
                            (_%$%else288848288862%_
                             (lambda ()
                               (gxc#map-signature-type
                                _%expand288755%_
                                _%type288845%_)))
                            (_%$%K288850288867%_
                             (lambda (_%arms288865%_)
                               (cons 'fn
                                     (map _%expand-arm288757%_
                                          _%arms288865%_)))))
                       (if (pair? _%$%type288846288854%_)
                           (let ((_%$%hd288851288870%_
                                  (##car _%$%type288846288854%_))
                                 (_%$%tl288852288872%_
                                  (##cdr _%$%type288846288854%_)))
                             (if (##eq? _%$%hd288851288870%_ 'fn)
                                 (let ((_%arms288875%_ _%$%tl288852288872%_))
                                   (declare (not safe))
                                   (_%$%K288850288867%_ _%arms288875%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else288848288862%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%else288848288862%_))))))
                  (_%expand-input288756%_
                   (lambda (_%input288835%_ _%rest288836%_)
                     (if (gxc#repeated-input? _%input288835%_)
                         (let ((__tmp292191
                                (lambda (_%position288838%_ _%tail288839%_)
                                  (letrec ((_%subst288841%_
                                            (lambda (_%type288843%_)
                                              (if (eq? _%type288843%_
                                                       _%parameter288730%_)
                                                  _%position288838%_
                                                  (gxc#map-signature-type
                                                   _%subst288841%_
                                                   _%type288843%_)))))
                                    (cons (let ((__tmp292192
                                                 (cadr _%input288835%_)))
                                            (declare (not safe))
                                            (_%subst288841%_ __tmp292192))
                                          _%tail288839%_)))))
                           (##fast-call
                            foldr__0
                            __tmp292191
                            _%rest288836%_
                            _%positions288752%_))
                         (cons (let ()
                                 (declare (not safe))
                                 (_%expand288755%_ _%input288835%_))
                               _%rest288836%_))))
                  (_%expand-arm288757%_
                   (lambda (_%fields288759%_)
                     (let* ((_%$%fields288760288777%_ _%fields288759%_)
                            (_%$%E288762288780%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%fields288760288777%_
                                        '([minimum
                                           inputs
                                           rest
                                           keys
                                           others?
                                           result])))
                               '#!void))
                            (_%$%K288763288790%_
                             (lambda (_%result288783%_
                                      _%others?288784%_
                                      _%keys288785%_
                                      _%rest288786%_
                                      _%inputs288787%_
                                      _%minimum288788%_)
                               (cons (if (let ()
                                           (##fast-call
                                            ormap__0
                                            gxc#repeated-input?
                                            _%inputs288787%_))
                                         (+ _%minimum288788%_ _%count288731%_)
                                         _%minimum288788%_)
                                     (cons (let ()
                                             (##fast-call
                                              foldr__0
                                              _%expand-input288756%_
                                              '()
                                              _%inputs288787%_))
                                           (cons _%rest288786%_
                                                 (cons _%keys288785%_
                                                       (cons _%others?288784%_
                                                             (cons (if _%result288783%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%expand288755%_ _%result288783%_))
                               '#f)
                           '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%fields288760288777%_)
                           (let ((_%$%hd288764288793%_
                                  (##car _%$%fields288760288777%_))
                                 (_%$%tl288765288795%_
                                  (##cdr _%$%fields288760288777%_)))
                             (let ((_%minimum288798%_ _%$%hd288764288793%_))
                               (if (pair? _%$%tl288765288795%_)
                                   (let ((_%$%hd288766288800%_
                                          (##car _%$%tl288765288795%_))
                                         (_%$%tl288767288802%_
                                          (##cdr _%$%tl288765288795%_)))
                                     (let ((_%inputs288805%_
                                            _%$%hd288766288800%_))
                                       (if (pair? _%$%tl288767288802%_)
                                           (let ((_%$%hd288768288807%_
                                                  (##car _%$%tl288767288802%_))
                                                 (_%$%tl288769288809%_
                                                  (##cdr _%$%tl288767288802%_)))
                                             (let ((_%rest288812%_
                                                    _%$%hd288768288807%_))
                                               (if (pair? _%$%tl288769288809%_)
                                                   (let ((_%$%hd288770288814%_
                                                          (##car _%$%tl288769288809%_))
                                                         (_%$%tl288771288816%_
                                                          (##cdr _%$%tl288769288809%_)))
                                                     (let ((_%keys288819%_
                                                            _%$%hd288770288814%_))
                                                       (if (pair? _%$%tl288771288816%_)
                                                           (let ((_%$%hd288772288821%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl288771288816%_))
                         (_%$%tl288773288823%_ (##cdr _%$%tl288771288816%_)))
                     (let ((_%others?288826%_ _%$%hd288772288821%_))
                       (if (pair? _%$%tl288773288823%_)
                           (let ((_%$%hd288774288828%_
                                  (##car _%$%tl288773288823%_))
                                 (_%$%tl288775288830%_
                                  (##cdr _%$%tl288773288823%_)))
                             (let ((_%result288833%_ _%$%hd288774288828%_))
                               (if (null? _%$%tl288775288830%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K288763288790%_
                                      _%result288833%_
                                      _%others?288826%_
                                      _%keys288819%_
                                      _%rest288812%_
                                      _%inputs288805%_
                                      _%minimum288798%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E288762288780%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E288762288780%_)))))
                   (let () (declare (not safe)) (_%$%E288762288780%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E288762288780%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E288762288780%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E288762288780%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E288762288780%_)))))))
          (let ((_g292092_ gxc#make-!fn-arm)
                (_g292093_
                 (let ((__tmp292193
                        (cdr (let ()
                               (##fast-call __struct->list _%arm288740%_)))))
                   (declare (not safe))
                   (_%expand-arm288757%_ __tmp292193))))
            (if (list? _g292093_)
                (##apply _g292092_ _g292093_)
                (apply _g292092_ _g292093_)))))))
  (define gxc#expand-variadic-arm
    (lambda (_%arm288706%_ _%parameter288707%_ _%count288708%_)
      (let ((_%arm288717%_ _%arm288706%_))
        (gxc#__expand-variadic-arm
         _%arm288717%_
         _%parameter288707%_
         _%count288708%_))))
  (define gxc#__instantiate-quantified-type
    (lambda (_%where288674%_ _%type288675%_ _%actuals288676%_)
      (let ((_%type288685%_ _%type288675%_))
        (if (##fx= (length (##unchecked-structure-ref
                            _%type288685%_
                            '3
                            '#f
                            '#f))
                   (length _%actuals288676%_))
            '#!void
            (let ((__tmp292194
                   (length (##unchecked-structure-ref
                            _%type288685%_
                            '3
                            '#f
                            '#f))))
              (declare (not safe))
              (gxc#raise-compile-error
               '"Wrong number of type arguments"
               _%where288674%_
               __tmp292194
               _%actuals288676%_)))
        (let ((_%bindings288697%_
               (map cons
                    (##unchecked-structure-ref _%type288685%_ '3 '#f '#f)
                    _%actuals288676%_)))
          (letrec ((_%subst288699%_
                    (lambda (_%expr288701%_)
                      (if (##structure-instance-of?
                           _%expr288701%_
                           'gxc#!parameter::t)
                          (let ()
                            (##fast-call
                             agetq__case1
                             _%expr288701%_
                             _%bindings288697%_
                             _%expr288701%_))
                          (if (##structure-instance-of?
                               _%expr288701%_
                               'gxc#!forall::t)
                              (gxc#make-quantified-type
                               (##unchecked-structure-ref
                                _%expr288701%_
                                '3
                                '#f
                                '#f)
                               (let ((__tmp292195
                                      (##unchecked-structure-ref
                                       _%expr288701%_
                                       '4
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%subst288699%_ __tmp292195)))
                              (gxc#map-signature-type
                               _%subst288699%_
                               _%expr288701%_))))))
            (gxc#optimizer-resolve-type-expression
             _%where288674%_
             (let ((__tmp292196
                    (##unchecked-structure-ref _%type288685%_ '4 '#f '#f)))
               (declare (not safe))
               (_%subst288699%_ __tmp292196))))))))
  (define gxc#instantiate-quantified-type
    (lambda (_%where288651%_ _%type288652%_ _%actuals288653%_)
      (let ((_%type288662%_ _%type288652%_))
        (gxc#__instantiate-quantified-type
         _%where288651%_
         _%type288662%_
         _%actuals288653%_))))
  (define gxc#!interface::t
    (let ((__tmp292198 (list gxc#!type::t))
          (__tmp292197 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!interface::t
       '!interface
       __tmp292198
       '(methods)
       __tmp292197
       '#f)))
  (define gxc#!interface?
    (let () (##fast-call __make-class-predicate gxc#!interface::t)))
  (define gxc#make-!interface
    (lambda _%$args288648%_
      (##apply make-instance gxc#!interface::t _%$args288648%_)))
  (define gxc#!interface-methods
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!interface::t 'methods)))
  (define gxc#!interface-id
    (let () (##fast-call __make-class-slot-accessor gxc#!interface::t 'id)))
  (define gxc#!interface-methods-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!interface::t 'methods)))
  (define gxc#!interface-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!interface::t 'id)))
  (define gxc#&!interface-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface::t
       'methods)))
  (define gxc#&!interface-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface::t
       'id)))
  (define gxc#&!interface-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface::t
       'methods)))
  (define gxc#&!interface-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!interface::t 'id)))
  (define gxc#!lambda::t
    (let ((__tmp292200 (list gxc#!procedure::t))
          (__tmp292199 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!lambda::t
       '!lambda
       __tmp292200
       '(arity dispatch inline inline-typedecl)
       __tmp292199
       ':init!)))
  (define gxc#!lambda?
    (let () (##fast-call __make-class-predicate gxc#!lambda::t)))
  (define gxc#make-!lambda
    (lambda _%$args288645%_
      (##apply make-instance gxc#!lambda::t _%$args288645%_)))
  (define gxc#!lambda-arity
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'arity)))
  (define gxc#!lambda-dispatch
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'dispatch)))
  (define gxc#!lambda-inline
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'inline)))
  (define gxc#!lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#!lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'id)))
  (define gxc#!lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!lambda::t 'signature)))
  (define gxc#!lambda-arity-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'arity)))
  (define gxc#!lambda-dispatch-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'dispatch)))
  (define gxc#!lambda-inline-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'inline)))
  (define gxc#!lambda-inline-typedecl-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!lambda::t 'inline-typedecl)))
  (define gxc#!lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'id)))
  (define gxc#!lambda-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'signature)))
  (define gxc#&!lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'arity)))
  (define gxc#&!lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'dispatch)))
  (define gxc#&!lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'inline)))
  (define gxc#&!lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#&!lambda-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!lambda::t 'id)))
  (define gxc#&!lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'signature)))
  (define gxc#&!lambda-arity-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!lambda::t 'arity)))
  (define gxc#&!lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'dispatch)))
  (define gxc#&!lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'inline)))
  (define gxc#&!lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#&!lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!lambda::t 'id)))
  (define gxc#&!lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'signature)))
  (define gxc#__!lambda-signature-set!
    (lambda (_%$obj288620%_ _%signature288621%_)
      (let* ((_%$obj288630%_ _%$obj288620%_)
             (_%signature288635%_ _%signature288621%_))
        (##unchecked-structure-set!
         _%$obj288630%_
         _%signature288635%_
         '2
         '#f
         '#f))))
  (define gxc#!lambda-signature-set!
    (lambda (_%$obj288582%_ _%signature288584%_)
      (let* ((_%$obj288597%_
              (let ((_%val288594%_ _%$obj288582%_))
                (if (##structure-instance-of? _%val288594%_ 'gxc#!lambda::t)
                    _%val288594%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!lambda? val)
                         'value:
                         _%val288594%_))
                      '#!void))))
             (_%signature288610%_
              (let ((_%val288602%_ _%signature288584%_))
                (if (or (not _%val288602%_)
                        (##structure-direct-instance-of?
                         _%val288602%_
                         'gxc#!signature::t))
                    _%val288602%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val288602%_))
                      '#!void)))))
        (gxc#__!lambda-signature-set! _%$obj288597%_ _%signature288610%_))))
  (define gxc#!case-lambda::t
    (let ((__tmp292202 (list gxc#!procedure::t))
          (__tmp292201 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!case-lambda::t
       '!case-lambda
       __tmp292202
       '(clauses)
       __tmp292201
       ':init!)))
  (define gxc#!case-lambda?
    (let () (##fast-call __make-class-predicate gxc#!case-lambda::t)))
  (define gxc#make-!case-lambda
    (lambda _%$args288579%_
      (##apply make-instance gxc#!case-lambda::t _%$args288579%_)))
  (define gxc#!case-lambda-clauses
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'clauses)))
  (define gxc#!case-lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'id)))
  (define gxc#!case-lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'signature)))
  (define gxc#!case-lambda-clauses-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'clauses)))
  (define gxc#!case-lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'id)))
  (define gxc#!case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'signature)))
  (define gxc#&!case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'clauses)))
  (define gxc#&!case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'id)))
  (define gxc#&!case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'signature)))
  (define gxc#&!case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'clauses)))
  (define gxc#&!case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'id)))
  (define gxc#&!case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'signature)))
  (define gxc#__!case-lambda-signature-set!
    (lambda (_%$obj288554%_ _%signature288555%_)
      (let* ((_%$obj288564%_ _%$obj288554%_)
             (_%signature288569%_ _%signature288555%_))
        (##unchecked-structure-set!
         _%$obj288564%_
         _%signature288569%_
         '2
         '#f
         '#f))))
  (define gxc#!case-lambda-signature-set!
    (lambda (_%$obj288516%_ _%signature288518%_)
      (let* ((_%$obj288531%_
              (let ((_%val288528%_ _%$obj288516%_))
                (if (##structure-instance-of?
                     _%val288528%_
                     'gxc#!case-lambda::t)
                    _%val288528%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!case-lambda? val)
                         'value:
                         _%val288528%_))
                      '#!void))))
             (_%signature288544%_
              (let ((_%val288536%_ _%signature288518%_))
                (if (or (not _%val288536%_)
                        (##structure-direct-instance-of?
                         _%val288536%_
                         'gxc#!signature::t))
                    _%val288536%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val288536%_))
                      '#!void)))))
        (gxc#__!case-lambda-signature-set!
         _%$obj288531%_
         _%signature288544%_))))
  (define gxc#!kw-lambda::t
    (let ((__tmp292204 (list gxc#!procedure::t))
          (__tmp292203 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda::t
       '!kw-lambda
       __tmp292204
       '(table dispatch)
       __tmp292203
       ':init!)))
  (define gxc#!kw-lambda?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda::t)))
  (define gxc#make-!kw-lambda
    (lambda _%$args288513%_
      (##apply make-instance gxc#!kw-lambda::t _%$args288513%_)))
  (define gxc#!kw-lambda-table
    (let () (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'table)))
  (define gxc#!kw-lambda-dispatch
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'dispatch)))
  (define gxc#!kw-lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'id)))
  (define gxc#!kw-lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'signature)))
  (define gxc#!kw-lambda-table-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'table)))
  (define gxc#!kw-lambda-dispatch-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'dispatch)))
  (define gxc#!kw-lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'id)))
  (define gxc#!kw-lambda-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'signature)))
  (define gxc#&!kw-lambda-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'table)))
  (define gxc#&!kw-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'dispatch)))
  (define gxc#&!kw-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'id)))
  (define gxc#&!kw-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'signature)))
  (define gxc#&!kw-lambda-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'table)))
  (define gxc#&!kw-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'dispatch)))
  (define gxc#&!kw-lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!kw-lambda::t 'id)))
  (define gxc#&!kw-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'signature)))
  (define gxc#__!kw-lambda-signature-set!
    (lambda (_%$obj288488%_ _%signature288489%_)
      (let* ((_%$obj288498%_ _%$obj288488%_)
             (_%signature288503%_ _%signature288489%_))
        (##unchecked-structure-set!
         _%$obj288498%_
         _%signature288503%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-signature-set!
    (lambda (_%$obj288450%_ _%signature288452%_)
      (let* ((_%$obj288465%_
              (let ((_%val288462%_ _%$obj288450%_))
                (if (##structure-instance-of? _%val288462%_ 'gxc#!kw-lambda::t)
                    _%val288462%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!kw-lambda? val)
                         'value:
                         _%val288462%_))
                      '#!void))))
             (_%signature288478%_
              (let ((_%val288470%_ _%signature288452%_))
                (if (or (not _%val288470%_)
                        (##structure-direct-instance-of?
                         _%val288470%_
                         'gxc#!signature::t))
                    _%val288470%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val288470%_))
                      '#!void)))))
        (gxc#__!kw-lambda-signature-set! _%$obj288465%_ _%signature288478%_))))
  (define gxc#!kw-lambda-primary::t
    (let ((__tmp292206 (list gxc#!procedure::t))
          (__tmp292205 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda-primary::t
       '!kw-lambda-primary
       __tmp292206
       '(keys main)
       __tmp292205
       ':init!)))
  (define gxc#!kw-lambda-primary?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda-primary::t)))
  (define gxc#make-!kw-lambda-primary
    (lambda _%$args288447%_
      (##apply make-instance gxc#!kw-lambda-primary::t _%$args288447%_)))
  (define gxc#!kw-lambda-primary-keys
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#!kw-lambda-primary-main
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#!kw-lambda-primary-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda-primary::t 'id)))
  (define gxc#!kw-lambda-primary-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#!kw-lambda-primary-keys-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'keys)))
  (define gxc#!kw-lambda-primary-main-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'main)))
  (define gxc#!kw-lambda-primary-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'id)))
  (define gxc#!kw-lambda-primary-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#&!kw-lambda-primary-keys
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#&!kw-lambda-primary-main
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#&!kw-lambda-primary-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'id)))
  (define gxc#&!kw-lambda-primary-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#&!kw-lambda-primary-keys-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#&!kw-lambda-primary-main-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#&!kw-lambda-primary-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'id)))
  (define gxc#&!kw-lambda-primary-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#__!kw-lambda-primary-signature-set!
    (lambda (_%$obj288422%_ _%signature288423%_)
      (let* ((_%$obj288432%_ _%$obj288422%_)
             (_%signature288437%_ _%signature288423%_))
        (##unchecked-structure-set!
         _%$obj288432%_
         _%signature288437%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-primary-signature-set!
    (lambda (_%$obj288384%_ _%signature288386%_)
      (let* ((_%$obj288399%_
              (let ((_%val288396%_ _%$obj288384%_))
                (if (##structure-instance-of?
                     _%val288396%_
                     'gxc#!kw-lambda-primary::t)
                    _%val288396%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!kw-lambda-primary? val)
                         'value:
                         _%val288396%_))
                      '#!void))))
             (_%signature288412%_
              (let ((_%val288404%_ _%signature288386%_))
                (if (or (not _%val288404%_)
                        (##structure-direct-instance-of?
                         _%val288404%_
                         'gxc#!signature::t))
                    _%val288404%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val288404%_))
                      '#!void)))))
        (gxc#__!kw-lambda-primary-signature-set!
         _%$obj288399%_
         _%signature288412%_))))
  (define gxc#!primitive::t
    (let ((__tmp292207 (list)))
      (##fast-call
       make-class-type
       'gxc#!primitive::t
       '!primitive
       __tmp292207
       '()
       '((equal: . #t))
       '#f)))
  (define gxc#!primitive?
    (let () (##fast-call __make-class-predicate gxc#!primitive::t)))
  (define gxc#make-!primitive
    (lambda _%$args288381%_
      (##apply make-instance gxc#!primitive::t _%$args288381%_)))
  (define gxc#!primitive-predicate::t
    (let ((__tmp292209 (list gxc#!primitive::t gxc#!procedure::t))
          (__tmp292208 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-predicate::t
       '!primitive-predicate
       __tmp292209
       '()
       __tmp292208
       ':init!)))
  (define gxc#!primitive-predicate?
    (let () (##fast-call __make-class-predicate gxc#!primitive-predicate::t)))
  (define gxc#make-!primitive-predicate
    (lambda _%$args288378%_
      (##apply make-instance gxc#!primitive-predicate::t _%$args288378%_)))
  (define gxc#!primitive-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#!primitive-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#!primitive-predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-predicate::t 'id)))
  (define gxc#!primitive-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#&!primitive-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#&!primitive-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#&!primitive-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#&!primitive-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#__!primitive-predicate-signature-set!
    (lambda (_%$obj288353%_ _%signature288354%_)
      (let* ((_%$obj288363%_ _%$obj288353%_)
             (_%signature288368%_ _%signature288354%_))
        (##unchecked-structure-set!
         _%$obj288363%_
         _%signature288368%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-predicate-signature-set!
    (lambda (_%$obj288315%_ _%signature288317%_)
      (let* ((_%$obj288330%_
              (let ((_%val288327%_ _%$obj288315%_))
                (if (##structure-instance-of?
                     _%val288327%_
                     'gxc#!primitive-predicate::t)
                    _%val288327%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!primitive-predicate? val)
                         'value:
                         _%val288327%_))
                      '#!void))))
             (_%signature288343%_
              (let ((_%val288335%_ _%signature288317%_))
                (if (or (not _%val288335%_)
                        (##structure-direct-instance-of?
                         _%val288335%_
                         'gxc#!signature::t))
                    _%val288335%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val288335%_))
                      '#!void)))))
        (gxc#__!primitive-predicate-signature-set!
         _%$obj288330%_
         _%signature288343%_))))
  (define gxc#!primitive-lambda::t
    (let ((__tmp292211 (list gxc#!primitive::t gxc#!lambda::t))
          (__tmp292210 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-lambda::t
       '!primitive-lambda
       __tmp292211
       '()
       __tmp292210
       ':init!)))
  (define gxc#!primitive-lambda?
    (let () (##fast-call __make-class-predicate gxc#!primitive-lambda::t)))
  (define gxc#make-!primitive-lambda
    (lambda _%$args288312%_
      (##apply make-instance gxc#!primitive-lambda::t _%$args288312%_)))
  (define gxc#!primitive-lambda-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!primitive-lambda::t 'id)))
  (define gxc#!primitive-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#!primitive-lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#!primitive-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#!primitive-lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#!primitive-lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#!primitive-lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-lambda::t 'id)))
  (define gxc#!primitive-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#!primitive-lambda-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-lambda::t 'arity)))
  (define gxc#!primitive-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#!primitive-lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#!primitive-lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#&!primitive-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'id)))
  (define gxc#&!primitive-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#&!primitive-lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#&!primitive-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#&!primitive-lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#&!primitive-lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#&!primitive-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'id)))
  (define gxc#&!primitive-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#&!primitive-lambda-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#&!primitive-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#&!primitive-lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#&!primitive-lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#__!primitive-lambda-signature-set!
    (lambda (_%$obj288287%_ _%signature288288%_)
      (let* ((_%$obj288297%_ _%$obj288287%_)
             (_%signature288302%_ _%signature288288%_))
        (##unchecked-structure-set!
         _%$obj288297%_
         _%signature288302%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-lambda-signature-set!
    (lambda (_%$obj288249%_ _%signature288251%_)
      (let* ((_%$obj288264%_
              (let ((_%val288261%_ _%$obj288249%_))
                (if (##structure-instance-of?
                     _%val288261%_
                     'gxc#!primitive-lambda::t)
                    _%val288261%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!primitive-lambda? val)
                         'value:
                         _%val288261%_))
                      '#!void))))
             (_%signature288277%_
              (let ((_%val288269%_ _%signature288251%_))
                (if (or (not _%val288269%_)
                        (##structure-direct-instance-of?
                         _%val288269%_
                         'gxc#!signature::t))
                    _%val288269%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val288269%_))
                      '#!void)))))
        (gxc#__!primitive-lambda-signature-set!
         _%$obj288264%_
         _%signature288277%_))))
  (define gxc#!primitive-case-lambda::t
    (let ((__tmp292213 (list gxc#!primitive::t gxc#!case-lambda::t))
          (__tmp292212 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-case-lambda::t
       '!primitive-case-lambda
       __tmp292213
       '()
       __tmp292212
       ':init!)))
  (define gxc#!primitive-case-lambda?
    (let ()
      (##fast-call __make-class-predicate gxc#!primitive-case-lambda::t)))
  (define gxc#make-!primitive-case-lambda
    (lambda _%$args288246%_
      (##apply make-instance gxc#!primitive-case-lambda::t _%$args288246%_)))
  (define gxc#!primitive-case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#!primitive-case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#!primitive-case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#!primitive-case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#!primitive-case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#!primitive-case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#&!primitive-case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#&!primitive-case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#&!primitive-case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#&!primitive-case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#&!primitive-case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#&!primitive-case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#__!primitive-case-lambda-signature-set!
    (lambda (_%$obj288221%_ _%signature288222%_)
      (let* ((_%$obj288231%_ _%$obj288221%_)
             (_%signature288236%_ _%signature288222%_))
        (##unchecked-structure-set!
         _%$obj288231%_
         _%signature288236%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-case-lambda-signature-set!
    (lambda (_%$obj288183%_ _%signature288185%_)
      (let* ((_%$obj288198%_
              (let ((_%val288195%_ _%$obj288183%_))
                (if (##structure-instance-of?
                     _%val288195%_
                     'gxc#!primitive-case-lambda::t)
                    _%val288195%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!primitive-case-lambda? val)
                         'value:
                         _%val288195%_))
                      '#!void))))
             (_%signature288211%_
              (let ((_%val288203%_ _%signature288185%_))
                (if (or (not _%val288203%_)
                        (##structure-direct-instance-of?
                         _%val288203%_
                         'gxc#!signature::t))
                    _%val288203%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val288203%_))
                      '#!void)))))
        (gxc#__!primitive-case-lambda-signature-set!
         _%$obj288198%_
         _%signature288211%_))))
  (define gxc#!abort:::init!
    (lambda (_%self288161%_)
      (let ((_%self288171%_ _%self288161%_))
        (##unchecked-structure-set! _%self288171%_ 'abort '1 '#f '#f))))
  (let ()
    (##fast-call bind-method!__% gxc#!abort::t ':init! gxc#!abort:::init! '#f))
  (define gxc#!class-meta:::init!
    (lambda (_%self288015%_ _%klass288016%_)
      (let ((_%self288026%_ _%self288015%_))
        (##unchecked-structure-set! _%self288026%_ 'class '1 '#f '#f)
        (##unchecked-structure-set!
         _%self288026%_
         _%klass288016%_
         '2
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class-meta::t
     ':init!
     gxc#!class-meta:::init!
     '#f))
  (define gxc#!class:::init!__0
    (lambda (_%self287647%_
             _%id287648%_
             _%super287649%_
             _%slots287650%_
             _%ctor-method287651%_
             _%struct?287652%_
             _%final?287653%_
             _%system?287654%_
             _%metaclass287655%_)
      (let ((_%self287665%_ _%self287647%_))
        (let _%lp287678%_ ((_%rest287680%_ _%super287649%_))
          (let* ((_%$%rest287681287689%_ _%rest287680%_)
                 (_%$%else287683287697%_ (lambda () '#!void))
                 (_%$%K287685287703%_
                  (lambda (_%rest287700%_ _%super-id287701%_)
                    (if (##unchecked-structure-ref
                         (gxc#optimizer-resolve-class
                          (list '!class _%id287648%_)
                          _%super-id287701%_)
                         '8
                         '#f
                         '#f)
                        (let ((__tmp292214 (list '!class _%id287648%_)))
                          (declare (not safe))
                          (gxc#raise-compile-error
                           '"cannot extend final class"
                           __tmp292214
                           _%super-id287701%_))
                        '#!void)
                    (let ()
                      (declare (not safe))
                      (_%lp287678%_ _%rest287700%_)))))
            (if (pair? _%$%rest287681287689%_)
                (let ((_%$%hd287686287706%_ (##car _%$%rest287681287689%_))
                      (_%$%tl287687287708%_ (##cdr _%$%rest287681287689%_)))
                  (let* ((_%super-id287711%_ _%$%hd287686287706%_)
                         (_%rest287713%_ _%$%tl287687287708%_))
                    (declare (not safe))
                    (_%$%K287685287703%_ _%rest287713%_ _%super-id287711%_)))
                '#!void)))
        (let* ((_%ctor-method287774%_
                (let ((_%$e287715%_ _%ctor-method287651%_))
                  (if _%$e287715%_
                      _%$e287715%_
                      (let _%lp287718%_ ((_%rest287720%_ _%super287649%_)
                                         (_%method287721%_ '#f))
                        (let* ((_%$%rest287722287730%_ _%rest287720%_)
                               (_%$%else287724287738%_
                                (lambda () _%method287721%_))
                               (_%$%K287726287762%_
                                (lambda (_%rest287741%_ _%super-id287742%_)
                                  (let* ((_%klass287744%_
                                          (gxc#optimizer-resolve-class
                                           (list '!class _%id287648%_)
                                           _%super-id287742%_))
                                         (_%$e287756%_
                                          (##unchecked-structure-ref
                                           _%klass287744%_
                                           '6
                                           '#f
                                           '#f)))
                                    (if _%$e287756%_
                                        (let ((_%ctor-method287759%_
                                               _%$e287756%_))
                                          (if _%method287721%_
                                              (if (eq? _%ctor-method287759%_
                                                       _%method287721%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%lp287718%_
                                                     _%rest287741%_
                                                     _%ctor-method287759%_))
                                                  (let ((__tmp292215
                                                         (list '!class
                                                               _%id287648%_)))
                                                    (declare (not safe))
                                                    (gxc#raise-compile-error
                                                     '"conflicting implicit constructor methods"
                                                     __tmp292215
                                                     _%method287721%_
                                                     _%ctor-method287759%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%lp287718%_
                                                 _%rest287741%_
                                                 _%ctor-method287759%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%lp287718%_
                                           _%rest287741%_
                                           _%method287721%_)))))))
                          (if (pair? _%$%rest287722287730%_)
                              (let ((_%$%hd287727287765%_
                                     (##car _%$%rest287722287730%_))
                                    (_%$%tl287728287767%_
                                     (##cdr _%$%rest287722287730%_)))
                                (let* ((_%super-id287770%_
                                        _%$%hd287727287765%_)
                                       (_%rest287772%_ _%$%tl287728287767%_))
                                  (declare (not safe))
                                  (_%$%K287726287762%_
                                   _%rest287772%_
                                   _%super-id287770%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else287724287738%_))))))))
               (_g292216_
                (let ((__tmp292218
                       (lambda (_%klass-id287776%_)
                         (cons _%klass-id287776%_
                               (##unchecked-structure-ref
                                (gxc#optimizer-resolve-class
                                 (list '!class _%id287648%_)
                                 _%klass-id287776%_)
                                '3
                                '#f
                                '#f))))
                      (__tmp292217
                       (lambda (_%klass-id287778%_)
                         (##unchecked-structure-ref
                          (gxc#optimizer-resolve-class
                           (list '!class _%id287648%_)
                           _%klass-id287778%_)
                          '7
                          '#f
                          '#f))))
                  (##fast-call
                   c4-linearize__%
                   '#f
                   __tmp292218
                   __tmp292217
                   eq?
                   identity
                   '()
                   _%super287649%_))))
          (begin
            #!void
            (let ((_%precedence-list287780%_ (##values-ref _g292216_ 0))
                  (_%base-struct287781%_ (##values-ref _g292216_ 1)))
              (let* ((_%precedence-list287825%_
                      (if (memq _%id287648%_ '(t object class))
                          _%precedence-list287780%_
                          (if (memq 'object::t _%precedence-list287780%_)
                              _%precedence-list287780%_
                              (if _%system?287654%_
                                  (if (memq 't::t _%precedence-list287780%_)
                                      _%precedence-list287780%_
                                      (append _%precedence-list287780%_
                                              '(t::t)))
                                  (let _%loop287787%_ ((_%tail287789%_
                                                        _%precedence-list287780%_)
                                                       (_%head287790%_ '()))
                                    (let* ((_%$%tail287791287799%_
                                            _%tail287789%_)
                                           (_%$%else287793287807%_
                                            (lambda ()
                                              (let ()
                                                (##fast-call
                                                 foldl__0
                                                 cons
                                                 '(object::t t::t)
                                                 _%head287790%_))))
                                           (_%$%K287795287813%_
                                            (lambda (_%rest287810%_
                                                     _%hd287811%_)
                                              (if (eq? _%hd287811%_ 't::t)
                                                  (let ((__tmp292219
                                                         (cons 'object::t
                                                               _%tail287789%_)))
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     __tmp292219
                                                     _%head287790%_))
                                                  (let ((__tmp292220
                                                         (cons _%hd287811%_
                                                               _%head287790%_)))
                                                    (declare (not safe))
                                                    (_%loop287787%_
                                                     _%rest287810%_
                                                     __tmp292220))))))
                                      (if (pair? _%$%tail287791287799%_)
                                          (let ((_%$%hd287796287816%_
                                                 (##car _%$%tail287791287799%_))
                                                (_%$%tl287797287818%_
                                                 (##cdr _%$%tail287791287799%_)))
                                            (let* ((_%hd287821%_
                                                    _%$%hd287796287816%_)
                                                   (_%rest287823%_
                                                    _%$%tl287797287818%_))
                                              (declare (not safe))
                                              (_%$%K287795287813%_
                                               _%rest287823%_
                                               _%hd287821%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else287793287807%_)))))))))
                     (_%fields287827%_
                      (gxc#compute-class-fields
                       (list '!class _%id287648%_)
                       _%precedence-list287825%_
                       _%slots287650%_)))
                (##unchecked-structure-set!
                 _%self287665%_
                 _%id287648%_
                 '1
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%super287649%_
                 '2
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%precedence-list287825%_
                 '3
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%slots287650%_
                 '4
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%fields287827%_
                 '5
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%ctor-method287774%_
                 '6
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%struct?287652%_
                 '7
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%final?287653%_
                 '8
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%system?287654%_
                 '9
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self287665%_
                 _%metaclass287655%_
                 '10
                 '#f
                 '#f))))))))
  (define gxc#!class:::init!__1
    (lambda (_%self287830%_
             _%id287831%_
             _%super287832%_
             _%precedence-list287833%_
             _%slots287834%_
             _%fields287835%_
             _%constructor287836%_
             _%struct?287837%_
             _%final?287838%_
             _%system?287839%_
             _%metaclass287840%_
             _%methods287841%_)
      (let ((_%self287850%_ _%self287830%_))
        (##unchecked-structure-set! _%self287850%_ _%id287831%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self287850%_ _%super287832%_ '2 '#f '#f)
        (##unchecked-structure-set!
         _%self287850%_
         _%precedence-list287833%_
         '3
         '#f
         '#f)
        (##unchecked-structure-set! _%self287850%_ _%slots287834%_ '4 '#f '#f)
        (##unchecked-structure-set! _%self287850%_ _%fields287835%_ '5 '#f '#f)
        (##unchecked-structure-set!
         _%self287850%_
         _%constructor287836%_
         '6
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self287850%_
         _%struct?287837%_
         '7
         '#f
         '#f)
        (##unchecked-structure-set! _%self287850%_ _%final?287838%_ '8 '#f '#f)
        (##unchecked-structure-set!
         _%self287850%_
         _%system?287839%_
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self287850%_
         _%metaclass287840%_
         '10
         '#f
         '#f)
        (if _%methods287841%_
            (let* ((_%$obj287863%_ _%self287850%_)
                   (_%methods287866%_
                    (let ()
                      (declare (not safe))
                      (__list->hash-table-eq _%methods287841%_)))
                   (_%$obj287873%_
                    (let ((_%val287870%_ _%$obj287863%_)) _%val287870%_))
                   (_%methods287889%_ _%methods287866%_))
              (##unchecked-structure-set!
               _%$obj287873%_
               _%methods287889%_
               '11
               '#f
               '#f))
            '#!void))))
  (define gxc#!class:::init!
    (lambda _g292221_
      (let ((_g292222_ (##length _g292221_)))
        (cond ((##fx= _g292222_ 9) (apply gxc#!class:::init!__0 _g292221_))
              ((##fx= _g292222_ 12) (apply gxc#!class:::init!__1 _g292221_))
              (else
               (##raise-wrong-number-of-arguments-exception
                gxc#!class:::init!
                _g292221_))))))
  (let ()
    (##fast-call bind-method!__% gxc#!class::t ':init! gxc#!class:::init! '#f))
  (define gxc#compute-class-fields
    (lambda (_%where287516%_ _%precedence-list287517%_ _%direct-slots287518%_)
      (let ((__tmp292224
             (lambda (_%mixin287520%_)
               (##unchecked-structure-ref
                (gxc#optimizer-resolve-class _%where287516%_ _%mixin287520%_)
                '5
                '#f
                '#f)))
            (__tmp292223
             (lambda (_%slot-list287522%_ _%slot-table287523%_)
               (cdr _%slot-list287522%_))))
        (##fast-call
         c4-compute-class-slots
         _%precedence-list287517%_
         _%direct-slots287518%_
         __tmp292224
         __tmp292223))))
  (define gxc#!class-slot->field-offset
    (lambda (_%klass287475%_ _%slot287476%_)
      (let _%lp287478%_ ((_%rest287480%_
                          (##structure-ref
                           _%klass287475%_
                           '5
                           gxc#!class::t
                           '#f))
                         (_%offset287481%_ '1))
        (let* ((_%$%rest287482287490%_ _%rest287480%_)
               (_%$%else287484287498%_
                (lambda ()
                  (let ((__tmp292226
                         (##structure-ref _%klass287475%_ '1 gxc#!type::t '#f))
                        (__tmp292225
                         (##structure-ref
                          _%klass287475%_
                          '5
                          gxc#!class::t
                          '#f)))
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"unknown class slot"
                     __tmp292226
                     __tmp292225
                     _%slot287476%_))))
               (_%$%K287486287504%_
                (lambda (_%rest287501%_ _%s287502%_)
                  (if (eq? _%s287502%_ _%slot287476%_)
                      _%offset287481%_
                      (let ((__tmp292227 (fx+ _%offset287481%_ '1)))
                        (declare (not safe))
                        (_%lp287478%_ _%rest287501%_ __tmp292227))))))
          (if (pair? _%$%rest287482287490%_)
              (let ((_%$%hd287487287507%_ (##car _%$%rest287482287490%_))
                    (_%$%tl287488287509%_ (##cdr _%$%rest287482287490%_)))
                (let* ((_%s287512%_ _%$%hd287487287507%_)
                       (_%rest287514%_ _%$%tl287488287509%_))
                  (declare (not safe))
                  (_%$%K287486287504%_ _%rest287514%_ _%s287512%_)))
              (let () (declare (not safe)) (_%$%else287484287498%_)))))))
  (define gxc#!class-slot-find-struct
    (lambda (_%klass287425%_ _%slot287426%_)
      (if (gxc#!class-struct-slot? _%klass287425%_ _%slot287426%_)
          _%klass287425%_
          (let _%lp287428%_ ((_%rest287430%_
                              (##structure-ref
                               _%klass287425%_
                               '3
                               gxc#!class::t
                               '#f)))
            (let* ((_%$%rest287431287439%_ _%rest287430%_)
                   (_%$%else287433287447%_ (lambda () '#f))
                   (_%$%K287435287463%_
                    (lambda (_%rest287450%_ _%super287451%_)
                      (let ((_%super-class287453%_
                             (gxc#optimizer-resolve-class
                              (list '!class-slot-find-struct
                                    (##structure-ref
                                     _%klass287425%_
                                     '1
                                     gxc#!type::t
                                     '#f)
                                    _%slot287426%_)
                              _%super287451%_)))
                        (if (gxc#!class-struct-slot?
                             _%super-class287453%_
                             _%slot287426%_)
                            _%super-class287453%_
                            (let ()
                              (declare (not safe))
                              (_%lp287428%_ _%rest287450%_)))))))
              (if (pair? _%$%rest287431287439%_)
                  (let ((_%$%hd287436287466%_ (##car _%$%rest287431287439%_))
                        (_%$%tl287437287468%_ (##cdr _%$%rest287431287439%_)))
                    (let* ((_%super287471%_ _%$%hd287436287466%_)
                           (_%rest287473%_ _%$%tl287437287468%_))
                      (declare (not safe))
                      (_%$%K287435287463%_ _%rest287473%_ _%super287471%_)))
                  (let () (declare (not safe)) (_%$%else287433287447%_))))))))
  (define gxc#!class-struct-slot?
    (lambda (_%klass287422%_ _%slot287423%_)
      (if (##structure-ref _%klass287422%_ '7 gxc#!class::t '#f)
          (memq _%slot287423%_
                (##structure-ref _%klass287422%_ '5 gxc#!class::t '#f))
          '#f)))
  (define gxc#!predicate:::init!
    (lambda (_%self287368%_ _%id287369%_)
      (let ((_%self287379%_ _%self287368%_))
        (##unchecked-structure-set! _%self287379%_ _%id287369%_ '1 '#f '#f)
        (let* ((_%$obj287392%_ _%self287379%_)
               (_%signature287395%_
                (let ((__obj292103
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292103
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj292103
                   '(pure predicate)
                   '2
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292103 '(t::t) '3 '#f '#f)
                  __obj292103))
               (_%$obj287402%_
                (let ((_%val287399%_ _%$obj287392%_)) _%val287399%_))
               (_%signature287418%_ _%signature287395%_))
          (##unchecked-structure-set!
           _%$obj287402%_
           _%signature287418%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     ':init!
     gxc#!predicate:::init!
     '#f))
  (define gxc#!instance-predicate:::init! gxc#!predicate:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     ':init!
     gxc#!instance-predicate:::init!
     '#f))
  (define gxc#!constructor:::init!
    (lambda (_%self287070%_ _%id287071%_)
      (let ((_%self287081%_ _%self287070%_))
        (##unchecked-structure-set! _%self287081%_ _%id287071%_ '1 '#f '#f)
        (let* ((_%$obj287094%_ _%self287081%_)
               (_%signature287097%_
                (let ((__obj292104
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292104
                   _%id287071%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292104 '(alloc) '2 '#f '#f)
                  __obj292104))
               (_%$obj287104%_
                (let ((_%val287101%_ _%$obj287094%_)) _%val287101%_))
               (_%signature287120%_ _%signature287097%_))
          (##unchecked-structure-set!
           _%$obj287104%_
           _%signature287120%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     ':init!
     gxc#!constructor:::init!
     '#f))
  (define gxc#!interface-satisfiability-predicate:::init!
    (lambda (_%self286894%_ _%id286895%_)
      (let ((_%self286905%_ _%self286894%_))
        (##unchecked-structure-set! _%self286905%_ _%id286895%_ '1 '#f '#f)
        (let* ((_%$obj286918%_ _%self286905%_)
               (_%signature286921%_
                (let ((__obj292105
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292105
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292105 '(t::t) '3 '#f '#f)
                  __obj292105))
               (_%$obj286928%_
                (let ((_%val286925%_ _%$obj286918%_)) _%val286925%_))
               (_%signature286944%_ _%signature286921%_))
          (##unchecked-structure-set!
           _%$obj286928%_
           _%signature286944%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     ':init!
     gxc#!interface-satisfiability-predicate:::init!
     '#f))
  (define gxc#!accessor:::init!
    (lambda (_%self286716%_ _%id286717%_ _%slot286718%_ _%checked?286719%_)
      (let ((_%self286729%_ _%self286716%_))
        (##unchecked-structure-set! _%self286729%_ _%id286717%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self286729%_ _%slot286718%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self286729%_
         _%checked?286719%_
         '4
         '#f
         '#f)
        (let* ((_%$obj286742%_ _%self286729%_)
               (_%signature286745%_
                (let ((__obj292106
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj292106 't::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj292106 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj292106
                   (cons _%id286717%_ '())
                   '3
                   '#f
                   '#f)
                  __obj292106))
               (_%$obj286752%_
                (let ((_%val286749%_ _%$obj286742%_)) _%val286749%_))
               (_%signature286768%_ _%signature286745%_))
          (##unchecked-structure-set!
           _%$obj286752%_
           _%signature286768%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!accessor::t
     ':init!
     gxc#!accessor:::init!
     '#f))
  (define gxc#!mutator:::init!
    (lambda (_%self286538%_ _%id286539%_ _%slot286540%_ _%checked?286541%_)
      (let ((_%self286551%_ _%self286538%_))
        (##unchecked-structure-set! _%self286551%_ _%id286539%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self286551%_ _%slot286540%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self286551%_
         _%checked?286541%_
         '4
         '#f
         '#f)
        (let* ((_%$obj286564%_ _%self286551%_)
               (_%signature286567%_
                (let ((__obj292107
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj292107 'void::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj292107 '(mut) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj292107
                   (cons _%id286539%_ (cons 't::t '()))
                   '3
                   '#f
                   '#f)
                  __obj292107))
               (_%$obj286574%_
                (let ((_%val286571%_ _%$obj286564%_)) _%val286571%_))
               (_%signature286590%_ _%signature286567%_))
          (##unchecked-structure-set!
           _%$obj286574%_
           _%signature286590%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!mutator::t
     ':init!
     gxc#!mutator:::init!
     '#f))
  (define gxc#!lambda:::init!__%
    (lambda (_%@@keywords286343%_
             _%$%signature286340286344%_
             _%self286345%_
             _%arity286346%_
             _%dispatch286347%_)
      (let* ((_%signature286349%_
              (if (eq? _%$%signature286340286344%_ absent-value)
                  '#f
                  _%$%signature286340286344%_))
             (_%self286360%_ _%self286345%_))
        (##unchecked-structure-set! _%self286360%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self286360%_ _%arity286346%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self286360%_
         _%dispatch286347%_
         '4
         '#f
         '#f)
        (let* ((_%$obj286373%_ _%self286360%_)
               (_%signature286376%_ _%signature286349%_)
               (_%$obj286383%_
                (let ((_%val286380%_ _%$obj286373%_)) _%val286380%_))
               (_%signature286399%_
                (let ((_%val286391%_ _%signature286376%_))
                  (if (or (not _%val286391%_)
                          (##structure-direct-instance-of?
                           _%val286391%_
                           'gxc#!signature::t))
                      _%val286391%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/compiler/optimize-base
                           'contract:
                           '((lambda (val) (or (not val) (!signature? val)))
                             val)
                           'value:
                           _%val286391%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj286383%_
           _%signature286399%_
           '2
           '#f
           '#f)))))
  (define gxc#!lambda:::init!__@
    (letrec ((_g292229_
              (lambda (_g292230_
                       #!optional
                       (_g292232_ '#!missing-argument)
                       #!rest
                       _g292231_)
                (if (##vector? _g292230_)
                    (let _g292233_ ((_g292235_ _g292232_) (_g292236_ #f))
                      (cond ((##not (##pair? _g292235_))
                             (##apply gxc#!lambda:::init!__%
                                      #f
                                      absent-value
                                      _g292232_))
                            ((##keyword? (##car _g292235_))
                             (let _g292234_ ((_g292235_ _g292235_)
                                             (_g292228_ absent-value))
                               (if (##pair? _g292235_)
                                   (let ((_g292237_ (##car _g292235_))
                                         (_g292238_ (##cdr _g292235_)))
                                     (cond ((##not (##pair? _g292238_))
                                            (##apply keyword-dispatch
                                                     _g292230_
                                                     _g292229_
                                                     _g292232_))
                                           ((and (##eq? _g292237_ 'signature:)
                                                 (##eq? _g292228_
                                                        absent-value))
                                            (_g292234_
                                             (##cdr _g292238_)
                                             (##car _g292238_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g292230_
                                                     _g292229_
                                                     _g292232_))))
                                   (if _g292236_
                                       (begin
                                         (##set-cdr! _g292236_ '())
                                         (##apply gxc#!lambda:::init!__%
                                                  #f
                                                  _g292228_
                                                  _g292232_))
                                       (gxc#!lambda:::init!__%
                                        #f
                                        _g292228_)))))
                            ((or (##eq? (##car _g292235_) '#!key)
                                 (##eq? (##car _g292235_) '#!rest))
                             (##apply keyword-dispatch
                                      _g292230_
                                      _g292229_
                                      _g292232_))
                            (else (_g292233_ (##cdr _g292235_) _g292235_))))
                    (##apply gxc#!lambda:::init!__%
                             _g292230_
                             (symbolic-table-ref
                              _g292230_
                              'signature:
                              absent-value)
                             (if (##eq? _g292232_ '#!missing-argument)
                                 _g292231_
                                 (##cons _g292232_ _g292231_)))))))
      _g292229_))
  (define gxc#!lambda:::init!
    (lambda _%$%args286341286413%_
      (gxc#!lambda:::init!__@ '#(signature:) _%$%args286341286413%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     ':init!
     gxc#!lambda:::init!
     '#f))
  (define gxc#!case-lambda:::init!__%
    (lambda (_%@@keywords286145%_
             _%$%signature286142286146%_
             _%self286147%_
             _%clauses286148%_)
      (let* ((_%signature286150%_
              (if (eq? _%$%signature286142286146%_ absent-value)
                  '#f
                  _%$%signature286142286146%_))
             (_%self286161%_ _%self286147%_))
        (##unchecked-structure-set! _%self286161%_ 'procedure '1 '#f '#f)
        (let* ((_%$obj286174%_ _%self286161%_)
               (_%signature286177%_ _%signature286150%_)
               (_%$obj286184%_
                (let ((_%val286181%_ _%$obj286174%_)) _%val286181%_))
               (_%signature286200%_
                (let ((_%val286192%_ _%signature286177%_))
                  (if (or (not _%val286192%_)
                          (##structure-direct-instance-of?
                           _%val286192%_
                           'gxc#!signature::t))
                      _%val286192%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/compiler/optimize-base
                           'contract:
                           '((lambda (val) (or (not val) (!signature? val)))
                             val)
                           'value:
                           _%val286192%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj286184%_
           _%signature286200%_
           '2
           '#f
           '#f))
        (##unchecked-structure-set!
         _%self286161%_
         _%clauses286148%_
         '3
         '#f
         '#f))))
  (define gxc#!case-lambda:::init!__@
    (letrec ((_g292240_
              (lambda (_g292241_
                       #!optional
                       (_g292243_ '#!missing-argument)
                       #!rest
                       _g292242_)
                (if (##vector? _g292241_)
                    (let _g292244_ ((_g292246_ _g292243_) (_g292247_ #f))
                      (cond ((##not (##pair? _g292246_))
                             (##apply gxc#!case-lambda:::init!__%
                                      #f
                                      absent-value
                                      _g292243_))
                            ((##keyword? (##car _g292246_))
                             (let _g292245_ ((_g292246_ _g292246_)
                                             (_g292239_ absent-value))
                               (if (##pair? _g292246_)
                                   (let ((_g292248_ (##car _g292246_))
                                         (_g292249_ (##cdr _g292246_)))
                                     (cond ((##not (##pair? _g292249_))
                                            (##apply keyword-dispatch
                                                     _g292241_
                                                     _g292240_
                                                     _g292243_))
                                           ((and (##eq? _g292248_ 'signature:)
                                                 (##eq? _g292239_
                                                        absent-value))
                                            (_g292245_
                                             (##cdr _g292249_)
                                             (##car _g292249_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g292241_
                                                     _g292240_
                                                     _g292243_))))
                                   (if _g292247_
                                       (begin
                                         (##set-cdr! _g292247_ '())
                                         (##apply gxc#!case-lambda:::init!__%
                                                  #f
                                                  _g292239_
                                                  _g292243_))
                                       (gxc#!case-lambda:::init!__%
                                        #f
                                        _g292239_)))))
                            ((or (##eq? (##car _g292246_) '#!key)
                                 (##eq? (##car _g292246_) '#!rest))
                             (##apply keyword-dispatch
                                      _g292241_
                                      _g292240_
                                      _g292243_))
                            (else (_g292244_ (##cdr _g292246_) _g292246_))))
                    (##apply gxc#!case-lambda:::init!__%
                             _g292241_
                             (symbolic-table-ref
                              _g292241_
                              'signature:
                              absent-value)
                             (if (##eq? _g292243_ '#!missing-argument)
                                 _g292242_
                                 (##cons _g292243_ _g292242_)))))))
      _g292240_))
  (define gxc#!case-lambda:::init!
    (lambda _%$%args286143286214%_
      (gxc#!case-lambda:::init!__@ '#(signature:) _%$%args286143286214%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!case-lambda::t
     ':init!
     gxc#!case-lambda:::init!
     '#f))
  (define gxc#!kw-lambda:::init!
    (lambda (_%self285994%_ _%tab285995%_ _%dispatch285996%_)
      (let ((_%self286006%_ _%self285994%_))
        (##unchecked-structure-set! _%self286006%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self286006%_ _%tab285995%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self286006%_
         _%dispatch285996%_
         '4
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     ':init!
     gxc#!kw-lambda:::init!
     '#f))
  (define gxc#!kw-lambda-primary:::init!
    (lambda (_%self285847%_ _%keys285848%_ _%main285849%_)
      (let ((_%self285859%_ _%self285847%_))
        (##unchecked-structure-set! _%self285859%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self285859%_ _%keys285848%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self285859%_
         _%main285849%_
         '4
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     ':init!
     gxc#!kw-lambda-primary:::init!
     '#f))
  (define gxc#!primitive-lambda:::init! gxc#!lambda:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     ':init!
     gxc#!primitive-lambda:::init!
     '#f))
  (define gxc#!primitive-case-lambda:::init! gxc#!case-lambda:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     ':init!
     gxc#!primitive-case-lambda:::init!
     '#f))
  (define gxc#!primitive-predicate:::init!
    (lambda (_%self285427%_ _%id285428%_)
      (let ((_%self285438%_ _%self285427%_))
        (##unchecked-structure-set! _%self285438%_ _%id285428%_ '1 '#f '#f)
        (let* ((_%$obj285451%_ _%self285438%_)
               (_%signature285454%_
                (let ((__obj292108
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292108
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292108 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set! __obj292108 '(t::t) '3 '#f '#f)
                  __obj292108))
               (_%$obj285461%_
                (let ((_%val285458%_ _%$obj285451%_)) _%val285458%_))
               (_%signature285477%_ _%signature285454%_))
          (##unchecked-structure-set!
           _%$obj285461%_
           _%signature285477%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     ':init!
     gxc#!primitive-predicate:::init!
     '#f))
  (define gxc#!class-method-table
    (lambda (_%klass285264%_)
      (let ((_%$e285266%_
             (##structure-ref _%klass285264%_ '11 gxc#!class::t '#f)))
        (if _%$e285266%_
            _%$e285266%_
            (let ((_%tab285270%_
                   (let () (declare (not safe)) (make-hash-table-eq))))
              (let* ((_%$obj285272%_ _%klass285264%_)
                     (_%methods285275%_ _%tab285270%_)
                     (_%$obj285282%_
                      (let ((_%val285279%_ _%$obj285272%_))
                        (if (##structure-instance-of?
                             _%val285279%_
                             'gxc#!class::t)
                            _%val285279%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 'gerbil/compiler/optimize-base
                                 'contract:
                                 '(!class? val)
                                 'value:
                                 _%val285279%_))
                              '#!void))))
                     (_%methods285300%_ _%methods285275%_))
                (##unchecked-structure-set!
                 _%$obj285282%_
                 _%methods285300%_
                 '11
                 '#f
                 '#f))
              _%tab285270%_)))))
  (define gxc#!class-lookup-method
    (lambda (_%klass285222%_ _%method285223%_)
      (let ((_%$%tab285224285226%_
             (##structure-ref _%klass285222%_ '11 gxc#!class::t '#f)))
        (if _%$%tab285224285226%_
            (let* ((_%tab285230%_ _%$%tab285224285226%_)
                   (_%h285238%_ _%tab285230%_)
                   (_%key285241%_ _%method285223%_)
                   (_%key285262%_
                    (let ((_%owner285254%_ _%h285238%_)
                          (_%candidate285256%_ _%key285241%_))
                      _%candidate285256%_)))
              (##fast-call __hash-get _%h285238%_ _%key285262%_))
            '#f))))
  (define gxc#!application-view
    (lambda (_%type285208%_ _%family285209%_)
      (letrec ((_%view285211%_
                (lambda (_%type285220%_)
                  (if (##structure-instance-of?
                       _%type285220%_
                       'gxc#!application::t)
                      (if (equal? _%family285209%_
                                  (##unchecked-structure-ref
                                   _%type285220%_
                                   '2
                                   '#f
                                   '#f))
                          _%type285220%_
                          (let ((__tmp292250
                                 (##unchecked-structure-ref
                                  _%type285220%_
                                  '3
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%view285211%_ __tmp292250)))
                      '#f))))
        (if (##structure-instance-of? _%type285208%_ 'gxc#!class::t)
            (let ((_%$e285214%_
                   (let ((__tmp292251
                          (##unchecked-structure-ref
                           _%type285208%_
                           '12
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%view285211%_ __tmp292251))))
              (if _%$e285214%_
                  _%$e285214%_
                  (let ((__tmp292253
                         (lambda (_%super285217%_)
                           (let ((__tmp292254
                                  (##unchecked-structure-ref
                                   (gxc#optimizer-resolve-class
                                    'template
                                    _%super285217%_)
                                   '12
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%view285211%_ __tmp292254))))
                        (__tmp292252
                         (##unchecked-structure-ref
                          _%type285208%_
                          '3
                          '#f
                          '#f)))
                    (##fast-call ormap__0 __tmp292253 __tmp292252))))
            (let () (declare (not safe)) (_%view285211%_ _%type285208%_))))))
  (define gxc#!type-subtype?
    (lambda (_%type-a285153%_ _%type-b285154%_)
      (if _%type-a285153%_
          (if _%type-b285154%_
              (let ((_%$e285156%_ (eq? _%type-a285153%_ _%type-b285154%_)))
                (if _%$e285156%_
                    _%$e285156%_
                    (let ((_%$e285159%_
                           (eq? (##structure-ref
                                 _%type-b285154%_
                                 '1
                                 gxc#!type::t
                                 '#f)
                                't)))
                      (if _%$e285159%_
                          _%$e285159%_
                          (let ((_%$e285167%_
                                 (if (##structure-instance-of?
                                      _%type-a285153%_
                                      'gxc#!class::t)
                                     (if (##structure-instance-of?
                                          _%type-b285154%_
                                          'gxc#!application::t)
                                         (let ((_%$%view285161285163%_
                                                (gxc#!application-view
                                                 _%type-a285153%_
                                                 (##unchecked-structure-ref
                                                  _%type-b285154%_
                                                  '2
                                                  '#f
                                                  '#f))))
                                           (if _%$%view285161285163%_
                                               (let ((_%view285165%_
                                                      _%$%view285161285163%_))
                                                 (gxc#!type-subtype?
                                                  _%view285165%_
                                                  _%type-b285154%_))
                                               '#f))
                                         '#f)
                                     '#f)))
                            (if _%$e285167%_
                                _%$e285167%_
                                (let ((_%$e285170%_
                                       (if (##structure-instance-of?
                                            _%type-a285153%_
                                            'gxc#!application::t)
                                           (if (##structure-instance-of?
                                                _%type-b285154%_
                                                'gxc#!application::t)
                                               (if (equal? (##unchecked-structure-ref
                                                            _%type-a285153%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           (##unchecked-structure-ref
                                                            _%type-b285154%_
                                                            '2
                                                            '#f
                                                            '#f))
                                                   (if (##fx= (length (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-a285153%_
                               '4
                               '#f
                               '#f))
                      (length (##unchecked-structure-ref
                               _%type-b285154%_
                               '4
                               '#f
                               '#f)))
               (let ((__tmp292256
                      (##unchecked-structure-ref _%type-a285153%_ '4 '#f '#f))
                     (__tmp292255
                      (##unchecked-structure-ref _%type-b285154%_ '4 '#f '#f)))
                 (##fast-call
                  andmap__1
                  gxc#!invariant-argument=?
                  __tmp292256
                  __tmp292255))
               '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f)
                                               (gxc#!type-subtype?
                                                (##unchecked-structure-ref
                                                 _%type-a285153%_
                                                 '3
                                                 '#f
                                                 '#f)
                                                _%type-b285154%_))
                                           '#f)))
                                  (if _%$e285170%_
                                      _%$e285170%_
                                      (let ((_%$e285176%_
                                             (if (##structure-instance-of?
                                                  _%type-a285153%_
                                                  'gxc#!values::t)
                                                 (if (##structure-instance-of?
                                                      _%type-b285154%_
                                                      'gxc#!values::t)
                                                     (let ((_%a285173%_
                                                            (##unchecked-structure-ref
                                                             _%type-a285153%_
                                                             '2
                                                             '#f
                                                             '#f))
                                                           (_%b285174%_
                                                            (##unchecked-structure-ref
                                                             _%type-b285154%_
                                                             '2
                                                             '#f
                                                             '#f)))
                                                       (if (##fx= (length _%a285173%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (length _%b285174%_))
                   (let ()
                     (##fast-call
                      andmap__1
                      gxc#!type-subtype?
                      _%a285173%_
                      _%b285174%_))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##structure-instance-of?
                                                          _%type-b285154%_
                                                          'gxc#!class::t)
                                                         (gxc#!class-subclass?
                                                          (gxc#optimizer-resolve-class
                                                           'subtype
                                                           'values::t)
                                                          _%type-b285154%_)
                                                         '#f))
                                                 '#f)))
                                        (if _%$e285176%_
                                            _%$e285176%_
                                            (let ((_%$e285183%_
                                                   (if (##structure-instance-of?
                                                        _%type-a285153%_
                                                        'gxc#!union::t)
                                                       (let ((__tmp292258
                                                              (lambda (_%$%g285178285180%_)
                                                                (gxc#!type-subtype?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g285178285180%_
                         _%type-b285154%_)))
                     (__tmp292257
                      (##unchecked-structure-ref _%type-a285153%_ '2 '#f '#f)))
                 (##fast-call andmap__0 __tmp292258 __tmp292257))
               '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$e285183%_
                                                  _%$e285183%_
                                                  (let ((_%$e285190%_
                                                         (if (##structure-instance-of?
                                                              _%type-b285154%_
                                                              'gxc#!union::t)
                                                             (let ((__tmp292260
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g285185285187%_)
                              (gxc#!type-subtype?
                               _%type-a285153%_
                               _%$%g285185285187%_)))
                           (__tmp292259
                            (##unchecked-structure-ref
                             _%type-b285154%_
                             '2
                             '#f
                             '#f)))
                       (##fast-call ormap__0 __tmp292260 __tmp292259))
                     '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e285190%_
                                                        _%$e285190%_
                                                        (let ((_%$e285193%_
                                                               (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%type-a285153%_
                            'gxc#!nullable::t)
                           (if (##structure-instance-of?
                                _%type-b285154%_
                                'gxc#!nullable::t)
                               '#f
                               (if (gxc#!type-subtype?
                                    (##unchecked-structure-ref
                                     _%type-a285153%_
                                     '2
                                     '#f
                                     '#f)
                                    _%type-b285154%_)
                                   (gxc#!type-subtype?
                                    (gxc#optimizer-resolve-class
                                     'subtype
                                     'false::t)
                                    _%type-b285154%_)
                                   '#f))
                           '#f)))
                  (if _%$e285193%_
                      _%$e285193%_
                      (let ((_%$e285199%_
                             (if (##structure-instance-of?
                                  _%type-b285154%_
                                  'gxc#!nullable::t)
                                 (let ((_%$e285196%_
                                        (eq? (##structure-ref
                                              _%type-a285153%_
                                              '1
                                              gxc#!type::t
                                              '#f)
                                             'false)))
                                   (if _%$e285196%_
                                       _%$e285196%_
                                       (gxc#!type-subtype?
                                        (if (##structure-instance-of?
                                             _%type-a285153%_
                                             'gxc#!nullable::t)
                                            (##unchecked-structure-ref
                                             _%type-a285153%_
                                             '2
                                             '#f
                                             '#f)
                                            _%type-a285153%_)
                                        (##unchecked-structure-ref
                                         _%type-b285154%_
                                         '2
                                         '#f
                                         '#f))))
                                 '#f)))
                        (if _%$e285199%_
                            _%$e285199%_
                            (let ((_%$e285202%_
                                   (if (##structure-instance-of?
                                        _%type-a285153%_
                                        'gxc#!procedure::t)
                                       (if (##structure-instance-of?
                                            _%type-b285154%_
                                            'gxc#!class::t)
                                           (eq? (##unchecked-structure-ref
                                                 _%type-b285154%_
                                                 '1
                                                 '#f
                                                 '#f)
                                                'procedure)
                                           '#f)
                                       '#f)))
                              (if _%$e285202%_
                                  _%$e285202%_
                                  (let ((_%$e285205%_
                                         (if (##structure-instance-of?
                                              _%type-a285153%_
                                              'gxc#!class::t)
                                             (if (##structure-instance-of?
                                                  _%type-b285154%_
                                                  'gxc#!class::t)
                                                 (gxc#!class-subclass?
                                                  _%type-a285153%_
                                                  _%type-b285154%_)
                                                 '#f)
                                             '#f)))
                                    (if _%$e285205%_
                                        _%$e285205%_
                                        (if (##structure-instance-of?
                                             _%type-a285153%_
                                             'gxc#!interface::t)
                                            (eq? (##structure-ref
                                                  _%type-b285154%_
                                                  '1
                                                  gxc#!type::t
                                                  '#f)
                                                 'interface-descriptor::t)
                                            '#f)))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              '#f)
          '#f)))
  (define gxc#!invariant-argument=?
    (lambda (_%a285144%_ _%b285145%_)
      (if (gxc#!type-subtype? _%a285144%_ _%b285145%_)
          (let ((_%$e285147%_ (eq? _%a285144%_ _%b285145%_)))
            (if _%$e285147%_
                _%$e285147%_
                (let ((_%$e285150%_
                       (if (##structure-instance-of?
                            _%a285144%_
                            'gxc#!application::t)
                           (##structure-instance-of?
                            _%b285145%_
                            'gxc#!application::t)
                           '#f)))
                  (if _%$e285150%_
                      _%$e285150%_
                      (gxc#!type-subtype? _%b285145%_ _%a285144%_)))))
          '#f)))
  (define gxc#!class-subclass?
    (lambda (_%klass-a285095%_ _%klass-b285096%_)
      (let ((_%$e285098%_
             (eq? (##structure-ref _%klass-a285095%_ '1 gxc#!type::t '#f)
                  (##structure-ref _%klass-b285096%_ '1 gxc#!type::t '#f))))
        (if _%$e285098%_
            _%$e285098%_
            (let ((_%klass-id-b285101%_
                   (##structure-ref _%klass-b285096%_ '1 gxc#!type::t '#f))
                  (_%precedence-list285102%_
                   (##structure-ref _%klass-a285095%_ '3 gxc#!class::t '#f)))
              (let _%loop285104%_ ((_%rest285106%_ _%precedence-list285102%_))
                (let* ((_%$%rest285107285115%_ _%rest285106%_)
                       (_%$%else285109285123%_ (lambda () '#f))
                       (_%$%K285111285132%_
                        (lambda (_%rest285126%_ _%klass-name285127%_)
                          (let ((_%$e285129%_
                                 (eq? (##unchecked-structure-ref
                                       (gxc#optimizer-resolve-class
                                        (list 'subclass?
                                              _%klass-a285095%_
                                              _%klass-b285096%_)
                                        _%klass-name285127%_)
                                       '1
                                       '#f
                                       '#f)
                                      _%klass-id-b285101%_)))
                            (if _%$e285129%_
                                _%$e285129%_
                                (let ()
                                  (declare (not safe))
                                  (_%loop285104%_ _%rest285126%_)))))))
                  (if (pair? _%$%rest285107285115%_)
                      (let ((_%$%hd285112285135%_
                             (##car _%$%rest285107285115%_))
                            (_%$%tl285113285137%_
                             (##cdr _%$%rest285107285115%_)))
                        (let* ((_%klass-name285140%_ _%$%hd285112285135%_)
                               (_%rest285142%_ _%$%tl285113285137%_))
                          (declare (not safe))
                          (_%$%K285111285132%_
                           _%rest285142%_
                           _%klass-name285140%_)))
                      (let ()
                        (declare (not safe))
                        (_%$%else285109285123%_))))))))))
  (define gxc#!class-primitive-leaf?
    (lambda (_%klass285093%_)
      (memq (##structure-ref _%klass285093%_ '1 gxc#!type::t '#f)
            '(char true
                   false
                   eof
                   void
                   null
                   fixnum
                   bignum
                   ratnum
                   cpxnum
                   stflonum
                   haflonum
                   symbol
                   keyword
                   pair
                   vector
                   string
                   values
                   u8vector
                   s8vector
                   u16vector
                   s16vector
                   u32vector
                   s32vector
                   u64vector
                   s64vector
                   f32vector
                   f64vector))))
  (define gxc#!class-struct-base
    (lambda (_%klass285044%_)
      (if (##structure-ref _%klass285044%_ '7 gxc#!class::t '#f)
          _%klass285044%_
          (let _%loop285046%_ ((_%rest285048%_
                                (##structure-ref
                                 _%klass285044%_
                                 '3
                                 gxc#!class::t
                                 '#f)))
            (let* ((_%$%rest285049285057%_ _%rest285048%_)
                   (_%$%else285051285065%_ (lambda () '#f))
                   (_%$%K285053285081%_
                    (lambda (_%rest285068%_ _%name285069%_)
                      (let ((_%super285071%_
                             (gxc#optimizer-resolve-class
                              'struct-base
                              _%name285069%_)))
                        (if (##unchecked-structure-ref
                             _%super285071%_
                             '7
                             '#f
                             '#f)
                            _%super285071%_
                            (let ()
                              (declare (not safe))
                              (_%loop285046%_ _%rest285068%_)))))))
              (if (pair? _%$%rest285049285057%_)
                  (let ((_%$%hd285054285084%_ (##car _%$%rest285049285057%_))
                        (_%$%tl285055285086%_ (##cdr _%$%rest285049285057%_)))
                    (let* ((_%name285089%_ _%$%hd285054285084%_)
                           (_%rest285091%_ _%$%tl285055285086%_))
                      (declare (not safe))
                      (_%$%K285053285081%_ _%rest285091%_ _%name285089%_)))
                  (let () (declare (not safe)) (_%$%else285051285065%_))))))))
  (define gxc#!type-disjoint?
    (lambda (_%type-a284982%_ _%type-b284983%_)
      (if (or (not _%type-a284982%_)
              (not _%type-b284983%_)
              (##structure-instance-of? _%type-a284982%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-b284983%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-a284982%_ 'gxc#!nullable::t)
              (##structure-instance-of? _%type-b284983%_ 'gxc#!nullable::t))
          '#f
          (if (##structure-instance-of? _%type-a284982%_ 'gxc#!union::t)
              (let ((__tmp292262
                     (lambda (_%$%g285001285003%_)
                       (gxc#!type-disjoint?
                        _%$%g285001285003%_
                        _%type-b284983%_)))
                    (__tmp292261
                     (##unchecked-structure-ref _%type-a284982%_ '2 '#f '#f)))
                (##fast-call andmap__0 __tmp292262 __tmp292261))
              (if (##structure-instance-of? _%type-b284983%_ 'gxc#!union::t)
                  (let ((__tmp292264
                         (lambda (_%$%g285006285008%_)
                           (gxc#!type-disjoint?
                            _%type-a284982%_
                            _%$%g285006285008%_)))
                        (__tmp292263
                         (##unchecked-structure-ref
                          _%type-b284983%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp292264 __tmp292263))
                  (if (or (gxc#!type-subtype?
                           _%type-a284982%_
                           _%type-b284983%_)
                          (gxc#!type-subtype?
                           _%type-b284983%_
                           _%type-a284982%_))
                      '#f
                      (if (##structure-instance-of?
                           _%type-a284982%_
                           'gxc#!application::t)
                          (gxc#!type-disjoint?
                           (##unchecked-structure-ref
                            _%type-a284982%_
                            '3
                            '#f
                            '#f)
                           _%type-b284983%_)
                          (if (##structure-instance-of?
                               _%type-b284983%_
                               'gxc#!application::t)
                              (gxc#!type-disjoint?
                               _%type-a284982%_
                               (##unchecked-structure-ref
                                _%type-b284983%_
                                '3
                                '#f
                                '#f))
                              (if (and (##structure-instance-of?
                                        _%type-a284982%_
                                        'gxc#!values::t)
                                       (##structure-instance-of?
                                        _%type-b284983%_
                                        'gxc#!values::t))
                                  (let ((_%a285018%_
                                         (##unchecked-structure-ref
                                          _%type-a284982%_
                                          '2
                                          '#f
                                          '#f))
                                        (_%b285019%_
                                         (##unchecked-structure-ref
                                          _%type-b284983%_
                                          '2
                                          '#f
                                          '#f)))
                                    (let ((_%$e285021%_
                                           (not (##fx= (length _%a285018%_)
                                                       (length _%b285019%_)))))
                                      (if _%$e285021%_
                                          _%$e285021%_
                                          (let ()
                                            (##fast-call
                                             ormap__1
                                             gxc#!type-disjoint?
                                             _%a285018%_
                                             _%b285019%_)))))
                                  (if (##structure-instance-of?
                                       _%type-a284982%_
                                       'gxc#!values::t)
                                      (gxc#!type-disjoint?
                                       (gxc#optimizer-resolve-class
                                        'disjoint
                                        'values::t)
                                       _%type-b284983%_)
                                      (if (##structure-instance-of?
                                           _%type-b284983%_
                                           'gxc#!values::t)
                                          (gxc#!type-disjoint?
                                           _%type-b284983%_
                                           _%type-a284982%_)
                                          (if (##structure-instance-of?
                                               _%type-a284982%_
                                               'gxc#!procedure::t)
                                              (gxc#!type-disjoint?
                                               (gxc#optimizer-resolve-class
                                                'disjoint
                                                'procedure::t)
                                               _%type-b284983%_)
                                              (if (##structure-instance-of?
                                                   _%type-b284983%_
                                                   'gxc#!procedure::t)
                                                  (gxc#!type-disjoint?
                                                   _%type-a284982%_
                                                   (gxc#optimizer-resolve-class
                                                    'disjoint
                                                    'procedure::t))
                                                  (if (and (##structure-instance-of?
                                                            _%type-a284982%_
                                                            'gxc#!class::t)
                                                           (##structure-instance-of?
                                                            _%type-b284983%_
                                                            'gxc#!class::t))
                                                      (if (or (##unchecked-structure-ref
                                                               _%type-a284982%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (##unchecked-structure-ref
                                                               _%type-b284983%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-a284982%_)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-b284983%_))
                                                          '#t
                                                          (let ((_%base-a285040%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#!class-struct-base _%type-a284982%_))
                        (_%base-b285041%_
                         (gxc#!class-struct-base _%type-b284983%_)))
                    (if _%base-a285040%_
                        (if _%base-b285041%_
                            (if (gxc#!class-subclass?
                                 _%base-a285040%_
                                 _%base-b285041%_)
                                '#f
                                (not (gxc#!class-subclass?
                                      _%base-b285041%_
                                      _%base-a285040%_)))
                            '#f)
                        '#f)))
              '#f))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#!interface-instance?
    (lambda (_%type284980%_)
      (if (##structure-instance-of? _%type284980%_ 'gxc#!class::t)
          (memq 'interface-instance::t
                (##unchecked-structure-ref _%type284980%_ '3 '#f '#f))
          '#f)))
  (define gxc#!procedure-origin
    (lambda (_%proc284971%_)
      (let ((_%proc284976%_
             (let ((_%val284973%_ _%proc284971%_))
               (if (##structure-instance-of? _%val284973%_ 'gxc#!procedure::t)
                   _%val284973%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-base.ss\"@766.11-766.15"
                        'contract:
                        '(!procedure? val)
                        'value:
                        _%val284973%_))
                     '#!void)))))
        (if (##unchecked-structure-ref _%proc284976%_ '2 '#f '#f)
            (##direct-structure-ref
             (##unchecked-structure-ref _%proc284976%_ '2 '#f '#f)
             '5
             gxc#!signature::t
             '#f)
            '#f))))
  (define gxc#optimizer-type-table
    (lambda (_%local?284969%_)
      (if _%local?284969%_
          (let () (declare (not safe)) (gxc#current-compile-local-type))
          (##structure-ref
           (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
           '1
           gxc#optimizer-info::t
           '#f))))
  (define gxc#optimizer-declare-type!__%
    (lambda (_%sym284907%_ _%type284908%_ _%local?284909%_)
      (if (##structure-instance-of? _%type284908%_ 'gxc#!type::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !type"
                   _%sym284907%_
                   _%type284908%_)))
      (let ()
        (declare (not safe))
        (gxc#verbose '"declare-type " _%sym284907%_ '" " _%type284908%_))
      (let* ((_%h284917%_ (gxc#optimizer-type-table _%local?284909%_))
             (_%key284920%_ _%sym284907%_)
             (_%value284923%_ _%type284908%_))
        (if (##structure-instance-of? _%h284917%_ 'Table::template::t)
            (let* ((_%key284945%_
                    (let ((_%owner284937%_ _%h284917%_)
                          (_%candidate284939%_ _%key284920%_))
                      ((let* ((_%obj284942%_ _%owner284937%_)
                              (__method292109
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj284942%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method292109
                             (let ()
                               (declare (not safe))
                               (__method292109 _%obj284942%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj284942%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate284939%_)))
                   (_%value284955%_
                    (let ((_%owner284947%_ _%h284917%_)
                          (_%candidate284949%_ _%value284923%_))
                      ((let* ((_%obj284952%_ _%owner284947%_)
                              (__method292110
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj284952%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method292110
                             (let ()
                               (declare (not safe))
                               (__method292110 _%obj284952%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj284952%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate284949%_))))
              (##fast-call
               __hash-put!
               _%h284917%_
               _%key284945%_
               _%value284955%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-base
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h284917%_))
              '#!void)))))
  (define gxc#optimizer-declare-type!__0
    (lambda (_%sym284960%_ _%type284961%_)
      (let ((_%local?284963%_ '#f))
        (gxc#optimizer-declare-type!__%
         _%sym284960%_
         _%type284961%_
         _%local?284963%_))))
  (define gxc#optimizer-declare-type!
    (lambda (_g292265_ _g292266_ #!optional (_g292267_ '#!missing-argument))
      (cond ((##eq? _g292267_ '#!missing-argument)
             (gxc#optimizer-declare-type!__0 _g292265_ _g292266_))
            (else
             (gxc#optimizer-declare-type!__% _g292265_ _g292266_ _g292267_)))))
  (define gxc#optimizer-declare-class!
    (lambda (_%sym284764%_ _%type284765%_)
      (if (##structure-instance-of? _%type284765%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym284764%_
                   _%type284765%_)))
      (let ((_%table284767%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp292268
               (let () (##fast-call __struct->list _%type284765%_))))
          (declare (not safe))
          (gxc#verbose '"declare-class " _%sym284764%_ '" " __tmp292268))
        (let* ((_%h284776%_
                (##structure-ref
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))
                 '5
                 gxc#optimizer-info::t
                 '#f))
               (_%key284779%_
                (##unchecked-structure-ref _%type284765%_ '1 '#f '#f))
               (_%value284782%_ _%type284765%_)
               (_%key284804%_
                (let ((_%owner284796%_ _%h284776%_)
                      (_%candidate284798%_ _%key284779%_))
                  _%candidate284798%_))
               (_%value284814%_
                (let ((_%owner284806%_ _%h284776%_)
                      (_%candidate284808%_ _%value284782%_))
                  _%candidate284808%_)))
          (##fast-call __hash-put! _%h284776%_ _%key284804%_ _%value284814%_))
        (let* ((_%h284821%_ _%table284767%_)
               (_%key284824%_ _%sym284764%_)
               (_%value284827%_ _%type284765%_)
               (_%key284849%_
                (let ((_%owner284841%_ _%h284821%_)
                      (_%candidate284843%_ _%key284824%_))
                  _%candidate284843%_))
               (_%value284859%_
                (let ((_%owner284851%_ _%h284821%_)
                      (_%candidate284853%_ _%value284827%_))
                  _%candidate284853%_)))
          (##fast-call __hash-put! _%h284821%_ _%key284849%_ _%value284859%_))
        (let* ((_%h284866%_ _%table284767%_)
               (_%key284869%_ _%type284765%_)
               (_%value284872%_ _%sym284764%_)
               (_%key284894%_
                (let ((_%owner284886%_ _%h284866%_)
                      (_%candidate284888%_ _%key284869%_))
                  _%candidate284888%_))
               (_%value284904%_
                (let ((_%owner284896%_ _%h284866%_)
                      (_%candidate284898%_ _%value284872%_))
                  _%candidate284898%_)))
          (##fast-call
           __hash-put!
           _%h284866%_
           _%key284894%_
           _%value284904%_)))))
  (define gxc#optimizer-declare-builtin-class!
    (lambda (_%sym284726%_ _%type284727%_)
      (if (##structure-instance-of? _%type284727%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym284726%_
                   _%type284727%_)))
      (let ((_%table284729%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (if (let* ((_%h284738%_ _%table284729%_)
                   (_%key284741%_ _%sym284726%_)
                   (_%key284762%_
                    (let ((_%owner284754%_ _%h284738%_)
                          (_%candidate284756%_ _%key284741%_))
                      _%candidate284756%_)))
              (##fast-call __hash-get _%h284738%_ _%key284762%_))
            '#!void
            (gxc#optimizer-declare-class! _%sym284726%_ _%type284727%_)))))
  (define gxc#optimizer-clear-type!
    (lambda (_%sym284661%_)
      (let () (declare (not safe)) (gxc#verbose '"clear-type " _%sym284661%_))
      (let* ((_%h284669%_
              (let () (declare (not safe)) (gxc#current-compile-local-type)))
             (_%key284672%_ _%sym284661%_))
        (if (##structure-instance-of? _%h284669%_ 'Table::template::t)
            (let ((_%key284693%_
                   (let ((_%owner284685%_ _%h284669%_)
                         (_%candidate284687%_ _%key284672%_))
                     ((let* ((_%obj284690%_ _%owner284685%_)
                             (__method292111
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj284690%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method292111
                            (let ()
                              (declare (not safe))
                              (__method292111 _%obj284690%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj284690%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate284687%_))))
              (##fast-call __hash-remove! _%h284669%_ _%key284693%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-base
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h284669%_))
              '#!void)))
      (let* ((_%h284700%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '1
               gxc#optimizer-info::t
               '#f))
             (_%key284703%_ _%sym284661%_)
             (_%key284724%_
              (let ((_%owner284716%_ _%h284700%_)
                    (_%candidate284718%_ _%key284703%_))
                _%candidate284718%_)))
        (##fast-call __hash-remove! _%h284700%_ _%key284724%_))))
  (define gxc#optimizer-declare-method!__%
    (lambda (_%type-t284456%_ _%method284457%_ _%sym284458%_ _%rebind?284459%_)
      (let* ((_%h284467%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key284470%_ _%sym284458%_)
             (_%value284473%_ '#t)
             (_%key284495%_
              (let ((_%owner284487%_ _%h284467%_)
                    (_%candidate284489%_ _%key284470%_))
                _%candidate284489%_))
             (_%value284505%_
              (let ((_%owner284497%_ _%h284467%_)
                    (_%candidate284499%_ _%value284473%_))
                _%candidate284499%_)))
        (##fast-call __hash-put! _%h284467%_ _%key284495%_ _%value284505%_))
      (let ((_%klass284507%_ (gxc#optimizer-lookup-class _%type-t284456%_)))
        (if _%klass284507%_
            (let* ((_%vtab284509%_ (gxc#!class-method-table _%klass284507%_))
                   (_%$e284544%_
                    (let* ((_%h284518%_ _%vtab284509%_)
                           (_%key284521%_ _%method284457%_)
                           (_%key284542%_
                            (let ((_%owner284534%_ _%h284518%_)
                                  (_%candidate284536%_ _%key284521%_))
                              _%candidate284536%_)))
                      (##fast-call __hash-get _%h284518%_ _%key284542%_))))
              (if _%$e284544%_
                  (let ((_%existing284547%_ _%$e284544%_))
                    (if _%rebind?284459%_
                        (let ()
                          (let ()
                            (declare (not safe))
                            (gxc#verbose
                             '"declare-method: rebind existing method"
                             _%type-t284456%_
                             '" "
                             _%method284457%_))
                          (let* ((_%h284558%_ _%vtab284509%_)
                                 (_%key284561%_ _%method284457%_)
                                 (_%value284564%_ _%sym284458%_)
                                 (_%key284586%_
                                  (let ((_%owner284578%_ _%h284558%_)
                                        (_%candidate284580%_ _%key284561%_))
                                    _%candidate284580%_))
                                 (_%value284596%_
                                  (let ((_%owner284588%_ _%h284558%_)
                                        (_%candidate284590%_ _%value284564%_))
                                    _%candidate284590%_)))
                            (##fast-call
                             __hash-put!
                             _%h284558%_
                             _%key284586%_
                             _%value284596%_)))
                        (if (eq? _%existing284547%_ _%sym284458%_)
                            '#!void
                            (let ((__tmp292269
                                   (list 'bind-method!
                                         _%type-t284456%_
                                         _%method284457%_
                                         _%sym284458%_)))
                              (declare (not safe))
                              (gxc#raise-compile-error
                               '"declare-method: duplicate method declaration"
                               __tmp292269
                               _%method284457%_)))))
                  (let ()
                    (let ()
                      (declare (not safe))
                      (gxc#verbose
                       '"declare-method "
                       _%type-t284456%_
                       '" "
                       _%method284457%_
                       '" => "
                       _%sym284458%_))
                    (let* ((_%h284607%_ _%vtab284509%_)
                           (_%key284610%_ _%method284457%_)
                           (_%value284613%_ _%sym284458%_)
                           (_%key284635%_
                            (let ((_%owner284627%_ _%h284607%_)
                                  (_%candidate284629%_ _%key284610%_))
                              _%candidate284629%_))
                           (_%value284645%_
                            (let ((_%owner284637%_ _%h284607%_)
                                  (_%candidate284639%_ _%value284613%_))
                              _%candidate284639%_)))
                      (##fast-call
                       __hash-put!
                       _%h284607%_
                       _%key284635%_
                       _%value284645%_)))))
            (let ()
              (declare (not safe))
              (gxc#verbose
               '"declare-method: unknown class"
               _%type-t284456%_))))))
  (define gxc#optimizer-declare-method!__0
    (lambda (_%type-t284650%_ _%method284651%_ _%sym284652%_)
      (let ((_%rebind?284654%_ '#f))
        (gxc#optimizer-declare-method!__%
         _%type-t284650%_
         _%method284651%_
         _%sym284652%_
         _%rebind?284654%_))))
  (define gxc#optimizer-declare-method!
    (lambda (_g292270_
             _g292271_
             _g292272_
             #!optional
             (_g292273_ '#!missing-argument))
      (cond ((##eq? _g292273_ '#!missing-argument)
             (gxc#optimizer-declare-method!__0 _g292270_ _g292271_ _g292272_))
            (else
             (gxc#optimizer-declare-method!__%
              _g292270_
              _g292271_
              _g292272_
              _g292273_)))))
  (define gxc#optimizer-lookup-type
    (lambda (_%sym284375%_)
      (let ((_%$e284377%_
             (let ((__tmp292274
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-path-type))))
               (##fast-call agetq__0 _%sym284375%_ __tmp292274))))
        (if _%$e284377%_
            _%$e284377%_
            (let ((_%$e284420%_
                   (let ((_%$%ht284379284381%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-local-type))))
                     (if _%$%ht284379284381%_
                         (let* ((_%ht284383%_ _%$%ht284379284381%_)
                                (_%h284394%_ _%ht284383%_)
                                (_%key284397%_ _%sym284375%_))
                           (if (##structure-instance-of?
                                _%h284394%_
                                'Table::template::t)
                               (let ((_%key284418%_
                                      (let ((_%owner284410%_ _%h284394%_)
                                            (_%candidate284412%_
                                             _%key284397%_))
                                        ((let* ((_%obj284415%_ _%owner284410%_)
                                                (__method292112
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj284415%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method292112
                                               (let ()
                                                 (declare (not safe))
                                                 (__method292112
                                                  _%obj284415%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj284415%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate284412%_))))
                                 (##fast-call
                                  __hash-get
                                  _%h284394%_
                                  _%key284418%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/compiler/optimize-base
                                    'contract:
                                    '(Table::template? h)
                                    'value:
                                    _%h284394%_))
                                 '#!void)))
                         '#f))))
              (if _%$e284420%_
                  _%$e284420%_
                  (let* ((_%h284429%_
                          (##structure-ref
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimizer-info))
                           '1
                           gxc#optimizer-info::t
                           '#f))
                         (_%key284432%_ _%sym284375%_)
                         (_%key284453%_
                          (let ((_%owner284445%_ _%h284429%_)
                                (_%candidate284447%_ _%key284432%_))
                            _%candidate284447%_)))
                    (##fast-call __hash-get _%h284429%_ _%key284453%_))))))))
  (define gxc#optimizer-resolve-type
    (lambda (_%sym284368%_)
      (let ((_%$%type284369284371%_ (gxc#optimizer-lookup-type _%sym284368%_)))
        (if _%$%type284369284371%_
            (let ((_%type284373%_ _%$%type284369284371%_))
              (if (##structure-instance-of? _%type284373%_ 'gxc#!alias::t)
                  (gxc#optimizer-resolve-type
                   (##unchecked-structure-ref _%type284373%_ '1 '#f '#f))
                  _%type284373%_))
            '#f))))
  (define gxc#optimizer-lookup-class
    (lambda (_%sym284331%_)
      (let* ((_%table284333%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%h284342%_ _%table284333%_)
             (_%key284345%_ _%sym284331%_)
             (_%key284366%_
              (let ((_%owner284358%_ _%h284342%_)
                    (_%candidate284360%_ _%key284345%_))
                _%candidate284360%_)))
        (##fast-call __hash-get _%h284342%_ _%key284366%_))))
  (define gxc#optimizer-resolve-class
    (lambda (_%where284316%_ _%sym284317%_)
      (let ((_%$e284320%_ (gxc#optimizer-lookup-class _%sym284317%_)))
        (if _%$e284320%_
            (let ((_%val284327%_ _%$e284320%_))
              (if (##structure-instance-of? _%val284327%_ 'gxc#!class::t)
                  _%val284327%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/compiler/optimize-base
                       'contract:
                       '(!class? val)
                       'value:
                       _%val284327%_))
                    '#!void)))
            (let ()
              (let ()
                (declare (not safe))
                (gxc#raise-compile-error
                 '"unknown class"
                 _%where284316%_
                 _%sym284317%_))
              '#!void)))))
  (define gxc#proof-arm::t
    (let ((__tmp292276 (list))
          (__tmp292275
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#proof-arm::t
       'proof-arm
       __tmp292276
       '(arity atoms)
       __tmp292275
       '#f)))
  (define gxc#proof-arm?
    (let () (##fast-call __make-class-predicate gxc#proof-arm::t)))
  (define gxc#make-proof-arm
    (lambda _%$args284313%_
      (##apply make-instance gxc#proof-arm::t _%$args284313%_)))
  (define gxc#proof-arm-arity
    (let () (##fast-call __make-class-slot-accessor gxc#proof-arm::t 'arity)))
  (define gxc#proof-arm-atoms
    (let () (##fast-call __make-class-slot-accessor gxc#proof-arm::t 'atoms)))
  (define gxc#proof-arm-arity-set!
    (let () (##fast-call __make-class-slot-mutator gxc#proof-arm::t 'arity)))
  (define gxc#proof-arm-atoms-set!
    (let () (##fast-call __make-class-slot-mutator gxc#proof-arm::t 'atoms)))
  (define gxc#&proof-arm-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#proof-arm::t
       'arity)))
  (define gxc#&proof-arm-atoms
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#proof-arm::t
       'atoms)))
  (define gxc#&proof-arm-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#proof-arm::t
       'arity)))
  (define gxc#&proof-arm-atoms-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#proof-arm::t
       'atoms)))
  (define gxc#proof-arm-accepts?
    (lambda (_%arm284308%_ _%n284309%_)
      (let ((_%arity284311%_
             (##direct-structure-ref _%arm284308%_ '1 gxc#proof-arm::t '#f)))
        (if (fixnum? _%arity284311%_)
            (fx= _%n284309%_ _%arity284311%_)
            (fx>= _%n284309%_ (car _%arity284311%_))))))
  (define gxc#nominal-predicate-class
    (lambda (_%name284298%_)
      (let ((_%$%type284299284301%_
             (gxc#optimizer-resolve-type _%name284298%_)))
        (if _%$%type284299284301%_
            (let ((_%type284303%_ _%$%type284299284301%_))
              (if (or (##structure-instance-of?
                       _%type284303%_
                       'gxc#!predicate::t)
                      (##structure-instance-of?
                       _%type284303%_
                       'gxc#!primitive-predicate::t))
                  (gxc#optimizer-lookup-class
                   (##structure-ref _%type284303%_ '1 gxc#!type::t '#f))
                  '#f))
            '#f))))
  (define gxc#narrower-known-type
    (lambda (_%known284289%_ _%learned284290%_)
      (if (or (not _%learned284290%_)
              (##structure-instance-of? _%known284289%_ 'gxc#!parameter::t)
              (and _%known284289%_
                   (gxc#!type-subtype? _%known284289%_ _%learned284290%_)))
          _%known284289%_
          _%learned284290%_)))
  (define gxc#predicate-domain-types
    (lambda (_%name284004%_ _%arity284005%_)
      (letrec* ((_%info284007%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))))
        (let ((_%$e284011%_
               (if (= _%arity284005%_ '1)
                   (gxc#nominal-predicate-class _%name284004%_)
                   '#f)))
          (if _%$e284011%_
              (let ((_%klass284014%_ _%$e284011%_))
                (cons (cons '0 _%klass284014%_) '()))
              (let ((_%$e284059%_
                     (let ((_%$%arms284015284049%_
                            (let* ((_%h284023%_
                                    (##structure-ref
                                     _%info284007%_
                                     '10
                                     gxc#optimizer-info::t
                                     '#f))
                                   (_%key284026%_ _%name284004%_)
                                   (_%key284047%_
                                    (let ((_%owner284039%_ _%h284023%_)
                                          (_%candidate284041%_ _%key284026%_))
                                      _%candidate284041%_)))
                              (##fast-call
                               __hash-get
                               _%h284023%_
                               _%key284047%_))))
                       (if _%$%arms284015284049%_
                           (let* ((_%arms284052%_ _%$%arms284015284049%_)
                                  (__tmp292277
                                   (lambda (_%$%g284054284056%_)
                                     (gxc#proof-arm-accepts?
                                      _%$%g284054284056%_
                                      _%arity284005%_))))
                             (##fast-call find __tmp292277 _%arms284052%_))
                           '#f))))
                (if _%$e284059%_
                    (let ((_%arm284062%_ _%$e284059%_))
                      (let ((__tmp292279
                             (lambda (_%atom284064%_)
                               (let* ((_%$%atom284065284079%_ _%atom284064%_)
                                      (_%$%else284067284087%_ (lambda () '#f))
                                      (_%$%K284069284098%_
                                       (lambda (_%index284090%_ _%pred284091%_)
                                         (let ((_%$%klass284092284094%_
                                                (gxc#nominal-predicate-class
                                                 _%pred284091%_)))
                                           (if _%$%klass284092284094%_
                                               (let ((_%klass284096%_
                                                      _%$%klass284092284094%_))
                                                 (cons _%index284090%_
                                                       _%klass284096%_))
                                               '#f)))))
                                 (if (pair? _%$%atom284065284079%_)
                                     (let ((_%$%hd284070284101%_
                                            (##car _%$%atom284065284079%_))
                                           (_%$%tl284071284103%_
                                            (##cdr _%$%atom284065284079%_)))
                                       (let ((_%pred284106%_
                                              _%$%hd284070284101%_))
                                         (if (pair? _%$%tl284071284103%_)
                                             (let ((_%$%hd284072284108%_
                                                    (##car _%$%tl284071284103%_))
                                                   (_%$%tl284073284110%_
                                                    (##cdr _%$%tl284071284103%_)))
                                               (if (pair? _%$%hd284072284108%_)
                                                   (let ((_%$%hd284074284113%_
                                                          (##car _%$%hd284072284108%_))
                                                         (_%$%tl284075284115%_
                                                          (##cdr _%$%hd284072284108%_)))
                                                     (if (##eq? _%$%hd284074284113%_
                                                                'arg)
                                                         (if (pair? _%$%tl284075284115%_)
                                                             (let ((_%$%hd284076284118%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl284075284115%_))
                           (_%$%tl284077284120%_ (##cdr _%$%tl284075284115%_)))
                       (let ((_%index284123%_ _%$%hd284076284118%_))
                         (if (null? _%$%tl284077284120%_)
                             (if (null? _%$%tl284073284110%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K284069284098%_
                                    _%index284123%_
                                    _%pred284106%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else284067284087%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else284067284087%_)))))
                     (let () (declare (not safe)) (_%$%else284067284087%_)))
                 (let () (declare (not safe)) (_%$%else284067284087%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else284067284087%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else284067284087%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else284067284087%_))))))
                            (__tmp292278
                             (let ((_%$e284125%_
                                    (##direct-structure-ref
                                     _%arm284062%_
                                     '2
                                     gxc#proof-arm::t
                                     '#f)))
                               (if _%$e284125%_ _%$e284125%_ '()))))
                        (##fast-call filter-map__0 __tmp292279 __tmp292278)))
                    (let ((_%$e284283%_
                           (if (= _%arity284005%_ '1)
                               (let ((__tmp292281
                                      (lambda (_%rule284128%_)
                                        (let* ((_%$%rule284129284159%_
                                                _%rule284128%_)
                                               (_%$%else284132284167%_
                                                (lambda () '#f)))
                                          (let ((_%$%K284145284210%_
                                                 (lambda (_%klass284207%_
                                                          _%p284208%_)
                                                   (if (eq? _%p284208%_
                                                            _%name284004%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name284004%_
                                                        _%klass284207%_)
                                                       '#f)))
                                                (_%$%K284134284174%_
                                                 (lambda (_%term284171%_
                                                          _%p284172%_)
                                                   (if (eq? _%p284172%_
                                                            _%name284004%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name284004%_
                                                        _%term284171%_)
                                                       '#f))))
                                            (if (pair? _%$%rule284129284159%_)
                                                (let ((_%$%tl284147284213%_
                                                       (##cdr _%$%rule284129284159%_)))
                                                  (if (pair? _%$%tl284147284213%_)
                                                      (let ((_%$%tl284149284218%_
                                                             (##cdr _%$%tl284147284213%_))
                                                            (_%$%hd284148284216%_
                                                             (##car _%$%tl284147284213%_)))
                                                        (if (pair? _%$%hd284148284216%_)
                                                            (let ((_%$%tl284153284223%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%hd284148284216%_))
                          (_%$%hd284152284221%_ (##car _%$%hd284148284216%_)))
                      (if (##eq? _%$%hd284152284221%_ 'predicate-domain)
                          (if (pair? _%$%tl284153284223%_)
                              (let ((_%$%tl284155284228%_
                                     (##cdr _%$%tl284153284223%_))
                                    (_%$%hd284154284226%_
                                     (##car _%$%tl284153284223%_)))
                                (if (pair? _%$%tl284155284228%_)
                                    (let ((_%$%tl284157284235%_
                                           (##cdr _%$%tl284155284228%_))
                                          (_%$%hd284156284233%_
                                           (##car _%$%tl284155284228%_)))
                                      (if (null? _%$%tl284157284235%_)
                                          (if (pair? _%$%tl284149284218%_)
                                              (let ((_%$%tl284151284242%_
                                                     (##cdr _%$%tl284149284218%_))
                                                    (_%$%hd284150284240%_
                                                     (##car _%$%tl284149284218%_)))
                                                (if (null? _%$%hd284150284240%_)
                                                    (if (null? _%$%tl284151284242%_)
                                                        (let ((_%p284231%_
                                                               _%$%hd284154284226%_)
                                                              (_%klass284238%_
                                                               _%$%hd284156284233%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K284145284210%_
                                                             _%klass284238%_
                                                             _%p284231%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else284132284167%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else284132284167%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else284132284167%_)))
                                          (if (pair? _%$%tl284149284218%_)
                                              (let ((_%$%tl284140284201%_
                                                     (##cdr _%$%tl284149284218%_))
                                                    (_%$%hd284139284199%_
                                                     (##car _%$%tl284149284218%_)))
                                                (if (null? _%$%hd284139284199%_)
                                                    (if (null? _%$%tl284140284201%_)
                                                        (let ((_%p284195%_
                                                               _%$%hd284154284226%_)
                                                              (_%term284197%_
                                                               _%$%tl284155284228%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K284134284174%_
                                                             _%term284197%_
                                                             _%p284195%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else284132284167%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else284132284167%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else284132284167%_)))))
                                    (if (pair? _%$%tl284149284218%_)
                                        (let ((_%$%tl284140284201%_
                                               (##cdr _%$%tl284149284218%_))
                                              (_%$%hd284139284199%_
                                               (##car _%$%tl284149284218%_)))
                                          (if (null? _%$%hd284139284199%_)
                                              (if (null? _%$%tl284140284201%_)
                                                  (let ((_%p284195%_
                                                         _%$%hd284154284226%_)
                                                        (_%term284197%_
                                                         _%$%tl284155284228%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K284134284174%_
                                                       _%term284197%_
                                                       _%p284195%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else284132284167%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else284132284167%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else284132284167%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else284132284167%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else284132284167%_))))
                    (let () (declare (not safe)) (_%$%else284132284167%_))))
              (let () (declare (not safe)) (_%$%else284132284167%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else284132284167%_)))))))
                                     (__tmp292280
                                      (let* ((_%h284253%_
                                              (##structure-ref
                                               _%info284007%_
                                               '9
                                               gxc#optimizer-info::t
                                               '#f))
                                             (_%key284256%_ 'predicate-domain)
                                             (_%default284259%_ '())
                                             (_%key284281%_
                                              (let ((_%owner284273%_
                                                     _%h284253%_)
                                                    (_%candidate284275%_
                                                     _%key284256%_))
                                                _%candidate284275%_)))
                                        (##fast-call
                                         __hash-ref__case1
                                         _%h284253%_
                                         _%key284281%_
                                         _%default284259%_))))
                                 (##fast-call
                                  ormap__0
                                  __tmp292281
                                  __tmp292280))
                               '#f)))
                      (if _%$e284283%_
                          (let ((_%klass284286%_ _%$e284283%_))
                            (cons (cons '0 _%klass284286%_) '()))
                          '())))))))))
  (define gxc#unary-predicate-domain
    (lambda (_%name283999%_)
      (let ((__tmp292283
             (lambda (_%entry284001%_ _%type284002%_)
               (gxc#narrower-known-type _%type284002%_ (cdr _%entry284001%_))))
            (__tmp292282 (gxc#predicate-domain-types _%name283999%_ '1)))
        (##fast-call foldl__0 __tmp292283 '#f __tmp292282))))
  (define gxc#optimizer-lookup-class-name
    (lambda (_%klass283965%_)
      (let* ((_%h283973%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%key283976%_ _%klass283965%_)
             (_%key283997%_
              (let ((_%owner283989%_ _%h283973%_)
                    (_%candidate283991%_ _%key283976%_))
                _%candidate283991%_)))
        (##fast-call __hash-get _%h283973%_ _%key283997%_))))
  (define gxc#admit-type-operation-rules!
    (lambda (_%name283681%_ _%meta283682%_)
      (letrec* ((_%info283684%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info)))
                (_%family283687%_
                 (if (pair? _%name283681%_)
                     (##last _%name283681%_)
                     _%name283681%_)))
        (if (let* ((_%h283694%_
                    (##structure-ref
                     _%info283684%_
                     '12
                     gxc#optimizer-info::t
                     '#f))
                   (_%key283697%_ _%family283687%_)
                   (_%key283718%_
                    (let ((_%owner283710%_ _%h283694%_)
                          (_%candidate283712%_ _%key283697%_))
                      _%candidate283712%_)))
              (##fast-call __hash-get _%h283694%_ _%key283718%_))
            '#!void
            (let ((_%$%project283719283721%_
                   (let ()
                     (##fast-call
                      method-ref
                      _%meta283682%_
                      ':type-operation-rules))))
              (if _%$%project283719283721%_
                  (let ((_%project283723%_ _%$%project283719283721%_))
                    (for-each
                     (lambda (_%rule283725%_)
                       (let* ((_%$%rule283726283745%_ _%rule283725%_)
                              (_%$%E283728283748%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%rule283726283745%_
                                          '([_
                                             relation
                                             arity
                                             'component
                                             family
                                             receiver
                                             field
                                             .
                                             value])))
                                 '#!void))
                              (_%$%K283729283872%_
                               (lambda (_%value283751%_
                                        _%field283752%_
                                        _%receiver283753%_
                                        _%family283754%_
                                        _%arity283755%_
                                        _%relation283756%_)
                                 (let ((_%op283758%_
                                        (let ((__tmp292284
                                               (car _%rule283725%_)))
                                          (##fast-call
                                           gxc#identifier-symbol
                                           __tmp292284)))
                                       (_%table283759%_
                                        (##structure-ref
                                         _%info283684%_
                                         '13
                                         gxc#optimizer-info::t
                                         '#f)))
                                   (let* ((_%h283773%_ _%table283759%_)
                                          (_%key283776%_ _%op283758%_)
                                          (_%value283819%_
                                           (cons (cons _%arity283755%_
                                                       (cons _%family283754%_
                                                             (cons _%receiver283753%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%field283752%_ _%value283751%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%h283789%_
                                                         _%table283759%_)
                                                        (_%key283792%_
                                                         _%op283758%_)
                                                        (_%default283795%_ '())
                                                        (_%key283817%_
                                                         (let ((_%owner283809%_
                                                                _%h283789%_)
                                                               (_%candidate283811%_
                                                                _%key283792%_))
                                                           _%candidate283811%_)))
                                                   (##fast-call
                                                    __hash-ref__case1
                                                    _%h283789%_
                                                    _%key283817%_
                                                    _%default283795%_))))
                                          (_%key283838%_
                                           (let ((_%owner283830%_ _%h283773%_)
                                                 (_%candidate283832%_
                                                  _%key283776%_))
                                             _%candidate283832%_))
                                          (_%value283848%_
                                           (let ((_%owner283840%_ _%h283773%_)
                                                 (_%candidate283842%_
                                                  _%value283819%_))
                                             _%candidate283842%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h283773%_
                                      _%key283838%_
                                      _%value283848%_))
                                   (let* ((_%rules283850%_
                                           (##structure-ref
                                            _%info283684%_
                                            '9
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%name283853%_ _%op283758%_)
                                          (_%head283856%_
                                           (cons _%op283758%_
                                                 (cdr _%rule283725%_)))
                                          (_%premises283859%_ '())
                                          (_%rules283863%_ _%rules283850%_))
                                     (##fast-call
                                      gxc#__inference-add-rule!
                                      _%rules283863%_
                                      _%name283853%_
                                      _%head283856%_
                                      _%premises283859%_))))))
                         (if (pair? _%$%rule283726283745%_)
                             (let ((_%$%tl283731283875%_
                                    (##cdr _%$%rule283726283745%_)))
                               (if (pair? _%$%tl283731283875%_)
                                   (let ((_%$%hd283732283878%_
                                          (##car _%$%tl283731283875%_))
                                         (_%$%tl283733283880%_
                                          (##cdr _%$%tl283731283875%_)))
                                     (let ((_%relation283883%_
                                            _%$%hd283732283878%_))
                                       (if (pair? _%$%tl283733283880%_)
                                           (let ((_%$%hd283734283885%_
                                                  (##car _%$%tl283733283880%_))
                                                 (_%$%tl283735283887%_
                                                  (##cdr _%$%tl283733283880%_)))
                                             (let ((_%arity283890%_
                                                    _%$%hd283734283885%_))
                                               (if (pair? _%$%tl283735283887%_)
                                                   (let ((_%$%hd283736283892%_
                                                          (##car _%$%tl283735283887%_))
                                                         (_%$%tl283737283894%_
                                                          (##cdr _%$%tl283735283887%_)))
                                                     (if (##eq? _%$%hd283736283892%_
                                                                'component)
                                                         (if (pair? _%$%tl283737283894%_)
                                                             (let ((_%$%hd283738283897%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl283737283894%_))
                           (_%$%tl283739283899%_ (##cdr _%$%tl283737283894%_)))
                       (let ((_%family283902%_ _%$%hd283738283897%_))
                         (if (pair? _%$%tl283739283899%_)
                             (let ((_%$%hd283740283904%_
                                    (##car _%$%tl283739283899%_))
                                   (_%$%tl283741283906%_
                                    (##cdr _%$%tl283739283899%_)))
                               (let ((_%receiver283909%_ _%$%hd283740283904%_))
                                 (if (pair? _%$%tl283741283906%_)
                                     (let ((_%$%hd283742283911%_
                                            (##car _%$%tl283741283906%_))
                                           (_%$%tl283743283913%_
                                            (##cdr _%$%tl283741283906%_)))
                                       (let* ((_%field283916%_
                                               _%$%hd283742283911%_)
                                              (_%value283918%_
                                               _%$%tl283743283913%_))
                                         (declare (not safe))
                                         (_%$%K283729283872%_
                                          _%value283918%_
                                          _%field283916%_
                                          _%receiver283909%_
                                          _%family283902%_
                                          _%arity283890%_
                                          _%relation283883%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E283728283748%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E283728283748%_)))))
                     (let () (declare (not safe)) (_%$%E283728283748%_)))
                 (let () (declare (not safe)) (_%$%E283728283748%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E283728283748%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E283728283748%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E283728283748%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%E283728283748%_)))))
                     (let ()
                       (declare (not safe))
                       (_%project283723%_ _%meta283682%_)))
                    (let* ((_%h283925%_
                            (##structure-ref
                             _%info283684%_
                             '12
                             gxc#optimizer-info::t
                             '#f))
                           (_%key283928%_ _%family283687%_)
                           (_%value283931%_ '#t)
                           (_%key283953%_
                            (let ((_%owner283945%_ _%h283925%_)
                                  (_%candidate283947%_ _%key283928%_))
                              _%candidate283947%_))
                           (_%value283963%_
                            (let ((_%owner283955%_ _%h283925%_)
                                  (_%candidate283957%_ _%value283931%_))
                              _%candidate283957%_)))
                      (##fast-call
                       __hash-put!
                       _%h283925%_
                       _%key283953%_
                       _%value283963%_)))
                  '#f))))))
  (define gxc#optimizer-admit-type
    (lambda (_%where282955%_ _%meta282956%_)
      (letrec ((_%super-descriptor282958%_
                (lambda (_%id283677%_)
                  (let ((_%super283679%_
                         (let ()
                           (##fast-call
                            gxc#compile-syntax-local-value
                            _%id283677%_
                            false))))
                    (if _%super283679%_
                        (gxc#optimizer-lookup-class-name
                         (gxc#optimizer-admit-type
                          _%where282955%_
                          _%super283679%_))
                        (let ()
                          (##fast-call gxc#identifier-symbol _%id283677%_))))))
               (_%intern-class282959%_
                (lambda (_%id283600%_ _%descriptor283601%_ _%make283602%_)
                  (let ((_%name283604%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%descriptor283601%_)))
                        (_%info283605%_
                         (let ()
                           (declare (not safe))
                           (gxc#current-compile-optimizer-info))))
                    (let ((_%klass283649%_
                           (let ((_%$e283607%_
                                  (gxc#optimizer-lookup-class _%name283604%_)))
                             (if _%$e283607%_
                                 _%$e283607%_
                                 (let ((_%klass283647%_
                                        (let ((_%$e283644%_
                                               (let* ((_%h283618%_
                                                       (##structure-ref
                                                        _%info283605%_
                                                        '5
                                                        gxc#optimizer-info::t
                                                        '#f))
                                                      (_%key283621%_
                                                       _%id283600%_)
                                                      (_%key283642%_
                                                       (let ((_%owner283634%_
                                                              _%h283618%_)
                                                             (_%candidate283636%_
                                                              _%key283621%_))
                                                         _%candidate283636%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h283618%_
                                                  _%key283642%_))))
                                          (if _%$e283644%_
                                              _%$e283644%_
                                              (_%make283602%_)))))
                                   (gxc#optimizer-declare-class!
                                    _%name283604%_
                                    _%klass283647%_)
                                   _%klass283647%_)))))
                      (let ((_%$%_283650283652%_
                             (not (##structure-ref
                                   _%klass283649%_
                                   '12
                                   gxc#!class::t
                                   '#f))))
                        (if _%$%_283650283652%_
                            (let* ((_%_283654%_ _%$%_283650283652%_)
                                   (_%$%binding283655283657%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%descriptor283601%_))))
                              (if _%$%binding283655283657%_
                                  (let* ((_%binding283663%_
                                          _%$%binding283655283657%_)
                                         (_%$%properties283665283667%_
                                          (##unchecked-structure-ref
                                           _%binding283663%_
                                           '4
                                           '#f
                                           '#f)))
                                    (if _%$%properties283665283667%_
                                        (let* ((_%properties283669%_
                                                _%$%properties283665283667%_)
                                               (_%$%application283670283672%_
                                                (let ()
                                                  (##fast-call
                                                   pgetq__0
                                                   'template-type:
                                                   _%properties283669%_))))
                                          (if _%$%application283670283672%_
                                              (let ((_%application283674%_
                                                     _%$%application283670283672%_))
                                                (##structure-set!
                                                 _%klass283649%_
                                                 (gxc#optimizer-admit-type
                                                  _%where282955%_
                                                  _%application283674%_)
                                                 '12
                                                 gxc#!class::t
                                                 '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      _%klass283649%_)))))
        (let* ((_%$%g282960283065%_
                (let ((__method292114
                       (let ()
                         (##fast-call method-ref _%meta282956%_ ':type))))
                  (if __method292114
                      (let ()
                        (declare (not safe))
                        (__method292114 _%meta282956%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method" _%meta282956%_ ':type))
                        '#!void))))
               (_%$%E282973283069%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%g282960283065%_
                           '(['application name runtime . args])
                           '(['rigid])
                           '(['forall parameters signature])
                           '(['class
                              id
                              descriptor
                              supers
                              slots
                              constructor
                              struct?
                              final?
                              system?
                              metaclass])
                           '(['interface id wrapper descriptor base methods])
                           '([(and kind
                                   (? (cut memq <> '(union nullable values))))
                              .
                              members])
                           '(['predicate klass])
                           '(['instance-predicate klass])
                           '(['interface-satisfiability-predicate klass])
                           '(['accessor klass slot checked?])
                           '(['mutator klass slot checked? contract?])
                           '(decl)))
                  '#!void)))
          (let ((_%$%K283057283576%_
                 (lambda (_%args283568%_ _%runtime283569%_ _%name283570%_)
                   (gxc#admit-type-operation-rules!
                    _%name283570%_
                    _%meta282956%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where282955%_
                    (cons 'application
                          (cons _%name283570%_
                                (cons (gxc#optimizer-meta-type-expression
                                       _%where282955%_
                                       _%runtime283569%_)
                                      (map (lambda (_%$%g283571283573%_)
                                             (gxc#optimizer-meta-type-expression
                                              _%where282955%_
                                              _%$%g283571283573%_))
                                           _%args283568%_)))))))
                (_%$%K283054283557%_
                 (lambda ()
                   (let* ((_%parameters283466%_
                           (##structure-ref
                            (let ()
                              (declare (not safe))
                              (gxc#current-compile-optimizer-info))
                            '6
                            gxc#optimizer-info::t
                            '#f))
                          (_%$e283505%_
                           (let* ((_%h283479%_ _%parameters283466%_)
                                  (_%key283482%_ _%meta282956%_)
                                  (_%key283503%_
                                   (let ((_%owner283495%_ _%h283479%_)
                                         (_%candidate283497%_ _%key283482%_))
                                     _%candidate283497%_)))
                             (##fast-call
                              __hash-get
                              _%h283479%_
                              _%key283503%_))))
                     (if _%$e283505%_
                         _%$e283505%_
                         (let ((_%type283508%_
                                (##structure
                                 gxc#!parameter::t
                                 (##gensym 'parameter))))
                           (let* ((_%h283517%_ _%parameters283466%_)
                                  (_%key283520%_ _%meta282956%_)
                                  (_%value283523%_ _%type283508%_)
                                  (_%key283545%_
                                   (let ((_%owner283537%_ _%h283517%_)
                                         (_%candidate283539%_ _%key283520%_))
                                     _%candidate283539%_))
                                  (_%value283555%_
                                   (let ((_%owner283547%_ _%h283517%_)
                                         (_%candidate283549%_ _%value283523%_))
                                     _%candidate283549%_)))
                             (##fast-call
                              __hash-put!
                              _%h283517%_
                              _%key283545%_
                              _%value283555%_))
                           _%type283508%_)))))
                (_%$%K283047283439%_
                 (lambda (_%signature283436%_ _%parameters283437%_)
                   (gxc#read-quantified-type
                    _%where282955%_
                    (gxc#quantified-signature-expression
                     _%where282955%_
                     _%parameters283437%_
                     _%signature283436%_
                     '()))))
                (_%$%K283026283361%_
                 (lambda (_%metaclass283350%_
                          _%system?283351%_
                          _%final?283352%_
                          _%struct?283353%_
                          _%constructor283354%_
                          _%slots283355%_
                          _%supers283356%_
                          _%descriptor283357%_
                          _%id283358%_)
                   (let ((__tmp292285
                          (lambda ()
                            (let ((__obj292115
                                   (##structure
                                    gxc#!class::t
                                    '#f
                                    '#f
                                    '#f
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
                              (gxc#!class:::init!__0
                               __obj292115
                               _%id283358%_
                               (map _%super-descriptor282958%_
                                    _%supers283356%_)
                               _%slots283355%_
                               _%constructor283354%_
                               _%struct?283353%_
                               _%final?283352%_
                               _%system?283351%_
                               (if _%metaclass283350%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%metaclass283350%_))
                                   '#f))
                              __obj292115))))
                     (declare (not safe))
                     (_%intern-class282959%_
                      _%id283358%_
                      _%descriptor283357%_
                      __tmp292285))))
                (_%$%K283013283303%_
                 (lambda (_%methods283280%_
                          _%base283281%_
                          _%descriptor283282%_
                          _%wrapper283283%_
                          _%id283284%_)
                   (let ((_%name283286%_
                          (let ()
                            (##fast-call
                             gxc#identifier-symbol
                             _%descriptor283282%_))))
                     (if (##structure-instance-of?
                          (gxc#optimizer-lookup-type _%name283286%_)
                          'gxc#!interface::t)
                         '#!void
                         (gxc#optimizer-declare-type!__0
                          _%name283286%_
                          (##structure
                           gxc#!interface::t
                           (let ()
                             (##fast-call
                              gxc#identifier-symbol
                              _%wrapper283283%_))
                           _%methods283280%_)))
                     (let ((_%klass283289%_
                            (let ((__tmp292286
                                   (lambda ()
                                     (let ((__obj292116
                                            (##structure
                                             gxc#!class::t
                                             '#f
                                             '#f
                                             '#f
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
                                       (gxc#!class:::init!__0
                                        __obj292116
                                        _%id283284%_
                                        (cons (let ()
                                                (##fast-call
                                                 gxc#identifier-symbol
                                                 _%base283281%_))
                                              '())
                                        _%methods283280%_
                                        '#f
                                        '#t
                                        '#t
                                        '#f
                                        '#f)
                                       __obj292116))))
                              (declare (not safe))
                              (_%intern-class282959%_
                               _%id283284%_
                               _%wrapper283283%_
                               __tmp292286))))
                       (let ((_%binding283291%_
                              (let ()
                                (##fast-call
                                 gxc#compile-resolve-identifier
                                 _%descriptor283282%_))))
                         (if (and (##structure-instance-of?
                                   _%binding283291%_
                                   'gx#module-binding::t)
                                  (not (##unchecked-structure-ref
                                        _%binding283291%_
                                        '7
                                        '#f
                                        '#f)))
                             (##structure-set!
                              _%klass283289%_
                              _%name283286%_
                              '13
                              gxc#!class::t
                              '#f)
                             '#!void))
                       _%klass283289%_))))
                (_%$%K283010283260%_
                 (lambda (_%members283253%_ _%kind283254%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where282955%_
                    (cons _%kind283254%_
                          (map (lambda (_%$%g283255283257%_)
                                 (gxc#optimizer-meta-type-expression
                                  _%where282955%_
                                  _%$%g283255283257%_))
                               _%members283253%_)))))
                (_%$%K283005283234%_
                 (lambda (_%klass283232%_)
                   (let ((__obj292117 (##structure gxc#!predicate::t '#f '#f)))
                     (gxc#!predicate:::init!
                      __obj292117
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where282955%_
                        _%klass283232%_)))
                     __obj292117)))
                (_%$%K283000283213%_
                 (lambda (_%klass283211%_)
                   (let ((__obj292118
                          (##structure gxc#!instance-predicate::t '#f '#f)))
                     (gxc#!instance-predicate:::init!
                      __obj292118
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where282955%_
                        _%klass283211%_)))
                     __obj292118)))
                (_%$%K282995283192%_
                 (lambda (_%klass283190%_)
                   (let ((__obj292119
                          (##structure
                           gxc#!interface-satisfiability-predicate::t
                           '#f
                           '#f)))
                     (gxc#!interface-satisfiability-predicate:::init!
                      __obj292119
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where282955%_
                        _%klass283190%_)))
                     __obj292119)))
                (_%$%K282986283157%_
                 (lambda (_%checked?283131%_ _%slot283132%_ _%klass283133%_)
                   (let ((_%accessor283135%_
                          (let ((__obj292120
                                 (##structure
                                  gxc#!accessor::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gxc#!accessor:::init!
                             __obj292120
                             (gxc#optimizer-lookup-class-name
                              (gxc#optimizer-admit-type
                               _%where282955%_
                               _%klass283133%_))
                             _%slot283132%_
                             _%checked?283131%_)
                            __obj292120)))
                     (let ((_%$%results283145283147%_
                            (let ()
                              (##fast-call
                               method-ref
                               _%meta282956%_
                               ':declared-results))))
                       (if _%$%results283145283147%_
                           (let* ((_%results283149%_ _%$%results283145283147%_)
                                  (_%$%types283150283152%_
                                   (let ()
                                     (declare (not safe))
                                     (_%results283149%_ _%meta282956%_))))
                             (if _%$%types283150283152%_
                                 (let ((_%types283154%_
                                        _%$%types283150283152%_))
                                   (##direct-structure-set!
                                    (##unchecked-structure-ref
                                     _%accessor283135%_
                                     '2
                                     '#f
                                     '#f)
                                    (gxc#optimizer-meta-type-expression
                                     _%where282955%_
                                     (car _%types283154%_))
                                    '1
                                    gxc#!signature::t
                                    '#f))
                                 '#f))
                           '#f))
                     _%accessor283135%_)))
                (_%$%K282975283091%_
                 (lambda (_%contract?283084%_
                          _%checked?283085%_
                          _%slot283086%_
                          _%klass283087%_)
                   (let ((_%name283089%_
                          (gxc#optimizer-lookup-class-name
                           (gxc#optimizer-admit-type
                            _%where282955%_
                            _%klass283087%_))))
                     (if _%contract?283084%_
                         (let ((__obj292123
                                (##structure
                                 gxc#!lambda::t
                                 '#f
                                 '#f
                                 '#f
                                 '#f
                                 '#f
                                 '#f)))
                           (gxc#!lambda:::init!__%
                            '#f
                            (let ((__obj292122
                                   (##structure
                                    gxc#!signature::t
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f)))
                              (##unchecked-structure-set!
                               __obj292122
                               'void::t
                               '1
                               '#f
                               '#f)
                              (##unchecked-structure-set!
                               __obj292122
                               (cons _%name283089%_ (cons 't::t '()))
                               '3
                               '#f
                               '#f)
                              __obj292122)
                            __obj292123
                            '2
                            '#f)
                           __obj292123)
                         (let ((__obj292121
                                (##structure gxc#!mutator::t '#f '#f '#f '#f)))
                           (gxc#!mutator:::init!
                            __obj292121
                            _%name283089%_
                            _%slot283086%_
                            _%checked?283085%_)
                           __obj292121)))))
                (_%$%K282974283075%_
                 (lambda (_%decl283073%_)
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Unsupported type declaration"
                      _%where282955%_
                      _%decl283073%_)))))
            (if (pair? _%$%g282960283065%_)
                (let ((_%$%tl283059283581%_ (##cdr _%$%g282960283065%_))
                      (_%$%hd283058283579%_ (##car _%$%g282960283065%_)))
                  (if (##eq? _%$%hd283058283579%_ 'application)
                      (if (pair? _%$%tl283059283581%_)
                          (let ((_%$%tl283061283586%_
                                 (##cdr _%$%tl283059283581%_))
                                (_%$%hd283060283584%_
                                 (##car _%$%tl283059283581%_)))
                            (if (pair? _%$%tl283061283586%_)
                                (let ((_%$%tl283063283593%_
                                       (##cdr _%$%tl283061283586%_))
                                      (_%$%hd283062283591%_
                                       (##car _%$%tl283061283586%_)))
                                  (let ((_%name283589%_ _%$%hd283060283584%_)
                                        (_%runtime283596%_
                                         _%$%hd283062283591%_)
                                        (_%args283598%_ _%$%tl283063283593%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K283057283576%_
                                       _%args283598%_
                                       _%runtime283596%_
                                       _%name283589%_))))
                                (if (memq _%$%hd283058283579%_
                                          '(union nullable values))
                                    (let ((_%kind283268%_ _%$%hd283058283579%_)
                                          (_%members283274%_
                                           _%$%tl283059283581%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K283010283260%_
                                         _%members283274%_
                                         _%kind283268%_)))
                                    (let ((_%decl283078%_ _%$%g282960283065%_))
                                      (declare (not safe))
                                      (_%$%K282974283075%_ _%decl283078%_)))))
                          (if (memq _%$%hd283058283579%_
                                    '(union nullable values))
                              (let ((_%kind283268%_ _%$%hd283058283579%_)
                                    (_%members283274%_ _%$%tl283059283581%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K283010283260%_
                                   _%members283274%_
                                   _%kind283268%_)))
                              (let ((_%decl283078%_ _%$%g282960283065%_))
                                (declare (not safe))
                                (_%$%K282974283075%_ _%decl283078%_))))
                      (if (##eq? _%$%hd283058283579%_ 'rigid)
                          (if (null? _%$%tl283059283581%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K283054283557%_))
                              (if (memq _%$%hd283058283579%_
                                        '(union nullable values))
                                  (let ((_%kind283268%_ _%$%hd283058283579%_)
                                        (_%members283274%_
                                         _%$%tl283059283581%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K283010283260%_
                                       _%members283274%_
                                       _%kind283268%_)))
                                  (let ((_%decl283078%_ _%$%g282960283065%_))
                                    (declare (not safe))
                                    (_%$%K282974283075%_ _%decl283078%_))))
                          (if (##eq? _%$%hd283058283579%_ 'forall)
                              (if (pair? _%$%tl283059283581%_)
                                  (let ((_%$%tl283051283449%_
                                         (##cdr _%$%tl283059283581%_))
                                        (_%$%hd283050283447%_
                                         (##car _%$%tl283059283581%_)))
                                    (if (pair? _%$%tl283051283449%_)
                                        (let ((_%$%tl283053283456%_
                                               (##cdr _%$%tl283051283449%_))
                                              (_%$%hd283052283454%_
                                               (##car _%$%tl283051283449%_)))
                                          (if (null? _%$%tl283053283456%_)
                                              (let ((_%parameters283452%_
                                                     _%$%hd283050283447%_)
                                                    (_%signature283459%_
                                                     _%$%hd283052283454%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K283047283439%_
                                                   _%signature283459%_
                                                   _%parameters283452%_)))
                                              (if (memq _%$%hd283058283579%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind283268%_
                                                         _%$%hd283058283579%_)
                                                        (_%members283274%_
                                                         _%$%tl283059283581%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K283010283260%_
                                                       _%members283274%_
                                                       _%kind283268%_)))
                                                  (let ((_%decl283078%_
                                                         _%$%g282960283065%_))
                                                    (declare (not safe))
                                                    (_%$%K282974283075%_
                                                     _%decl283078%_)))))
                                        (if (memq _%$%hd283058283579%_
                                                  '(union nullable values))
                                            (let ((_%kind283268%_
                                                   _%$%hd283058283579%_)
                                                  (_%members283274%_
                                                   _%$%tl283059283581%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K283010283260%_
                                                 _%members283274%_
                                                 _%kind283268%_)))
                                            (let ((_%decl283078%_
                                                   _%$%g282960283065%_))
                                              (declare (not safe))
                                              (_%$%K282974283075%_
                                               _%decl283078%_)))))
                                  (if (memq _%$%hd283058283579%_
                                            '(union nullable values))
                                      (let ((_%kind283268%_
                                             _%$%hd283058283579%_)
                                            (_%members283274%_
                                             _%$%tl283059283581%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K283010283260%_
                                           _%members283274%_
                                           _%kind283268%_)))
                                      (let ((_%decl283078%_
                                             _%$%g282960283065%_))
                                        (declare (not safe))
                                        (_%$%K282974283075%_ _%decl283078%_))))
                              (if (##eq? _%$%hd283058283579%_ 'class)
                                  (if (pair? _%$%tl283059283581%_)
                                      (let ((_%$%tl283030283371%_
                                             (##cdr _%$%tl283059283581%_))
                                            (_%$%hd283029283369%_
                                             (##car _%$%tl283059283581%_)))
                                        (if (pair? _%$%tl283030283371%_)
                                            (let ((_%$%tl283032283378%_
                                                   (##cdr _%$%tl283030283371%_))
                                                  (_%$%hd283031283376%_
                                                   (##car _%$%tl283030283371%_)))
                                              (if (pair? _%$%tl283032283378%_)
                                                  (let ((_%$%tl283034283385%_
                                                         (##cdr _%$%tl283032283378%_))
                                                        (_%$%hd283033283383%_
                                                         (##car _%$%tl283032283378%_)))
                                                    (if (pair? _%$%tl283034283385%_)
                                                        (let ((_%$%tl283036283392%_
                                                               (##cdr _%$%tl283034283385%_))
                                                              (_%$%hd283035283390%_
                                                               (##car _%$%tl283034283385%_)))
                                                          (if (pair? _%$%tl283036283392%_)
                                                              (let ((_%$%tl283038283399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl283036283392%_))
                            (_%$%hd283037283397%_
                             (##car _%$%tl283036283392%_)))
                        (if (pair? _%$%tl283038283399%_)
                            (let ((_%$%tl283040283406%_
                                   (##cdr _%$%tl283038283399%_))
                                  (_%$%hd283039283404%_
                                   (##car _%$%tl283038283399%_)))
                              (if (pair? _%$%tl283040283406%_)
                                  (let ((_%$%tl283042283413%_
                                         (##cdr _%$%tl283040283406%_))
                                        (_%$%hd283041283411%_
                                         (##car _%$%tl283040283406%_)))
                                    (if (pair? _%$%tl283042283413%_)
                                        (let ((_%$%tl283044283420%_
                                               (##cdr _%$%tl283042283413%_))
                                              (_%$%hd283043283418%_
                                               (##car _%$%tl283042283413%_)))
                                          (if (pair? _%$%tl283044283420%_)
                                              (let ((_%$%tl283046283427%_
                                                     (##cdr _%$%tl283044283420%_))
                                                    (_%$%hd283045283425%_
                                                     (##car _%$%tl283044283420%_)))
                                                (if (null? _%$%tl283046283427%_)
                                                    (let ((_%id283374%_
                                                           _%$%hd283029283369%_)
                                                          (_%descriptor283381%_
                                                           _%$%hd283031283376%_)
                                                          (_%supers283388%_
                                                           _%$%hd283033283383%_)
                                                          (_%slots283395%_
                                                           _%$%hd283035283390%_)
                                                          (_%constructor283402%_
                                                           _%$%hd283037283397%_)
                                                          (_%struct?283409%_
                                                           _%$%hd283039283404%_)
                                                          (_%final?283416%_
                                                           _%$%hd283041283411%_)
                                                          (_%system?283423%_
                                                           _%$%hd283043283418%_)
                                                          (_%metaclass283430%_
                                                           _%$%hd283045283425%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K283026283361%_
                                                         _%metaclass283430%_
                                                         _%system?283423%_
                                                         _%final?283416%_
                                                         _%struct?283409%_
                                                         _%constructor283402%_
                                                         _%slots283395%_
                                                         _%supers283388%_
                                                         _%descriptor283381%_
                                                         _%id283374%_)))
                                                    (if (memq _%$%hd283058283579%_
                                                              '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              values))
                (let ((_%kind283268%_ _%$%hd283058283579%_)
                      (_%members283274%_ _%$%tl283059283581%_))
                  (let ()
                    (declare (not safe))
                    (_%$%K283010283260%_ _%members283274%_ _%kind283268%_)))
                (let ((_%decl283078%_ _%$%g282960283065%_))
                  (declare (not safe))
                  (_%$%K282974283075%_ _%decl283078%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (memq _%$%hd283058283579%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind283268%_
                                                         _%$%hd283058283579%_)
                                                        (_%members283274%_
                                                         _%$%tl283059283581%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K283010283260%_
                                                       _%members283274%_
                                                       _%kind283268%_)))
                                                  (let ((_%decl283078%_
                                                         _%$%g282960283065%_))
                                                    (declare (not safe))
                                                    (_%$%K282974283075%_
                                                     _%decl283078%_)))))
                                        (if (memq _%$%hd283058283579%_
                                                  '(union nullable values))
                                            (let ((_%kind283268%_
                                                   _%$%hd283058283579%_)
                                                  (_%members283274%_
                                                   _%$%tl283059283581%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K283010283260%_
                                                 _%members283274%_
                                                 _%kind283268%_)))
                                            (let ((_%decl283078%_
                                                   _%$%g282960283065%_))
                                              (declare (not safe))
                                              (_%$%K282974283075%_
                                               _%decl283078%_)))))
                                  (if (memq _%$%hd283058283579%_
                                            '(union nullable values))
                                      (let ((_%kind283268%_
                                             _%$%hd283058283579%_)
                                            (_%members283274%_
                                             _%$%tl283059283581%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K283010283260%_
                                           _%members283274%_
                                           _%kind283268%_)))
                                      (let ((_%decl283078%_
                                             _%$%g282960283065%_))
                                        (declare (not safe))
                                        (_%$%K282974283075%_
                                         _%decl283078%_)))))
                            (if (memq _%$%hd283058283579%_
                                      '(union nullable values))
                                (let ((_%kind283268%_ _%$%hd283058283579%_)
                                      (_%members283274%_ _%$%tl283059283581%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K283010283260%_
                                     _%members283274%_
                                     _%kind283268%_)))
                                (let ((_%decl283078%_ _%$%g282960283065%_))
                                  (declare (not safe))
                                  (_%$%K282974283075%_ _%decl283078%_)))))
                      (if (memq _%$%hd283058283579%_ '(union nullable values))
                          (let ((_%kind283268%_ _%$%hd283058283579%_)
                                (_%members283274%_ _%$%tl283059283581%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K283010283260%_
                               _%members283274%_
                               _%kind283268%_)))
                          (let ((_%decl283078%_ _%$%g282960283065%_))
                            (declare (not safe))
                            (_%$%K282974283075%_ _%decl283078%_)))))
                (if (memq _%$%hd283058283579%_ '(union nullable values))
                    (let ((_%kind283268%_ _%$%hd283058283579%_)
                          (_%members283274%_ _%$%tl283059283581%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K283010283260%_
                         _%members283274%_
                         _%kind283268%_)))
                    (let ((_%decl283078%_ _%$%g282960283065%_))
                      (declare (not safe))
                      (_%$%K282974283075%_ _%decl283078%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd283058283579%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%kind283268%_ _%$%hd283058283579%_)
                    (_%members283274%_ _%$%tl283059283581%_))
                (let ()
                  (declare (not safe))
                  (_%$%K283010283260%_ _%members283274%_ _%kind283268%_)))
              (let ((_%decl283078%_ _%$%g282960283065%_))
                (declare (not safe))
                (_%$%K282974283075%_ _%decl283078%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (memq _%$%hd283058283579%_
                                                      '(union nullable values))
                                                (let ((_%kind283268%_
                                                       _%$%hd283058283579%_)
                                                      (_%members283274%_
                                                       _%$%tl283059283581%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K283010283260%_
                                                     _%members283274%_
                                                     _%kind283268%_)))
                                                (let ((_%decl283078%_
                                                       _%$%g282960283065%_))
                                                  (declare (not safe))
                                                  (_%$%K282974283075%_
                                                   _%decl283078%_)))))
                                      (if (memq _%$%hd283058283579%_
                                                '(union nullable values))
                                          (let ((_%kind283268%_
                                                 _%$%hd283058283579%_)
                                                (_%members283274%_
                                                 _%$%tl283059283581%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K283010283260%_
                                               _%members283274%_
                                               _%kind283268%_)))
                                          (let ((_%decl283078%_
                                                 _%$%g282960283065%_))
                                            (declare (not safe))
                                            (_%$%K282974283075%_
                                             _%decl283078%_))))
                                  (if (##eq? _%$%hd283058283579%_ 'interface)
                                      (if (pair? _%$%tl283059283581%_)
                                          (let ((_%$%tl283017283313%_
                                                 (##cdr _%$%tl283059283581%_))
                                                (_%$%hd283016283311%_
                                                 (##car _%$%tl283059283581%_)))
                                            (if (pair? _%$%tl283017283313%_)
                                                (let ((_%$%tl283019283320%_
                                                       (##cdr _%$%tl283017283313%_))
                                                      (_%$%hd283018283318%_
                                                       (##car _%$%tl283017283313%_)))
                                                  (if (pair? _%$%tl283019283320%_)
                                                      (let ((_%$%tl283021283327%_
                                                             (##cdr _%$%tl283019283320%_))
                                                            (_%$%hd283020283325%_
                                                             (##car _%$%tl283019283320%_)))
                                                        (if (pair? _%$%tl283021283327%_)
                                                            (let ((_%$%tl283023283334%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl283021283327%_))
                          (_%$%hd283022283332%_ (##car _%$%tl283021283327%_)))
                      (if (pair? _%$%tl283023283334%_)
                          (let ((_%$%tl283025283341%_
                                 (##cdr _%$%tl283023283334%_))
                                (_%$%hd283024283339%_
                                 (##car _%$%tl283023283334%_)))
                            (if (null? _%$%tl283025283341%_)
                                (let ((_%id283316%_ _%$%hd283016283311%_)
                                      (_%wrapper283323%_ _%$%hd283018283318%_)
                                      (_%descriptor283330%_
                                       _%$%hd283020283325%_)
                                      (_%base283337%_ _%$%hd283022283332%_)
                                      (_%methods283344%_ _%$%hd283024283339%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K283013283303%_
                                     _%methods283344%_
                                     _%base283337%_
                                     _%descriptor283330%_
                                     _%wrapper283323%_
                                     _%id283316%_)))
                                (if (memq _%$%hd283058283579%_
                                          '(union nullable values))
                                    (let ((_%kind283268%_ _%$%hd283058283579%_)
                                          (_%members283274%_
                                           _%$%tl283059283581%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K283010283260%_
                                         _%members283274%_
                                         _%kind283268%_)))
                                    (let ((_%decl283078%_ _%$%g282960283065%_))
                                      (declare (not safe))
                                      (_%$%K282974283075%_ _%decl283078%_)))))
                          (if (memq _%$%hd283058283579%_
                                    '(union nullable values))
                              (let ((_%kind283268%_ _%$%hd283058283579%_)
                                    (_%members283274%_ _%$%tl283059283581%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K283010283260%_
                                   _%members283274%_
                                   _%kind283268%_)))
                              (let ((_%decl283078%_ _%$%g282960283065%_))
                                (declare (not safe))
                                (_%$%K282974283075%_ _%decl283078%_)))))
                    (if (memq _%$%hd283058283579%_ '(union nullable values))
                        (let ((_%kind283268%_ _%$%hd283058283579%_)
                              (_%members283274%_ _%$%tl283059283581%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K283010283260%_
                             _%members283274%_
                             _%kind283268%_)))
                        (let ((_%decl283078%_ _%$%g282960283065%_))
                          (declare (not safe))
                          (_%$%K282974283075%_ _%decl283078%_)))))
              (if (memq _%$%hd283058283579%_ '(union nullable values))
                  (let ((_%kind283268%_ _%$%hd283058283579%_)
                        (_%members283274%_ _%$%tl283059283581%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K283010283260%_ _%members283274%_ _%kind283268%_)))
                  (let ((_%decl283078%_ _%$%g282960283065%_))
                    (declare (not safe))
                    (_%$%K282974283075%_ _%decl283078%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (memq _%$%hd283058283579%_
                                                          '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          values))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%kind283268%_
                                                           _%$%hd283058283579%_)
                                                          (_%members283274%_
                                                           _%$%tl283059283581%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K283010283260%_
                                                         _%members283274%_
                                                         _%kind283268%_)))
                                                    (let ((_%decl283078%_
                                                           _%$%g282960283065%_))
                                                      (declare (not safe))
                                                      (_%$%K282974283075%_
                                                       _%decl283078%_)))))
                                          (if (memq _%$%hd283058283579%_
                                                    '(union nullable values))
                                              (let ((_%kind283268%_
                                                     _%$%hd283058283579%_)
                                                    (_%members283274%_
                                                     _%$%tl283059283581%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K283010283260%_
                                                   _%members283274%_
                                                   _%kind283268%_)))
                                              (let ((_%decl283078%_
                                                     _%$%g282960283065%_))
                                                (declare (not safe))
                                                (_%$%K282974283075%_
                                                 _%decl283078%_))))
                                      (if (memq _%$%hd283058283579%_
                                                '(union nullable values))
                                          (let ((_%kind283268%_
                                                 _%$%hd283058283579%_)
                                                (_%members283274%_
                                                 _%$%tl283059283581%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K283010283260%_
                                               _%members283274%_
                                               _%kind283268%_)))
                                          (if (##eq? _%$%hd283058283579%_
                                                     'predicate)
                                              (if (pair? _%$%tl283059283581%_)
                                                  (let ((_%$%tl283009283244%_
                                                         (##cdr _%$%tl283059283581%_))
                                                        (_%$%hd283008283242%_
                                                         (##car _%$%tl283059283581%_)))
                                                    (if (null? _%$%tl283009283244%_)
                                                        (let ((_%klass283247%_
                                                               _%$%hd283008283242%_))
                                                          (declare (not safe))
                                                          (_%$%K283005283234%_
                                                           _%klass283247%_))
                                                        (let ((_%decl283078%_
                                                               _%$%g282960283065%_))
                                                          (declare (not safe))
                                                          (_%$%K282974283075%_
                                                           _%decl283078%_))))
                                                  (let ((_%decl283078%_
                                                         _%$%g282960283065%_))
                                                    (declare (not safe))
                                                    (_%$%K282974283075%_
                                                     _%decl283078%_)))
                                              (if (##eq? _%$%hd283058283579%_
                                                         'instance-predicate)
                                                  (if (pair? _%$%tl283059283581%_)
                                                      (let ((_%$%tl283004283223%_
                                                             (##cdr _%$%tl283059283581%_))
                                                            (_%$%hd283003283221%_
                                                             (##car _%$%tl283059283581%_)))
                                                        (if (null? _%$%tl283004283223%_)
                                                            (let ((_%klass283226%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd283003283221%_))
                      (declare (not safe))
                      (_%$%K283000283213%_ _%klass283226%_))
                    (let ((_%decl283078%_ _%$%g282960283065%_))
                      (declare (not safe))
                      (_%$%K282974283075%_ _%decl283078%_))))
              (let ((_%decl283078%_ _%$%g282960283065%_))
                (declare (not safe))
                (_%$%K282974283075%_ _%decl283078%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##eq? _%$%hd283058283579%_
                                                             'interface-satisfiability-predicate)
                                                      (if (pair? _%$%tl283059283581%_)
                                                          (let ((_%$%tl282999283202%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl283059283581%_))
                        (_%$%hd282998283200%_ (##car _%$%tl283059283581%_)))
                    (if (null? _%$%tl282999283202%_)
                        (let ((_%klass283205%_ _%$%hd282998283200%_))
                          (declare (not safe))
                          (_%$%K282995283192%_ _%klass283205%_))
                        (let ((_%decl283078%_ _%$%g282960283065%_))
                          (declare (not safe))
                          (_%$%K282974283075%_ _%decl283078%_))))
                  (let ((_%decl283078%_ _%$%g282960283065%_))
                    (declare (not safe))
                    (_%$%K282974283075%_ _%decl283078%_)))
              (if (##eq? _%$%hd283058283579%_ 'accessor)
                  (if (pair? _%$%tl283059283581%_)
                      (let ((_%$%tl282990283167%_ (##cdr _%$%tl283059283581%_))
                            (_%$%hd282989283165%_
                             (##car _%$%tl283059283581%_)))
                        (if (pair? _%$%tl282990283167%_)
                            (let ((_%$%tl282992283174%_
                                   (##cdr _%$%tl282990283167%_))
                                  (_%$%hd282991283172%_
                                   (##car _%$%tl282990283167%_)))
                              (if (pair? _%$%tl282992283174%_)
                                  (let ((_%$%tl282994283181%_
                                         (##cdr _%$%tl282992283174%_))
                                        (_%$%hd282993283179%_
                                         (##car _%$%tl282992283174%_)))
                                    (if (null? _%$%tl282994283181%_)
                                        (let ((_%klass283170%_
                                               _%$%hd282989283165%_)
                                              (_%slot283177%_
                                               _%$%hd282991283172%_)
                                              (_%checked?283184%_
                                               _%$%hd282993283179%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K282986283157%_
                                             _%checked?283184%_
                                             _%slot283177%_
                                             _%klass283170%_)))
                                        (let ((_%decl283078%_
                                               _%$%g282960283065%_))
                                          (declare (not safe))
                                          (_%$%K282974283075%_
                                           _%decl283078%_))))
                                  (let ((_%decl283078%_ _%$%g282960283065%_))
                                    (declare (not safe))
                                    (_%$%K282974283075%_ _%decl283078%_))))
                            (let ((_%decl283078%_ _%$%g282960283065%_))
                              (declare (not safe))
                              (_%$%K282974283075%_ _%decl283078%_))))
                      (let ((_%decl283078%_ _%$%g282960283065%_))
                        (declare (not safe))
                        (_%$%K282974283075%_ _%decl283078%_)))
                  (if (##eq? _%$%hd283058283579%_ 'mutator)
                      (if (pair? _%$%tl283059283581%_)
                          (let ((_%$%tl282979283101%_
                                 (##cdr _%$%tl283059283581%_))
                                (_%$%hd282978283099%_
                                 (##car _%$%tl283059283581%_)))
                            (if (pair? _%$%tl282979283101%_)
                                (let ((_%$%tl282981283108%_
                                       (##cdr _%$%tl282979283101%_))
                                      (_%$%hd282980283106%_
                                       (##car _%$%tl282979283101%_)))
                                  (if (pair? _%$%tl282981283108%_)
                                      (let ((_%$%tl282983283115%_
                                             (##cdr _%$%tl282981283108%_))
                                            (_%$%hd282982283113%_
                                             (##car _%$%tl282981283108%_)))
                                        (if (pair? _%$%tl282983283115%_)
                                            (let ((_%$%tl282985283122%_
                                                   (##cdr _%$%tl282983283115%_))
                                                  (_%$%hd282984283120%_
                                                   (##car _%$%tl282983283115%_)))
                                              (if (null? _%$%tl282985283122%_)
                                                  (let ((_%klass283104%_
                                                         _%$%hd282978283099%_)
                                                        (_%slot283111%_
                                                         _%$%hd282980283106%_)
                                                        (_%checked?283118%_
                                                         _%$%hd282982283113%_)
                                                        (_%contract?283125%_
                                                         _%$%hd282984283120%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K282975283091%_
                                                       _%contract?283125%_
                                                       _%checked?283118%_
                                                       _%slot283111%_
                                                       _%klass283104%_)))
                                                  (let ((_%decl283078%_
                                                         _%$%g282960283065%_))
                                                    (declare (not safe))
                                                    (_%$%K282974283075%_
                                                     _%decl283078%_))))
                                            (let ((_%decl283078%_
                                                   _%$%g282960283065%_))
                                              (declare (not safe))
                                              (_%$%K282974283075%_
                                               _%decl283078%_))))
                                      (let ((_%decl283078%_
                                             _%$%g282960283065%_))
                                        (declare (not safe))
                                        (_%$%K282974283075%_ _%decl283078%_))))
                                (let ((_%decl283078%_ _%$%g282960283065%_))
                                  (declare (not safe))
                                  (_%$%K282974283075%_ _%decl283078%_))))
                          (let ((_%decl283078%_ _%$%g282960283065%_))
                            (declare (not safe))
                            (_%$%K282974283075%_ _%decl283078%_)))
                      (let ((_%decl283078%_ _%$%g282960283065%_))
                        (declare (not safe))
                        (_%$%K282974283075%_ _%decl283078%_))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (let ((_%decl283078%_ _%$%g282960283065%_))
                  (declare (not safe))
                  (_%$%K282974283075%_ _%decl283078%_))))))))
  (define gxc#application-type
    (lambda (_%name282951%_ _%runtime282952%_ _%args282953%_)
      (if (and (pair? _%name282951%_)
               (eq? (##car _%name282951%_) 'flatten)
               (##structure-instance-of?
                (car _%args282953%_)
                'gxc#!application::t)
               (equal? _%name282951%_
                       (##structure-ref
                        (car _%args282953%_)
                        '2
                        gxc#!application::t
                        '#f)))
          (car _%args282953%_)
          (##structure
           gxc#!application::t
           'application
           _%name282951%_
           _%runtime282952%_
           _%args282953%_))))
  (define gxc#optimizer-resolve-type-expression
    (lambda (_%where282646%_ _%expr282647%_)
      (let* ((_%$%expr282648282702%_ _%expr282647%_)
             (_%$%else282661282710%_
              (lambda ()
                (gxc#optimizer-resolve-class _%where282646%_ _%expr282647%_))))
        (let ((_%$%K282694282927%_
               (lambda (_%args282919%_ _%runtime282920%_ _%name282921%_)
                 (gxc#application-type
                  _%name282921%_
                  (gxc#optimizer-resolve-type-expression
                   _%where282646%_
                   _%runtime282920%_)
                  (map (lambda (_%$%g282922282924%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where282646%_
                          _%$%g282922282924%_))
                       _%args282919%_))))
              (_%$%K282691282910%_
               (lambda ()
                 (gxc#read-quantified-type _%where282646%_ _%expr282647%_)))
              (_%$%K282690282902%_ (lambda () _%expr282647%_))
              (_%$%K282689282894%_ (lambda () _%expr282647%_))
              (_%$%K282686282875%_
               (lambda (_%arms282825%_ _%tag282826%_)
                 (let* ((_%id282828%_ 'procedure)
                        (_%signature282831%_ '#f)
                        (_%arms282838%_
                         (map (lambda (_%$%g282833282835%_)
                                (let ((_g292124_ gxc#make-!fn-arm)
                                      (_g292125_ _%$%g282833282835%_))
                                  (if (list? _g292125_)
                                      (##apply _g292124_ _g292125_)
                                      (apply _g292124_ _g292125_))))
                              _%arms282825%_))
                        (_%verified?282841%_ (eq? _%tag282826%_ 'verified-fn))
                        (_%signature282853%_ _%signature282831%_))
                   (gxc#__make-!fn
                    _%id282828%_
                    _%signature282853%_
                    _%arms282838%_
                    _%verified?282841%_))))
              (_%$%K282683282813%_
               (lambda ()
                 (let ((__obj292126 (##structure gxc#!abort::t '#f)))
                   (gxc#!abort:::init! __obj292126)
                   __obj292126)))
              (_%$%K282680282800%_ (lambda () gxc#unspecified-result))
              (_%$%K282675282784%_ (lambda () '#f))
              (_%$%K282672282769%_
               (lambda (_%components282763%_)
                 (gxc#values-type
                  (map (lambda (_%$%g282764282766%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where282646%_
                          _%$%g282764282766%_))
                       _%components282763%_))))
              (_%$%K282669282749%_
               (lambda (_%members282743%_)
                 (gxc#union-type
                  (map (lambda (_%$%g282744282746%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where282646%_
                          _%$%g282744282746%_))
                       _%members282743%_))))
              (_%$%K282664282724%_
               (lambda (_%base282722%_)
                 (gxc#nullable-type
                  (gxc#optimizer-resolve-type-expression
                   _%where282646%_
                   _%base282722%_))))
              (_%$%K282663282715%_ (lambda () '#f)))
          (let* ((_%$%try-match282660282718%_
                  (lambda ()
                    (if (##eq? _%$%expr282648282702%_ '#f)
                        (let () (declare (not safe)) (_%$%K282663282715%_))
                        (let ()
                          (declare (not safe))
                          (_%$%else282661282710%_)))))
                 (_%__match291899291900%_
                  (lambda (_%$%hd282687282878%_ _%$%tl282688282880%_)
                    (if (##eq? _%$%hd282687282878%_ 'verified-fn)
                        (let ((_%tag282883%_ _%$%hd282687282878%_)
                              (_%arms282887%_ _%$%tl282688282880%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K282686282875%_
                             _%arms282887%_
                             _%tag282883%_)))
                        (if (##eq? _%$%hd282687282878%_ 'abort)
                            (if (null? _%$%tl282688282880%_)
                                (let ((__obj292127
                                       (##structure gxc#!abort::t '#f)))
                                  (gxc#!abort:::init! __obj292127)
                                  __obj292127)
                                (if (##eq? _%$%expr282648282702%_ '#f)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K282663282715%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else282661282710%_))))
                            (if (##eq? _%$%hd282687282878%_ 'unspecified)
                                (if (null? _%$%tl282688282880%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K282680282800%_))
                                    (if (##eq? _%$%expr282648282702%_ '#f)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K282663282715%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else282661282710%_))))
                                (if (##eq? _%$%hd282687282878%_ 'soft)
                                    (if (pair? _%$%tl282688282880%_)
                                        (let ((_%$%tl282679282792%_
                                               (##cdr _%$%tl282688282880%_)))
                                          (if (null? _%$%tl282679282792%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K282675282784%_))
                                              (if (##eq? _%$%expr282648282702%_
                                                         '#f)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K282663282715%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else282661282710%_)))))
                                        (if (##eq? _%$%expr282648282702%_ '#f)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K282663282715%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else282661282710%_))))
                                    (if (##eq? _%$%hd282687282878%_ 'values)
                                        (let ((_%components282777%_
                                               _%$%tl282688282880%_))
                                          (declare (not safe))
                                          (_%$%K282672282769%_
                                           _%components282777%_))
                                        (if (##eq? _%$%hd282687282878%_ 'union)
                                            (let ((_%members282757%_
                                                   _%$%tl282688282880%_))
                                              (declare (not safe))
                                              (_%$%K282669282749%_
                                               _%members282757%_))
                                            (if (##eq? _%$%hd282687282878%_
                                                       'nullable)
                                                (if (pair? _%$%tl282688282880%_)
                                                    (let ((_%$%tl282668282734%_
                                                           (##cdr _%$%tl282688282880%_))
                                                          (_%$%hd282667282732%_
                                                           (##car _%$%tl282688282880%_)))
                                                      (if (null? _%$%tl282668282734%_)
                                                          (let ((_%base282737%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd282667282732%_))
                    (declare (not safe))
                    (_%$%K282664282724%_ _%base282737%_))
                  (let () (declare (not safe)) (_%$%try-match282660282718%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%try-match282660282718%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match282660282718%_)))))))))))
                 (_%$%try-match282653282889%_
                  (lambda ()
                    (if (pair? _%$%expr282648282702%_)
                        (let ((_%$%tl282688282880%_
                               (##cdr _%$%expr282648282702%_))
                              (_%$%hd282687282878%_
                               (##car _%$%expr282648282702%_)))
                          (if (##eq? _%$%hd282687282878%_ 'fn)
                              (let ((_%tag282883%_ _%$%hd282687282878%_)
                                    (_%arms282885%_ _%$%tl282688282880%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K282686282875%_
                                   _%arms282885%_
                                   _%tag282883%_)))
                              (_%__match291899291900%_
                               _%$%hd282687282878%_
                               _%$%tl282688282880%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match282660282718%_)))))
                 (_%$%try-match282652282897%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr282648282702%_
                         'gxc#!forall::t)
                        (let () (declare (not safe)) (_%$%K282689282894%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match282653282889%_)))))
                 (_%$%try-match282651282905%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr282648282702%_
                         'gxc#!parameter::t)
                        (let () (declare (not safe)) (_%$%K282690282902%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match282652282897%_)))))
                 (_%__match291885291886%_
                  (lambda (_%$%hd282692282913%_)
                    (if (##eq? _%$%hd282692282913%_ 'parameter)
                        (let () (declare (not safe)) (_%$%K282691282910%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match282651282905%_))))))
            (if (pair? _%$%expr282648282702%_)
                (let ((_%$%tl282696282932%_ (##cdr _%$%expr282648282702%_))
                      (_%$%hd282695282930%_ (##car _%$%expr282648282702%_)))
                  (if (##eq? _%$%hd282695282930%_ 'application)
                      (if (pair? _%$%tl282696282932%_)
                          (let ((_%$%tl282698282937%_
                                 (##cdr _%$%tl282696282932%_))
                                (_%$%hd282697282935%_
                                 (##car _%$%tl282696282932%_)))
                            (if (pair? _%$%tl282698282937%_)
                                (let ((_%$%tl282700282944%_
                                       (##cdr _%$%tl282698282937%_))
                                      (_%$%hd282699282942%_
                                       (##car _%$%tl282698282937%_)))
                                  (let ((_%name282940%_ _%$%hd282697282935%_)
                                        (_%runtime282947%_
                                         _%$%hd282699282942%_)
                                        (_%args282949%_ _%$%tl282700282944%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K282694282927%_
                                       _%args282949%_
                                       _%runtime282947%_
                                       _%name282940%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match282652282897%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match282652282897%_)))
                      (if (##eq? _%$%hd282695282930%_ 'forall)
                          (let () (declare (not safe)) (_%$%K282691282910%_))
                          (_%__match291885291886%_ _%$%hd282695282930%_))))
                (let ()
                  (declare (not safe))
                  (_%$%try-match282651282905%_))))))))
  (define gxc#optimizer-type-expression__%
    (lambda (_%type282597%_ _%local?282598%_)
      (if (or (##structure-instance-of? _%type282597%_ 'gxc#!parameter::t)
              (##structure-instance-of? _%type282597%_ 'gxc#!forall::t))
          (gxc#write-quantified-type__% _%type282597%_ _%local?282598%_)
          (if (##structure-instance-of? _%type282597%_ 'gxc#!abort::t)
              '(abort)
              (if (##structure-direct-instance-of?
                   _%type282597%_
                   'gxc#!unspecified::t)
                  '(unspecified)
                  (if (##structure-instance-of?
                       _%type282597%_
                       'gxc#!application::t)
                      (cons 'application
                            (cons (##unchecked-structure-ref
                                   _%type282597%_
                                   '2
                                   '#f
                                   '#f)
                                  (cons (gxc#optimizer-type-expression__%
                                         (##unchecked-structure-ref
                                          _%type282597%_
                                          '3
                                          '#f
                                          '#f)
                                         _%local?282598%_)
                                        (map (lambda (_%$%g282606282608%_)
                                               (gxc#optimizer-type-expression__%
                                                _%$%g282606282608%_
                                                _%local?282598%_))
                                             (##unchecked-structure-ref
                                              _%type282597%_
                                              '4
                                              '#f
                                              '#f)))))
                      (if (##structure-instance-of?
                           _%type282597%_
                           'gxc#!values::t)
                          (cons 'values
                                (map (lambda (_%$%g282611282613%_)
                                       (gxc#optimizer-type-expression__%
                                        _%$%g282611282613%_
                                        _%local?282598%_))
                                     (##unchecked-structure-ref
                                      _%type282597%_
                                      '2
                                      '#f
                                      '#f)))
                          (if (##structure-instance-of?
                               _%type282597%_
                               'gxc#!union::t)
                              (cons 'union
                                    (map (lambda (_%$%g282616282618%_)
                                           (gxc#optimizer-type-expression__%
                                            _%$%g282616282618%_
                                            _%local?282598%_))
                                         (##unchecked-structure-ref
                                          _%type282597%_
                                          '2
                                          '#f
                                          '#f)))
                              (if (##structure-instance-of?
                                   _%type282597%_
                                   'gxc#!nullable::t)
                                  (let ((_%$%base282621282623%_
                                         (gxc#optimizer-type-expression__%
                                          (##unchecked-structure-ref
                                           _%type282597%_
                                           '2
                                           '#f
                                           '#f)
                                          _%local?282598%_)))
                                    (if _%$%base282621282623%_
                                        (let ((_%base282625%_
                                               _%$%base282621282623%_))
                                          (cons 'nullable
                                                (cons _%base282625%_ '())))
                                        '#f))
                                  (if (##structure-instance-of?
                                       _%type282597%_
                                       'gxc#!fn::t)
                                      (cons (if (##unchecked-structure-ref
                                                 _%type282597%_
                                                 '4
                                                 '#f
                                                 '#f)
                                                'verified-fn
                                                'fn)
                                            (map (lambda (_%arm282628%_)
                                                   (gxc#map-fn-type-operands__0
                                                    (lambda (_%$%g282629282631%_)
                                                      (gxc#write-quantified-type__%
                                                       _%$%g282629282631%_
                                                       _%local?282598%_))
                                                    (cdr (let ()
                                                           (##fast-call
                                                            struct->list
                                                            _%arm282628%_)))))
                                                 (##unchecked-structure-ref
                                                  _%type282597%_
                                                  '3
                                                  '#f
                                                  '#f)))
                                      (if (##structure-instance-of?
                                           _%type282597%_
                                           'gxc#!procedure::t)
                                          'procedure::t
                                          (gxc#optimizer-lookup-class-name
                                           _%type282597%_))))))))))))
  (define gxc#optimizer-type-expression__0
    (lambda (_%type282639%_)
      (let ((_%local?282641%_ '#f))
        (gxc#optimizer-type-expression__% _%type282639%_ _%local?282641%_))))
  (define gxc#optimizer-type-expression
    (lambda (_g292287_ #!optional (_g292288_ '#!missing-argument))
      (cond ((##eq? _g292288_ '#!missing-argument)
             (gxc#optimizer-type-expression__0 _g292287_))
            (else (gxc#optimizer-type-expression__% _g292287_ _g292288_)))))
  (define gxc#quantified-signature-expression
    (lambda (_%where282462%_
             _%parameters282463%_
             _%signature282464%_
             _%outer282465%_)
      (let ((_%scopes282467%_ (cons _%parameters282463%_ _%outer282465%_)))
        (letrec ((_%project282469%_
                  (lambda (_%meta282471%_)
                    (let ((_%$e282473%_
                           (gxc#parameter-reference
                            _%meta282471%_
                            _%scopes282467%_)))
                      (if _%$e282473%_
                          _%$e282473%_
                          (let ((_%$e282476%_
                                 (let ()
                                   (##fast-call
                                    method-ref
                                    _%meta282471%_
                                    ':cast-signature))))
                            (if _%$e282476%_
                                (let ((_%arms282479%_ _%$e282476%_))
                                  (cons 'fn
                                        (let ()
                                          (declare (not safe))
                                          (_%arms282479%_
                                           _%meta282471%_
                                           _%project282469%_))))
                                (let* ((_%$%g282481282505%_
                                        (let ((__method292128
                                               (let ()
                                                 (##fast-call
                                                  method-ref
                                                  _%meta282471%_
                                                  ':type))))
                                          (if __method292128
                                              (let ()
                                                (declare (not safe))
                                                (__method292128
                                                 _%meta282471%_))
                                              (begin
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"Missing method"
                                                         _%meta282471%_
                                                         ':type))
                                                '#!void))))
                                       (_%$%else282485282513%_
                                        (lambda ()
                                          (gxc#optimizer-meta-type-expression
                                           _%where282462%_
                                           _%meta282471%_))))
                                  (let ((_%$%K282497282572%_
                                         (lambda (_%args282568%_
                                                  _%runtime282569%_
                                                  _%name282570%_)
                                           (gxc#admit-type-operation-rules!
                                            _%name282570%_
                                            _%meta282471%_)
                                           (cons 'application
                                                 (cons _%name282570%_
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%project282469%_ _%runtime282569%_))
                     (map _%project282469%_ _%args282568%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (_%$%K282490282543%_
                                         (lambda (_%body282540%_
                                                  _%params282541%_)
                                           (gxc#quantified-signature-expression
                                            _%where282462%_
                                            _%params282541%_
                                            _%body282540%_
                                            _%scopes282467%_)))
                                        (_%$%K282487282520%_
                                         (lambda (_%members282517%_
                                                  _%tag282518%_)
                                           (cons _%tag282518%_
                                                 (map _%project282469%_
                                                      _%members282517%_)))))
                                    (if (pair? _%$%g282481282505%_)
                                        (let ((_%$%tl282499282577%_
                                               (##cdr _%$%g282481282505%_))
                                              (_%$%hd282498282575%_
                                               (##car _%$%g282481282505%_)))
                                          (if (##eq? _%$%hd282498282575%_
                                                     'application)
                                              (if (pair? _%$%tl282499282577%_)
                                                  (let ((_%$%tl282501282582%_
                                                         (##cdr _%$%tl282499282577%_))
                                                        (_%$%hd282500282580%_
                                                         (##car _%$%tl282499282577%_)))
                                                    (if (pair? _%$%tl282501282582%_)
                                                        (let ((_%$%tl282503282589%_
                                                               (##cdr _%$%tl282501282582%_))
                                                              (_%$%hd282502282587%_
                                                               (##car _%$%tl282501282582%_)))
                                                          (let ((_%name282585%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd282500282580%_)
                        (_%runtime282592%_ _%$%hd282502282587%_)
                        (_%args282594%_ _%$%tl282503282589%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K282497282572%_
                       _%args282594%_
                       _%runtime282592%_
                       _%name282585%_))))
                (if (memq _%$%hd282498282575%_ '(union nullable values))
                    (let ((_%tag282528%_ _%$%hd282498282575%_)
                          (_%members282534%_ _%$%tl282499282577%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K282487282520%_ _%members282534%_ _%tag282528%_)))
                    (let () (declare (not safe)) (_%$%else282485282513%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd282498282575%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag282528%_ _%$%hd282498282575%_)
                    (_%members282534%_ _%$%tl282499282577%_))
                (let ()
                  (declare (not safe))
                  (_%$%K282487282520%_ _%members282534%_ _%tag282528%_)))
              (let () (declare (not safe)) (_%$%else282485282513%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (##eq? _%$%hd282498282575%_
                                                         'forall)
                                                  (if (pair? _%$%tl282499282577%_)
                                                      (let ((_%$%tl282494282553%_
                                                             (##cdr _%$%tl282499282577%_))
                                                            (_%$%hd282493282551%_
                                                             (##car _%$%tl282499282577%_)))
                                                        (if (pair? _%$%tl282494282553%_)
                                                            (let ((_%$%tl282496282560%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl282494282553%_))
                          (_%$%hd282495282558%_ (##car _%$%tl282494282553%_)))
                      (if (null? _%$%tl282496282560%_)
                          (let ((_%params282556%_ _%$%hd282493282551%_)
                                (_%body282563%_ _%$%hd282495282558%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K282490282543%_
                               _%body282563%_
                               _%params282556%_)))
                          (if (memq _%$%hd282498282575%_
                                    '(union nullable values))
                              (let ((_%tag282528%_ _%$%hd282498282575%_)
                                    (_%members282534%_ _%$%tl282499282577%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K282487282520%_
                                   _%members282534%_
                                   _%tag282528%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else282485282513%_)))))
                    (if (memq _%$%hd282498282575%_ '(union nullable values))
                        (let ((_%tag282528%_ _%$%hd282498282575%_)
                              (_%members282534%_ _%$%tl282499282577%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K282487282520%_
                             _%members282534%_
                             _%tag282528%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else282485282513%_)))))
              (if (memq _%$%hd282498282575%_ '(union nullable values))
                  (let ((_%tag282528%_ _%$%hd282498282575%_)
                        (_%members282534%_ _%$%tl282499282577%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K282487282520%_ _%members282534%_ _%tag282528%_)))
                  (let () (declare (not safe)) (_%$%else282485282513%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd282498282575%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag282528%_ _%$%hd282498282575%_)
                    (_%members282534%_ _%$%tl282499282577%_))
                (let ()
                  (declare (not safe))
                  (_%$%K282487282520%_ _%members282534%_ _%tag282528%_)))
              (let () (declare (not safe)) (_%$%else282485282513%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else282485282513%_))))))))))))
          (cons 'forall
                (cons (length _%parameters282463%_)
                      (cons (let ()
                              (declare (not safe))
                              (_%project282469%_ _%signature282464%_))
                            '())))))))
  (define gxc#optimizer-meta-type-expression
    (lambda (_%where282447%_ _%meta282448%_)
      (let ((_%$e282450%_
             (let ()
               (##fast-call method-ref _%meta282448%_ ':cast-signature))))
        (if _%$e282450%_
            (let ((_%project282453%_ _%$e282450%_))
              (cons 'fn
                    (let ((__tmp292289
                           (lambda (_%$%g282454282456%_)
                             (gxc#optimizer-meta-type-expression
                              _%where282447%_
                              _%$%g282454282456%_))))
                      (declare (not safe))
                      (_%project282453%_ _%meta282448%_ __tmp292289))))
            (let ((_%type282460%_
                   (gxc#optimizer-admit-type _%where282447%_ _%meta282448%_)))
              (gxc#optimizer-type-expression__% _%type282460%_ '#t))))))
  (define gxc#type-expression->datum
    (lambda (_%stx282260%_)
      (let* ((_%__stx291995291996%_ _%stx282260%_)
             (_%$%g282266282302%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx291995291996%_)))))
        (let ((_%__kont291997291998%_
               (lambda (_%$%g282268282425%_
                        _%$%g282269282426%_
                        _%$%g282270282427%_
                        _%$%g282271282428%_)
                 (cons 'application
                       (cons (let ()
                               (##fast-call
                                gx#syntax->datum
                                _%$%g282270282427%_))
                             (cons (gxc#type-expression->datum
                                    _%$%g282269282426%_)
                                   (let ()
                                     (##fast-call
                                      gx#stx-map1
                                      gxc#type-expression->datum
                                      _%$%g282268282425%_)))))))
              (_%__kont291999292000%_ (lambda (_%$%g282281282387%_) '(abort)))
              (_%__kont292001292002%_
               (lambda (_%$%g282285282363%_ _%$%g282286282364%_)
                 (cons (let () (##fast-call gx#stx-e _%$%g282286282364%_))
                       (let ()
                         (##fast-call
                          gx#stx-map1
                          gxc#type-expression->datum
                          _%$%g282285282363%_)))))
              (_%__kont292003292004%_
               (lambda (_%$%g282290282335%_ _%$%g282291282336%_)
                 (cons 'nullable
                       (cons (gxc#type-expression->datum _%$%g282290282335%_)
                             '()))))
              (_%__kont292005292006%_
               (lambda ()
                 (let ((_%value282309%_
                        (let ()
                          (##fast-call gxc#identifier-symbol _%stx282260%_))))
                   (if (and (let () (##fast-call object? _%value282309%_))
                            (or (let ()
                                  (##fast-call
                                   method-ref
                                   _%value282309%_
                                   ':type))
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%value282309%_
                                   ':cast-signature))))
                       (gxc#optimizer-meta-type-expression
                        _%stx282260%_
                        _%value282309%_)
                       _%value282309%_)))))
          (let* ((_%__match292052292053%_
                  (lambda (_%$%e282292282319%_
                           _%$%hd282293282322%_
                           _%$%tl282294282324%_
                           _%$%e282295282327%_
                           _%$%hd282296282330%_
                           _%$%tl282297282332%_)
                    (let ((_%$%g282290282335%_ _%$%hd282296282330%_)
                          (_%$%g282291282336%_ _%$%hd282293282322%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g282291282336%_))
                               'nullable)
                          (_%__kont292003292004%_
                           _%$%g282290282335%_
                           _%$%g282291282336%_)
                          (_%__kont292005292006%_)))))
                 (_%__match292044292045%_
                  (lambda (_%$%e282292282319%_
                           _%$%hd282293282322%_
                           _%$%tl282294282324%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl282294282324%_))
                        (let ((_%$%e282295282327%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl282294282324%_))))
                          (let ((_%$%tl282297282332%_
                                 (##cdr _%$%e282295282327%_))
                                (_%$%hd282296282330%_
                                 (##car _%$%e282295282327%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl282297282332%_))
                                (_%__match292052292053%_
                                 _%$%e282292282319%_
                                 _%$%hd282293282322%_
                                 _%$%tl282294282324%_
                                 _%$%e282295282327%_
                                 _%$%hd282296282330%_
                                 _%$%tl282297282332%_)
                                (_%__kont292005292006%_))))
                        (_%__kont292005292006%_))))
                 (_%__match292038292039%_
                  (lambda (_%$%e282287282355%_
                           _%$%hd282288282358%_
                           _%$%tl282289282360%_)
                    (let ((_%$%g282285282363%_ _%$%tl282289282360%_)
                          (_%$%g282286282364%_ _%$%hd282288282358%_))
                      (if (memq (let ()
                                  (##fast-call gx#stx-e _%$%g282286282364%_))
                                '(union values))
                          (_%__kont292001292002%_
                           _%$%g282285282363%_
                           _%$%g282286282364%_)
                          (_%__match292044292045%_
                           _%$%e282287282355%_
                           _%$%hd282288282358%_
                           _%$%tl282289282360%_)))))
                 (_%__match292032292033%_
                  (lambda (_%$%e282282282379%_
                           _%$%hd282283282382%_
                           _%$%tl282284282384%_)
                    (let ((_%$%g282281282387%_ _%$%hd282283282382%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g282281282387%_))
                               'abort)
                          (_%__kont291999292000%_ _%$%g282281282387%_)
                          (_%__match292038292039%_
                           _%$%e282282282379%_
                           _%$%hd282283282382%_
                           _%$%tl282284282384%_)))))
                 (_%__match292030292031%_
                  (lambda (_%$%e282282282379%_
                           _%$%hd282283282382%_
                           _%$%tl282284282384%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl282284282384%_))
                        (_%__match292032292033%_
                         _%$%e282282282379%_
                         _%$%hd282283282382%_
                         _%$%tl282284282384%_)
                        (_%__match292038292039%_
                         _%$%e282282282379%_
                         _%$%hd282283282382%_
                         _%$%tl282284282384%_))))
                 (_%__match292024292025%_
                  (lambda (_%$%e282272282401%_
                           _%$%hd282273282404%_
                           _%$%tl282274282406%_
                           _%$%e282275282409%_
                           _%$%hd282276282412%_
                           _%$%tl282277282414%_
                           _%$%e282278282417%_
                           _%$%hd282279282420%_
                           _%$%tl282280282422%_)
                    (let ((_%$%g282268282425%_ _%$%tl282280282422%_)
                          (_%$%g282269282426%_ _%$%hd282279282420%_)
                          (_%$%g282270282427%_ _%$%hd282276282412%_)
                          (_%$%g282271282428%_ _%$%hd282273282404%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g282271282428%_))
                               'application)
                          (_%__kont291997291998%_
                           _%$%g282268282425%_
                           _%$%g282269282426%_
                           _%$%g282270282427%_
                           _%$%g282271282428%_)
                          (_%__match292038292039%_
                           _%$%e282272282401%_
                           _%$%hd282273282404%_
                           _%$%tl282274282406%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx291995291996%_))
                (let ((_%$%e282272282401%_
                       (let () (##fast-call gx#stx-e _%__stx291995291996%_))))
                  (let ((_%$%tl282274282406%_ (##cdr _%$%e282272282401%_))
                        (_%$%hd282273282404%_ (##car _%$%e282272282401%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl282274282406%_))
                        (let ((_%$%e282275282409%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl282274282406%_))))
                          (let ((_%$%tl282277282414%_
                                 (##cdr _%$%e282275282409%_))
                                (_%$%hd282276282412%_
                                 (##car _%$%e282275282409%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl282277282414%_))
                                (let ((_%$%e282278282417%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl282277282414%_))))
                                  (let ((_%$%tl282280282422%_
                                         (##cdr _%$%e282278282417%_))
                                        (_%$%hd282279282420%_
                                         (##car _%$%e282278282417%_)))
                                    (_%__match292024292025%_
                                     _%$%e282272282401%_
                                     _%$%hd282273282404%_
                                     _%$%tl282274282406%_
                                     _%$%e282275282409%_
                                     _%$%hd282276282412%_
                                     _%$%tl282277282414%_
                                     _%$%e282278282417%_
                                     _%$%hd282279282420%_
                                     _%$%tl282280282422%_)))
                                (_%__match292038292039%_
                                 _%$%e282272282401%_
                                 _%$%hd282273282404%_
                                 _%$%tl282274282406%_))))
                        (_%__match292030292031%_
                         _%$%e282272282401%_
                         _%$%hd282273282404%_
                         _%$%tl282274282406%_))))
                (_%__kont292005292006%_)))))))
  (define gxc#optimizer-result-type
    (lambda (_%where282257%_ _%declared282258%_)
      (if (eq? _%declared282258%_ 'void::t)
          gxc#unspecified-result
          (gxc#optimizer-resolve-type-expression
           _%where282257%_
           _%declared282258%_))))
  (define gxc#optimizer-result-type-expression
    (lambda (_%type282255%_)
      (if (##structure-direct-instance-of? _%type282255%_ 'gxc#!unspecified::t)
          'void::t
          (gxc#optimizer-type-expression__% _%type282255%_ '#t))))
  (define gxc#__optimizer-signature-return-type
    (lambda (_%where282226%_ _%signature282227%_)
      (let ((_%signature282236%_ _%signature282227%_))
        (if _%signature282236%_
            (if (memq 'abort
                      (or (##unchecked-structure-ref
                           _%signature282236%_
                           '2
                           '#f
                           '#f)
                          '()))
                (let ((__obj292129 (##structure gxc#!abort::t '#f)))
                  (gxc#!abort:::init! __obj292129)
                  __obj292129)
                (if (eq? (##unchecked-structure-ref
                          _%signature282236%_
                          '5
                          '#f
                          '#f)
                         'builtin)
                    (gxc#optimizer-resolve-type-expression
                     _%where282226%_
                     (##unchecked-structure-ref
                      _%signature282236%_
                      '1
                      '#f
                      '#f))
                    (if (and (##unchecked-structure-ref
                              _%signature282236%_
                              '6
                              '#f
                              '#f)
                             (pair? (##unchecked-structure-ref
                                     _%signature282236%_
                                     '1
                                     '#f
                                     '#f))
                             (eq? (car (##unchecked-structure-ref
                                        _%signature282236%_
                                        '1
                                        '#f
                                        '#f))
                                  'fn))
                        (gxc#optimizer-resolve-type-expression
                         _%where282226%_
                         (cons 'verified-fn
                               (cdr (##unchecked-structure-ref
                                     _%signature282236%_
                                     '1
                                     '#f
                                     '#f))))
                        (gxc#optimizer-result-type
                         _%where282226%_
                         (##unchecked-structure-ref
                          _%signature282236%_
                          '1
                          '#f
                          '#f)))))
            '#f))))
  (define gxc#optimizer-signature-return-type
    (lambda (_%where282196%_ _%signature282197%_)
      (let ((_%signature282214%_
             (let ((_%val282206%_ _%signature282197%_))
               (if (or (not _%val282206%_)
                       (##structure-direct-instance-of?
                        _%val282206%_
                        'gxc#!signature::t))
                   _%val282206%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-base.ss\"@1117.46-1117.55"
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val282206%_))
                     '#!void)))))
        (gxc#__optimizer-signature-return-type
         _%where282196%_
         _%signature282214%_))))
  (define gxc#optimizer-lookup-method
    (lambda (_%type-t282193%_ _%method282194%_)
      (gxc#!class-lookup-method
       (gxc#optimizer-resolve-class 'lookup-method _%type-t282193%_)
       _%method282194%_)))
  (define gxc#optimizer-top-level-method?
    (lambda (_%sym282159%_)
      (let* ((_%h282167%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key282170%_ _%sym282159%_)
             (_%key282191%_
              (let ((_%owner282183%_ _%h282167%_)
                    (_%candidate282185%_ _%key282170%_))
                _%candidate282185%_)))
        (##fast-call __hash-get _%h282167%_ _%key282191%_)))))
