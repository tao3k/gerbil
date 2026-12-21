(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-optimizer-info (make-parameter '#f))
  (define gxc#current-compile-local-type (make-parameter '#f))
  (define gxc#current-compile-path-type (make-parameter '()))
  (define gxc#optimizer-info::t
    (let ((__tmp292918 (list)) (__tmp292917 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#optimizer-info::t
       'optimizer-info
       __tmp292918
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
       __tmp292917
       ':init!)))
  (define gxc#optimizer-info?
    (let () (##fast-call __make-class-predicate gxc#optimizer-info::t)))
  (define gxc#make-optimizer-info
    (lambda _%$args292279%_
      (##apply make-instance gxc#optimizer-info::t _%$args292279%_)))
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
    (lambda (_%$obj292254%_ _%type292255%_)
      (let* ((_%$obj292264%_ _%$obj292254%_) (_%type292269%_ _%type292255%_))
        (##unchecked-structure-set!
         _%$obj292264%_
         _%type292269%_
         '1
         '#f
         '#f))))
  (define gxc#optimizer-info-type-set!
    (lambda (_%$obj292225%_ _%type292226%_)
      (let* ((_%$obj292239%_
              (let ((_%val292236%_ _%$obj292225%_))
                (if (##structure-instance-of?
                     _%val292236%_
                     'gxc#optimizer-info::t)
                    _%val292236%_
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
                         _%val292236%_))
                      '#!void))))
             (_%type292244%_
              (let ((_g292842_ _%type292226%_))
                (if (##structure-direct-instance-of? _g292842_ 'HashTable::t)
                    _g292842_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292842_))))))
        (gxc#__optimizer-info-type-set! _%$obj292239%_ _%type292244%_))))
  (define gxc#__optimizer-info-classes-set!
    (lambda (_%$obj292200%_ _%classes292201%_)
      (let* ((_%$obj292210%_ _%$obj292200%_)
             (_%classes292215%_ _%classes292201%_))
        (##unchecked-structure-set!
         _%$obj292210%_
         _%classes292215%_
         '2
         '#f
         '#f))))
  (define gxc#optimizer-info-classes-set!
    (lambda (_%$obj292171%_ _%classes292172%_)
      (let* ((_%$obj292185%_
              (let ((_%val292182%_ _%$obj292171%_))
                (if (##structure-instance-of?
                     _%val292182%_
                     'gxc#optimizer-info::t)
                    _%val292182%_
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
                         _%val292182%_))
                      '#!void))))
             (_%classes292190%_
              (let ((_g292843_ _%classes292172%_))
                (if (##structure-direct-instance-of? _g292843_ 'HashTable::t)
                    _g292843_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292843_))))))
        (gxc#__optimizer-info-classes-set! _%$obj292185%_ _%classes292190%_))))
  (define gxc#__optimizer-info-ssxi-set!
    (lambda (_%$obj292146%_ _%ssxi292147%_)
      (let* ((_%$obj292156%_ _%$obj292146%_) (_%ssxi292161%_ _%ssxi292147%_))
        (##unchecked-structure-set!
         _%$obj292156%_
         _%ssxi292161%_
         '3
         '#f
         '#f))))
  (define gxc#optimizer-info-ssxi-set!
    (lambda (_%$obj292117%_ _%ssxi292118%_)
      (let* ((_%$obj292131%_
              (let ((_%val292128%_ _%$obj292117%_))
                (if (##structure-instance-of?
                     _%val292128%_
                     'gxc#optimizer-info::t)
                    _%val292128%_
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
                         _%val292128%_))
                      '#!void))))
             (_%ssxi292136%_
              (let ((_g292844_ _%ssxi292118%_))
                (if (##structure-direct-instance-of? _g292844_ 'HashTable::t)
                    _g292844_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292844_))))))
        (gxc#__optimizer-info-ssxi-set! _%$obj292131%_ _%ssxi292136%_))))
  (define gxc#__optimizer-info-methods-set!
    (lambda (_%$obj292092%_ _%methods292093%_)
      (let* ((_%$obj292102%_ _%$obj292092%_)
             (_%methods292107%_ _%methods292093%_))
        (##unchecked-structure-set!
         _%$obj292102%_
         _%methods292107%_
         '4
         '#f
         '#f))))
  (define gxc#optimizer-info-methods-set!
    (lambda (_%$obj292063%_ _%methods292064%_)
      (let* ((_%$obj292077%_
              (let ((_%val292074%_ _%$obj292063%_))
                (if (##structure-instance-of?
                     _%val292074%_
                     'gxc#optimizer-info::t)
                    _%val292074%_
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
                         _%val292074%_))
                      '#!void))))
             (_%methods292082%_
              (let ((_g292845_ _%methods292064%_))
                (if (##structure-direct-instance-of? _g292845_ 'HashTable::t)
                    _g292845_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292845_))))))
        (gxc#__optimizer-info-methods-set! _%$obj292077%_ _%methods292082%_))))
  (define gxc#__optimizer-info-nominal-types-set!
    (lambda (_%$obj292038%_ _%nominal-types292039%_)
      (let* ((_%$obj292048%_ _%$obj292038%_)
             (_%nominal-types292053%_ _%nominal-types292039%_))
        (##unchecked-structure-set!
         _%$obj292048%_
         _%nominal-types292053%_
         '5
         '#f
         '#f))))
  (define gxc#optimizer-info-nominal-types-set!
    (lambda (_%$obj292009%_ _%nominal-types292010%_)
      (let* ((_%$obj292023%_
              (let ((_%val292020%_ _%$obj292009%_))
                (if (##structure-instance-of?
                     _%val292020%_
                     'gxc#optimizer-info::t)
                    _%val292020%_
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
                         _%val292020%_))
                      '#!void))))
             (_%nominal-types292028%_
              (let ((_g292846_ _%nominal-types292010%_))
                (if (##structure-direct-instance-of? _g292846_ 'HashTable::t)
                    _g292846_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292846_))))))
        (gxc#__optimizer-info-nominal-types-set!
         _%$obj292023%_
         _%nominal-types292028%_))))
  (define gxc#__optimizer-info-rigid-parameters-set!
    (lambda (_%$obj291984%_ _%rigid-parameters291985%_)
      (let* ((_%$obj291994%_ _%$obj291984%_)
             (_%rigid-parameters291999%_ _%rigid-parameters291985%_))
        (##unchecked-structure-set!
         _%$obj291994%_
         _%rigid-parameters291999%_
         '6
         '#f
         '#f))))
  (define gxc#optimizer-info-rigid-parameters-set!
    (lambda (_%$obj291955%_ _%rigid-parameters291956%_)
      (let* ((_%$obj291969%_
              (let ((_%val291966%_ _%$obj291955%_))
                (if (##structure-instance-of?
                     _%val291966%_
                     'gxc#optimizer-info::t)
                    _%val291966%_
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
                         _%val291966%_))
                      '#!void))))
             (_%rigid-parameters291974%_
              (let ((_g292847_ _%rigid-parameters291956%_))
                (if (##structure-direct-instance-of? _g292847_ 'HashTable::t)
                    _g292847_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292847_))))))
        (gxc#__optimizer-info-rigid-parameters-set!
         _%$obj291969%_
         _%rigid-parameters291974%_))))
  (define gxc#__optimizer-info-case-dispatch-set!
    (lambda (_%$obj291930%_ _%case-dispatch291931%_)
      (let* ((_%$obj291940%_ _%$obj291930%_)
             (_%case-dispatch291945%_ _%case-dispatch291931%_))
        (##unchecked-structure-set!
         _%$obj291940%_
         _%case-dispatch291945%_
         '7
         '#f
         '#f))))
  (define gxc#optimizer-info-case-dispatch-set!
    (lambda (_%$obj291901%_ _%case-dispatch291902%_)
      (let* ((_%$obj291915%_
              (let ((_%val291912%_ _%$obj291901%_))
                (if (##structure-instance-of?
                     _%val291912%_
                     'gxc#optimizer-info::t)
                    _%val291912%_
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
                         _%val291912%_))
                      '#!void))))
             (_%case-dispatch291920%_
              (let ((_g292848_ _%case-dispatch291902%_))
                (if (##structure-direct-instance-of? _g292848_ 'HashTable::t)
                    _g292848_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292848_))))))
        (gxc#__optimizer-info-case-dispatch-set!
         _%$obj291915%_
         _%case-dispatch291920%_))))
  (define gxc#__optimizer-info-fixed-entries-set!
    (lambda (_%$obj291876%_ _%fixed-entries291877%_)
      (let* ((_%$obj291886%_ _%$obj291876%_)
             (_%fixed-entries291891%_ _%fixed-entries291877%_))
        (##unchecked-structure-set!
         _%$obj291886%_
         _%fixed-entries291891%_
         '8
         '#f
         '#f))))
  (define gxc#optimizer-info-fixed-entries-set!
    (lambda (_%$obj291847%_ _%fixed-entries291848%_)
      (let* ((_%$obj291861%_
              (let ((_%val291858%_ _%$obj291847%_))
                (if (##structure-instance-of?
                     _%val291858%_
                     'gxc#optimizer-info::t)
                    _%val291858%_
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
                         _%val291858%_))
                      '#!void))))
             (_%fixed-entries291866%_
              (let ((_g292849_ _%fixed-entries291848%_))
                (if (##structure-direct-instance-of? _g292849_ 'HashTable::t)
                    _g292849_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292849_))))))
        (gxc#__optimizer-info-fixed-entries-set!
         _%$obj291861%_
         _%fixed-entries291866%_))))
  (define gxc#__optimizer-info-inference-rules-set!
    (lambda (_%$obj291822%_ _%inference-rules291823%_)
      (let* ((_%$obj291832%_ _%$obj291822%_)
             (_%inference-rules291837%_ _%inference-rules291823%_))
        (##unchecked-structure-set!
         _%$obj291832%_
         _%inference-rules291837%_
         '9
         '#f
         '#f))))
  (define gxc#optimizer-info-inference-rules-set!
    (lambda (_%$obj291793%_ _%inference-rules291794%_)
      (let* ((_%$obj291807%_
              (let ((_%val291804%_ _%$obj291793%_))
                (if (##structure-instance-of?
                     _%val291804%_
                     'gxc#optimizer-info::t)
                    _%val291804%_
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
                         _%val291804%_))
                      '#!void))))
             (_%inference-rules291812%_
              (let ((_g292850_ _%inference-rules291794%_))
                (if (##structure-direct-instance-of? _g292850_ 'HashTable::t)
                    _g292850_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292850_))))))
        (gxc#__optimizer-info-inference-rules-set!
         _%$obj291807%_
         _%inference-rules291812%_))))
  (define gxc#__optimizer-info-predicates-set!
    (lambda (_%$obj291768%_ _%predicates291769%_)
      (let* ((_%$obj291778%_ _%$obj291768%_)
             (_%predicates291783%_ _%predicates291769%_))
        (##unchecked-structure-set!
         _%$obj291778%_
         _%predicates291783%_
         '10
         '#f
         '#f))))
  (define gxc#optimizer-info-predicates-set!
    (lambda (_%$obj291739%_ _%predicates291740%_)
      (let* ((_%$obj291753%_
              (let ((_%val291750%_ _%$obj291739%_))
                (if (##structure-instance-of?
                     _%val291750%_
                     'gxc#optimizer-info::t)
                    _%val291750%_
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
                         _%val291750%_))
                      '#!void))))
             (_%predicates291758%_
              (let ((_g292851_ _%predicates291740%_))
                (if (##structure-direct-instance-of? _g292851_ 'HashTable::t)
                    _g292851_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292851_))))))
        (gxc#__optimizer-info-predicates-set!
         _%$obj291753%_
         _%predicates291758%_))))
  (define gxc#__optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj291714%_ _%higher-order-summaries291715%_)
      (let* ((_%$obj291724%_ _%$obj291714%_)
             (_%higher-order-summaries291729%_
              _%higher-order-summaries291715%_))
        (##unchecked-structure-set!
         _%$obj291724%_
         _%higher-order-summaries291729%_
         '11
         '#f
         '#f))))
  (define gxc#optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj291685%_ _%higher-order-summaries291686%_)
      (let* ((_%$obj291699%_
              (let ((_%val291696%_ _%$obj291685%_))
                (if (##structure-instance-of?
                     _%val291696%_
                     'gxc#optimizer-info::t)
                    _%val291696%_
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
                         _%val291696%_))
                      '#!void))))
             (_%higher-order-summaries291704%_
              (let ((_g292852_ _%higher-order-summaries291686%_))
                (if (##structure-direct-instance-of? _g292852_ 'HashTable::t)
                    _g292852_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292852_))))))
        (gxc#__optimizer-info-higher-order-summaries-set!
         _%$obj291699%_
         _%higher-order-summaries291704%_))))
  (define gxc#__optimizer-info-structural-families-set!
    (lambda (_%$obj291660%_ _%structural-families291661%_)
      (let* ((_%$obj291670%_ _%$obj291660%_)
             (_%structural-families291675%_ _%structural-families291661%_))
        (##unchecked-structure-set!
         _%$obj291670%_
         _%structural-families291675%_
         '12
         '#f
         '#f))))
  (define gxc#optimizer-info-structural-families-set!
    (lambda (_%$obj291631%_ _%structural-families291632%_)
      (let* ((_%$obj291645%_
              (let ((_%val291642%_ _%$obj291631%_))
                (if (##structure-instance-of?
                     _%val291642%_
                     'gxc#optimizer-info::t)
                    _%val291642%_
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
                         _%val291642%_))
                      '#!void))))
             (_%structural-families291650%_
              (let ((_g292853_ _%structural-families291632%_))
                (if (##structure-direct-instance-of? _g292853_ 'HashTable::t)
                    _g292853_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292853_))))))
        (gxc#__optimizer-info-structural-families-set!
         _%$obj291645%_
         _%structural-families291650%_))))
  (define gxc#__optimizer-info-component-operations-set!
    (lambda (_%$obj291606%_ _%component-operations291607%_)
      (let* ((_%$obj291616%_ _%$obj291606%_)
             (_%component-operations291621%_ _%component-operations291607%_))
        (##unchecked-structure-set!
         _%$obj291616%_
         _%component-operations291621%_
         '13
         '#f
         '#f))))
  (define gxc#optimizer-info-component-operations-set!
    (lambda (_%$obj291576%_ _%component-operations291578%_)
      (let* ((_%$obj291591%_
              (let ((_%val291588%_ _%$obj291576%_))
                (if (##structure-instance-of?
                     _%val291588%_
                     'gxc#optimizer-info::t)
                    _%val291588%_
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
                         _%val291588%_))
                      '#!void))))
             (_%component-operations291596%_
              (let ((_g292854_ _%component-operations291578%_))
                (if (##structure-direct-instance-of? _g292854_ 'HashTable::t)
                    _g292854_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g292854_))))))
        (gxc#__optimizer-info-component-operations-set!
         _%$obj291591%_
         _%component-operations291596%_))))
  (define gxc#optimizer-info:::init!
    (lambda (_%self291291%_)
      (let ((_%self291301%_ _%self291291%_))
        (let* ((_%$obj291314%_ _%self291301%_)
               (_%type291317%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291324%_
                (let ((_%val291321%_ _%$obj291314%_)) _%val291321%_))
               (_%type291332%_ _%type291317%_))
          (##unchecked-structure-set!
           _%$obj291324%_
           _%type291332%_
           '1
           '#f
           '#f))
        (let* ((_%$obj291336%_ _%self291301%_)
               (_%classes291339%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291346%_
                (let ((_%val291343%_ _%$obj291336%_)) _%val291343%_))
               (_%classes291352%_ _%classes291339%_))
          (##unchecked-structure-set!
           _%$obj291346%_
           _%classes291352%_
           '2
           '#f
           '#f))
        (let* ((_%$obj291356%_ _%self291301%_)
               (_%ssxi291359%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291366%_
                (let ((_%val291363%_ _%$obj291356%_)) _%val291363%_))
               (_%ssxi291372%_ _%ssxi291359%_))
          (##unchecked-structure-set!
           _%$obj291366%_
           _%ssxi291372%_
           '3
           '#f
           '#f))
        (let* ((_%$obj291376%_ _%self291301%_)
               (_%methods291379%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291386%_
                (let ((_%val291383%_ _%$obj291376%_)) _%val291383%_))
               (_%methods291392%_ _%methods291379%_))
          (##unchecked-structure-set!
           _%$obj291386%_
           _%methods291392%_
           '4
           '#f
           '#f))
        (let* ((_%$obj291396%_ _%self291301%_)
               (_%nominal-types291399%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291406%_
                (let ((_%val291403%_ _%$obj291396%_)) _%val291403%_))
               (_%nominal-types291412%_ _%nominal-types291399%_))
          (##unchecked-structure-set!
           _%$obj291406%_
           _%nominal-types291412%_
           '5
           '#f
           '#f))
        (let* ((_%$obj291416%_ _%self291301%_)
               (_%rigid-parameters291419%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291426%_
                (let ((_%val291423%_ _%$obj291416%_)) _%val291423%_))
               (_%rigid-parameters291432%_ _%rigid-parameters291419%_))
          (##unchecked-structure-set!
           _%$obj291426%_
           _%rigid-parameters291432%_
           '6
           '#f
           '#f))
        (let* ((_%$obj291436%_ _%self291301%_)
               (_%case-dispatch291439%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291446%_
                (let ((_%val291443%_ _%$obj291436%_)) _%val291443%_))
               (_%case-dispatch291452%_ _%case-dispatch291439%_))
          (##unchecked-structure-set!
           _%$obj291446%_
           _%case-dispatch291452%_
           '7
           '#f
           '#f))
        (let* ((_%$obj291456%_ _%self291301%_)
               (_%fixed-entries291459%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291466%_
                (let ((_%val291463%_ _%$obj291456%_)) _%val291463%_))
               (_%fixed-entries291472%_ _%fixed-entries291459%_))
          (##unchecked-structure-set!
           _%$obj291466%_
           _%fixed-entries291472%_
           '8
           '#f
           '#f))
        (let* ((_%$obj291476%_ _%self291301%_)
               (_%inference-rules291479%_
                (let () (##fast-call gxc#make-inference-rules)))
               (_%$obj291486%_
                (let ((_%val291483%_ _%$obj291476%_)) _%val291483%_))
               (_%inference-rules291492%_ _%inference-rules291479%_))
          (##unchecked-structure-set!
           _%$obj291486%_
           _%inference-rules291492%_
           '9
           '#f
           '#f))
        (let* ((_%$obj291496%_ _%self291301%_)
               (_%predicates291499%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291506%_
                (let ((_%val291503%_ _%$obj291496%_)) _%val291503%_))
               (_%predicates291512%_ _%predicates291499%_))
          (##unchecked-structure-set!
           _%$obj291506%_
           _%predicates291512%_
           '10
           '#f
           '#f))
        (let* ((_%$obj291516%_ _%self291301%_)
               (_%higher-order-summaries291519%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291526%_
                (let ((_%val291523%_ _%$obj291516%_)) _%val291523%_))
               (_%higher-order-summaries291532%_
                _%higher-order-summaries291519%_))
          (##unchecked-structure-set!
           _%$obj291526%_
           _%higher-order-summaries291532%_
           '11
           '#f
           '#f))
        (let* ((_%$obj291536%_ _%self291301%_)
               (_%structural-families291539%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291546%_
                (let ((_%val291543%_ _%$obj291536%_)) _%val291543%_))
               (_%structural-families291552%_ _%structural-families291539%_))
          (##unchecked-structure-set!
           _%$obj291546%_
           _%structural-families291552%_
           '12
           '#f
           '#f))
        (let* ((_%$obj291556%_ _%self291301%_)
               (_%component-operations291559%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj291566%_
                (let ((_%val291563%_ _%$obj291556%_)) _%val291563%_))
               (_%component-operations291572%_ _%component-operations291559%_))
          (##unchecked-structure-set!
           _%$obj291566%_
           _%component-operations291572%_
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
    (lambda (_%id291151%_)
      (let ((_%$%binding291152291154%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id291151%_))))
        (if _%$%binding291152291154%_
            (let* ((_%binding291158%_ _%$%binding291152291154%_)
                   (_%$%props291160291162%_
                    (##unchecked-structure-ref _%binding291158%_ '4 '#f '#f)))
              (if _%$%props291160291162%_
                  (let ((_%props291164%_ _%$%props291160291162%_))
                    (##fast-call pgetq__0 'unchecked-entry: _%props291164%_))
                  '#f))
            '#f))))
  (define gxc#!type::t
    (let ((__tmp292920 (list))
          (__tmp292919
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!type::t
       '!type
       __tmp292920
       '(id)
       __tmp292919
       '#f)))
  (define gxc#!type?
    (let () (##fast-call __make-class-predicate gxc#!type::t)))
  (define gxc#make-!type
    (lambda _%$args291148%_
      (##apply make-instance gxc#!type::t _%$args291148%_)))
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
    (let ((__tmp292922 (list gxc#!type::t))
          (__tmp292921 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!abort::t
       '!abort
       __tmp292922
       '()
       __tmp292921
       ':init!)))
  (define gxc#!abort?
    (let () (##fast-call __make-class-predicate gxc#!abort::t)))
  (define gxc#make-!abort
    (lambda _%$args291145%_
      (##apply make-instance gxc#!abort::t _%$args291145%_)))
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
    (let ((__tmp292924 (list gxc#!type::t))
          (__tmp292923
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#!unspecified::t
       '!unspecified
       __tmp292924
       '()
       __tmp292923
       '#f)))
  (define gxc#!unspecified?
    (let () (##fast-call __make-class-predicate gxc#!unspecified::t)))
  (define gxc#make-!unspecified
    (lambda _%$args291142%_
      (##apply make-instance gxc#!unspecified::t _%$args291142%_)))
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
    (let ((__tmp292926 (list gxc#!type::t))
          (__tmp292925 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!alias::t
       '!alias
       __tmp292926
       '()
       __tmp292925
       '#f)))
  (define gxc#!alias?
    (let () (##fast-call __make-class-predicate gxc#!alias::t)))
  (define gxc#make-!alias
    (lambda _%$args291139%_
      (##apply make-instance gxc#!alias::t _%$args291139%_)))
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
    (let ((__tmp292928 (list gxc#!type::t))
          (__tmp292927 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!union::t
       '!union
       __tmp292928
       '(members)
       __tmp292927
       '#f)))
  (define gxc#!union?
    (let () (##fast-call __make-class-predicate gxc#!union::t)))
  (define gxc#make-!union
    (lambda _%$args291136%_
      (##apply make-instance gxc#!union::t _%$args291136%_)))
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
    (lambda (_%types291063%_)
      (letrec* ((_%nullable?291065%_ '#f)
                (_%add291066%_
                 (lambda (_%type291121%_ _%members291122%_)
                   (if (##structure-instance-of? _%type291121%_ 'gxc#!abort::t)
                       _%members291122%_
                       (if (##structure-instance-of?
                            _%type291121%_
                            'gxc#!union::t)
                           (let ((__tmp292929
                                  (##unchecked-structure-ref
                                   _%type291121%_
                                   '2
                                   '#f
                                   '#f)))
                             (##fast-call
                              foldl__0
                              _%add291066%_
                              _%members291122%_
                              __tmp292929))
                           (if (##structure-instance-of?
                                _%type291121%_
                                'gxc#!nullable::t)
                               (let ()
                                 (set! _%nullable?291065%_ '#t)
                                 (let ((__tmp292930
                                        (##unchecked-structure-ref
                                         _%type291121%_
                                         '2
                                         '#f
                                         '#f)))
                                   (declare (not safe))
                                   (_%add291066%_
                                    __tmp292930
                                    _%members291122%_)))
                               (if (eq? (##structure-ref
                                         _%type291121%_
                                         '1
                                         gxc#!type::t
                                         '#f)
                                        'false)
                                   (let ()
                                     (set! _%nullable?291065%_ '#t)
                                     _%members291122%_)
                                   (if (let ((__tmp292931
                                              (lambda (_%$%g291127291129%_)
                                                (gxc#!type-subtype?
                                                 _%type291121%_
                                                 _%$%g291127291129%_))))
                                         (##fast-call
                                          ormap__0
                                          __tmp292931
                                          _%members291122%_))
                                       _%members291122%_
                                       (cons _%type291121%_
                                             (filter (lambda (_%old291134%_)
                                                       (not (gxc#!type-subtype?
                                                             _%old291134%_
                                                             _%type291121%_)))
                                                     _%members291122%_))))))))))
        (if (memq gxc#unspecified-result _%types291063%_)
            gxc#unspecified-result
            (if (memq '#f _%types291063%_)
                '#f
                (let ((_%base291119%_
                       (let* ((_%$%g291070291081%_
                               (let ()
                                 (##fast-call
                                  foldl__0
                                  _%add291066%_
                                  '()
                                  _%types291063%_)))
                              (_%$%E291074291085%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%g291070291081%_
                                          '([])
                                          '([type])
                                          '(members)))
                                 '#!void)))
                         (let ((_%$%K291079291116%_
                                (lambda ()
                                  (let ((__obj292860
                                         (##structure gxc#!abort::t '#f)))
                                    (gxc#!abort:::init! __obj292860)
                                    __obj292860)))
                               (_%$%K291076291102%_
                                (lambda (_%type291100%_) _%type291100%_))
                               (_%$%K291075291091%_
                                (lambda (_%members291089%_)
                                  (##structure
                                   gxc#!union::t
                                   'union
                                   (reverse! _%members291089%_)))))
                           (let ((_%$%try-match291072291112%_
                                  (lambda ()
                                    (if (pair? _%$%g291070291081%_)
                                        (let ((_%$%tl291078291107%_
                                               (##cdr _%$%g291070291081%_))
                                              (_%$%hd291077291105%_
                                               (##car _%$%g291070291081%_)))
                                          (if (null? _%$%tl291078291107%_)
                                              (let ((_%type291110%_
                                                     _%$%hd291077291105%_))
                                                (declare (not safe))
                                                (_%$%K291076291102%_
                                                 _%type291110%_))
                                              (let ((_%members291094%_
                                                     _%$%g291070291081%_))
                                                (declare (not safe))
                                                (_%$%K291075291091%_
                                                 _%members291094%_))))
                                        (let ((_%members291094%_
                                               _%$%g291070291081%_))
                                          (declare (not safe))
                                          (_%$%K291075291091%_
                                           _%members291094%_))))))
                             (if (null? _%$%g291070291081%_)
                                 (let ((__obj292861
                                        (##structure gxc#!abort::t '#f)))
                                   (gxc#!abort:::init! __obj292861)
                                   __obj292861)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%try-match291072291112%_))))))))
                  (if _%nullable?291065%_
                      (gxc#nullable-type _%base291119%_)
                      _%base291119%_)))))))
  (define gxc#!values::t
    (let ((__tmp292933 (list gxc#!type::t))
          (__tmp292932 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!values::t
       '!values
       __tmp292933
       '(components)
       __tmp292932
       '#f)))
  (define gxc#!values?
    (let () (##fast-call __make-class-predicate gxc#!values::t)))
  (define gxc#make-!values
    (lambda _%$args291060%_
      (##apply make-instance gxc#!values::t _%$args291060%_)))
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
    (let ((__tmp292935 (list gxc#!type::t))
          (__tmp292934 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!application::t
       '!application
       __tmp292935
       '(constructor runtime arguments)
       __tmp292934
       '#f)))
  (define gxc#!application?
    (let () (##fast-call __make-class-predicate gxc#!application::t)))
  (define gxc#make-!application
    (lambda _%$args291057%_
      (##apply make-instance gxc#!application::t _%$args291057%_)))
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
    (lambda (_%components291055%_)
      (if (and (pair? _%components291055%_)
               (null? (##cdr _%components291055%_)))
          (##car _%components291055%_)
          (##structure gxc#!values::t 'values-type _%components291055%_))))
  (define gxc#!nullable::t
    (let ((__tmp292937 (list gxc#!type::t))
          (__tmp292936 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!nullable::t
       '!nullable
       __tmp292937
       '(base)
       __tmp292936
       '#f)))
  (define gxc#!nullable?
    (let () (##fast-call __make-class-predicate gxc#!nullable::t)))
  (define gxc#make-!nullable
    (lambda _%$args291052%_
      (##apply make-instance gxc#!nullable::t _%$args291052%_)))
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
    (lambda (_%type291042%_)
      (if (or (not _%type291042%_)
              (##structure-direct-instance-of?
               _%type291042%_
               'gxc#!unspecified::t))
          _%type291042%_
          (if (##structure-instance-of? _%type291042%_ 'gxc#!abort::t)
              (gxc#optimizer-resolve-class 'nullable-type 'false::t)
              (if (##structure-instance-of? _%type291042%_ 'gxc#!nullable::t)
                  _%type291042%_
                  (if (gxc#!type-subtype?
                       (gxc#optimizer-resolve-class 'nullable-type 'false::t)
                       _%type291042%_)
                      _%type291042%_
                      (##structure
                       gxc#!nullable::t
                       'nullable
                       _%type291042%_)))))))
  (define gxc#!signature::t
    (let ((__tmp292939 (list))
          (__tmp292938
           (cons (cons 'final: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!signature::t
       '!signature
       __tmp292939
       '(return effect arguments unchecked origin declared-return?)
       __tmp292938
       '#f)))
  (define gxc#!signature?
    (let () (##fast-call __make-class-predicate gxc#!signature::t)))
  (define gxc#make-!signature
    (lambda _%$args291039%_
      (##apply make-instance gxc#!signature::t _%$args291039%_)))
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
    (let ((__tmp292941 (list gxc#!type::t))
          (__tmp292940
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!procedure::t
       '!procedure
       __tmp292941
       '(signature)
       __tmp292940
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
    (lambda (_%id291017%_ _%signature291018%_)
      (let ((_%signature291027%_ _%signature291018%_))
        (##structure gxc#!procedure::t _%id291017%_ _%signature291027%_))))
  (define gxc#make-!procedure
    (lambda (_%id290986%_ _%signature290988%_)
      (let ((_%signature291005%_
             (let ((_%val290997%_ _%signature290988%_))
               (if (or (not _%val290997%_)
                       (##structure-direct-instance-of?
                        _%val290997%_
                        'gxc#!signature::t))
                   _%val290997%_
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
                        _%val290997%_))
                     '#!void)))))
        (gxc#__make-!procedure _%id290986%_ _%signature291005%_))))
  (define gxc#__!procedure-signature-set!
    (lambda (_%$obj290961%_ _%signature290962%_)
      (let* ((_%$obj290971%_ _%$obj290961%_)
             (_%signature290976%_ _%signature290962%_))
        (##unchecked-structure-set!
         _%$obj290971%_
         _%signature290976%_
         '2
         '#f
         '#f))))
  (define gxc#!procedure-signature-set!
    (lambda (_%$obj290923%_ _%signature290925%_)
      (let* ((_%$obj290938%_
              (let ((_%val290935%_ _%$obj290923%_))
                (if (##structure-instance-of? _%val290935%_ 'gxc#!procedure::t)
                    _%val290935%_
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
                         _%val290935%_))
                      '#!void))))
             (_%signature290951%_
              (let ((_%val290943%_ _%signature290925%_))
                (if (or (not _%val290943%_)
                        (##structure-direct-instance-of?
                         _%val290943%_
                         'gxc#!signature::t))
                    _%val290943%_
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
                         _%val290943%_))
                      '#!void)))))
        (gxc#__!procedure-signature-set! _%$obj290938%_ _%signature290951%_))))
  (define gxc#!class-meta::t
    (let ((__tmp292943 (list gxc#!type::t))
          (__tmp292942 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!class-meta::t
       '!class-meta
       __tmp292943
       '(class)
       __tmp292942
       ':init!)))
  (define gxc#!class-meta?
    (let () (##fast-call __make-class-predicate gxc#!class-meta::t)))
  (define gxc#make-!class-meta
    (lambda _%$args290920%_
      (##apply make-instance gxc#!class-meta::t _%$args290920%_)))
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
    (let ((__tmp292945 (list gxc#!type::t))
          (__tmp292944
           (cons (cons 'struct: '#t)
                 '((equal: . #t) (print: super precedence-list)))))
      (##fast-call
       make-class-type
       'gxc#!class::t
       '!class
       __tmp292945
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
       __tmp292944
       ':init!)))
  (define gxc#!class?
    (let () (##fast-call __make-class-predicate gxc#!class::t)))
  (define gxc#make-!class
    (lambda _%$args290917%_
      (##apply make-instance gxc#!class::t _%$args290917%_)))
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
    (lambda (_%$obj290892%_ _%methods290893%_)
      (let* ((_%$obj290902%_ _%$obj290892%_)
             (_%methods290907%_ _%methods290893%_))
        (##unchecked-structure-set!
         _%$obj290902%_
         _%methods290907%_
         '11
         '#f
         '#f))))
  (define gxc#!class-methods-set!
    (lambda (_%$obj290854%_ _%methods290856%_)
      (let* ((_%$obj290869%_
              (let ((_%val290866%_ _%$obj290854%_))
                (if (##structure-instance-of? _%val290866%_ 'gxc#!class::t)
                    _%val290866%_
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
                         _%val290866%_))
                      '#!void))))
             (_%methods290882%_
              (let ((_%val290874%_ _%methods290856%_))
                (if (or (not _%val290874%_)
                        (##structure-direct-instance-of?
                         _%val290874%_
                         'HashTable::t))
                    _%val290874%_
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
                         _%val290874%_))
                      '#!void)))))
        (gxc#__!class-methods-set! _%$obj290869%_ _%methods290882%_))))
  (define gxc#!predicate::t
    (let ((__tmp292947 (list gxc#!procedure::t))
          (__tmp292946 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!predicate::t
       '!predicate
       __tmp292947
       '()
       __tmp292946
       ':init!)))
  (define gxc#!predicate?
    (let () (##fast-call __make-class-predicate gxc#!predicate::t)))
  (define gxc#make-!predicate
    (lambda _%$args290851%_
      (##apply make-instance gxc#!predicate::t _%$args290851%_)))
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
    (lambda (_%$obj290826%_ _%signature290827%_)
      (let* ((_%$obj290836%_ _%$obj290826%_)
             (_%signature290841%_ _%signature290827%_))
        (##unchecked-structure-set!
         _%$obj290836%_
         _%signature290841%_
         '2
         '#f
         '#f))))
  (define gxc#!predicate-signature-set!
    (lambda (_%$obj290788%_ _%signature290790%_)
      (let* ((_%$obj290803%_
              (let ((_%val290800%_ _%$obj290788%_))
                (if (##structure-instance-of? _%val290800%_ 'gxc#!predicate::t)
                    _%val290800%_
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
                         _%val290800%_))
                      '#!void))))
             (_%signature290816%_
              (let ((_%val290808%_ _%signature290790%_))
                (if (or (not _%val290808%_)
                        (##structure-direct-instance-of?
                         _%val290808%_
                         'gxc#!signature::t))
                    _%val290808%_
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
                         _%val290808%_))
                      '#!void)))))
        (gxc#__!predicate-signature-set! _%$obj290803%_ _%signature290816%_))))
  (define gxc#!instance-predicate::t
    (let ((__tmp292949 (list gxc#!predicate::t))
          (__tmp292948 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!instance-predicate::t
       '!instance-predicate
       __tmp292949
       '()
       __tmp292948
       ':init!)))
  (define gxc#!instance-predicate?
    (let () (##fast-call __make-class-predicate gxc#!instance-predicate::t)))
  (define gxc#make-!instance-predicate
    (lambda _%$args290785%_
      (##apply make-instance gxc#!instance-predicate::t _%$args290785%_)))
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
    (lambda (_%$obj290760%_ _%signature290761%_)
      (let* ((_%$obj290770%_ _%$obj290760%_)
             (_%signature290775%_ _%signature290761%_))
        (##unchecked-structure-set!
         _%$obj290770%_
         _%signature290775%_
         '2
         '#f
         '#f))))
  (define gxc#!instance-predicate-signature-set!
    (lambda (_%$obj290722%_ _%signature290724%_)
      (let* ((_%$obj290737%_
              (let ((_%val290734%_ _%$obj290722%_))
                (if (##structure-instance-of?
                     _%val290734%_
                     'gxc#!instance-predicate::t)
                    _%val290734%_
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
                         _%val290734%_))
                      '#!void))))
             (_%signature290750%_
              (let ((_%val290742%_ _%signature290724%_))
                (if (or (not _%val290742%_)
                        (##structure-direct-instance-of?
                         _%val290742%_
                         'gxc#!signature::t))
                    _%val290742%_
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
                         _%val290742%_))
                      '#!void)))))
        (gxc#__!instance-predicate-signature-set!
         _%$obj290737%_
         _%signature290750%_))))
  (define gxc#!interface-satisfiability-predicate::t
    (let ((__tmp292951 (list gxc#!procedure::t))
          (__tmp292950 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!interface-satisfiability-predicate::t
       '!interface-satisfiability-predicate
       __tmp292951
       '()
       __tmp292950
       ':init!)))
  (define gxc#!interface-satisfiability-predicate?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#!interface-satisfiability-predicate::t)))
  (define gxc#make-!interface-satisfiability-predicate
    (lambda _%$args290719%_
      (##apply make-instance
               gxc#!interface-satisfiability-predicate::t
               _%$args290719%_)))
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
    (lambda (_%$obj290694%_ _%signature290695%_)
      (let* ((_%$obj290704%_ _%$obj290694%_)
             (_%signature290709%_ _%signature290695%_))
        (##unchecked-structure-set!
         _%$obj290704%_
         _%signature290709%_
         '2
         '#f
         '#f))))
  (define gxc#!interface-satisfiability-predicate-signature-set!
    (lambda (_%$obj290656%_ _%signature290658%_)
      (let* ((_%$obj290671%_
              (let ((_%val290668%_ _%$obj290656%_))
                (if (##structure-instance-of?
                     _%val290668%_
                     'gxc#!interface-satisfiability-predicate::t)
                    _%val290668%_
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
                         _%val290668%_))
                      '#!void))))
             (_%signature290684%_
              (let ((_%val290676%_ _%signature290658%_))
                (if (or (not _%val290676%_)
                        (##structure-direct-instance-of?
                         _%val290676%_
                         'gxc#!signature::t))
                    _%val290676%_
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
                         _%val290676%_))
                      '#!void)))))
        (gxc#__!interface-satisfiability-predicate-signature-set!
         _%$obj290671%_
         _%signature290684%_))))
  (define gxc#!constructor::t
    (let ((__tmp292953 (list gxc#!procedure::t))
          (__tmp292952 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!constructor::t
       '!constructor
       __tmp292953
       '()
       __tmp292952
       ':init!)))
  (define gxc#!constructor?
    (let () (##fast-call __make-class-predicate gxc#!constructor::t)))
  (define gxc#make-!constructor
    (lambda _%$args290653%_
      (##apply make-instance gxc#!constructor::t _%$args290653%_)))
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
    (lambda (_%$obj290628%_ _%signature290629%_)
      (let* ((_%$obj290638%_ _%$obj290628%_)
             (_%signature290643%_ _%signature290629%_))
        (##unchecked-structure-set!
         _%$obj290638%_
         _%signature290643%_
         '2
         '#f
         '#f))))
  (define gxc#!constructor-signature-set!
    (lambda (_%$obj290590%_ _%signature290592%_)
      (let* ((_%$obj290605%_
              (let ((_%val290602%_ _%$obj290590%_))
                (if (##structure-instance-of?
                     _%val290602%_
                     'gxc#!constructor::t)
                    _%val290602%_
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
                         _%val290602%_))
                      '#!void))))
             (_%signature290618%_
              (let ((_%val290610%_ _%signature290592%_))
                (if (or (not _%val290610%_)
                        (##structure-direct-instance-of?
                         _%val290610%_
                         'gxc#!signature::t))
                    _%val290610%_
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
                         _%val290610%_))
                      '#!void)))))
        (gxc#__!constructor-signature-set!
         _%$obj290605%_
         _%signature290618%_))))
  (define gxc#!accessor::t
    (let ((__tmp292955 (list gxc#!procedure::t))
          (__tmp292954 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!accessor::t
       '!accessor
       __tmp292955
       '(slot checked?)
       __tmp292954
       ':init!)))
  (define gxc#!accessor?
    (let () (##fast-call __make-class-predicate gxc#!accessor::t)))
  (define gxc#make-!accessor
    (lambda _%$args290587%_
      (##apply make-instance gxc#!accessor::t _%$args290587%_)))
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
    (lambda (_%$obj290562%_ _%signature290563%_)
      (let* ((_%$obj290572%_ _%$obj290562%_)
             (_%signature290577%_ _%signature290563%_))
        (##unchecked-structure-set!
         _%$obj290572%_
         _%signature290577%_
         '2
         '#f
         '#f))))
  (define gxc#!accessor-signature-set!
    (lambda (_%$obj290524%_ _%signature290526%_)
      (let* ((_%$obj290539%_
              (let ((_%val290536%_ _%$obj290524%_))
                (if (##structure-instance-of? _%val290536%_ 'gxc#!accessor::t)
                    _%val290536%_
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
                         _%val290536%_))
                      '#!void))))
             (_%signature290552%_
              (let ((_%val290544%_ _%signature290526%_))
                (if (or (not _%val290544%_)
                        (##structure-direct-instance-of?
                         _%val290544%_
                         'gxc#!signature::t))
                    _%val290544%_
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
                         _%val290544%_))
                      '#!void)))))
        (gxc#__!accessor-signature-set! _%$obj290539%_ _%signature290552%_))))
  (define gxc#!mutator::t
    (let ((__tmp292957 (list gxc#!procedure::t))
          (__tmp292956 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!mutator::t
       '!mutator
       __tmp292957
       '(slot checked?)
       __tmp292956
       ':init!)))
  (define gxc#!mutator?
    (let () (##fast-call __make-class-predicate gxc#!mutator::t)))
  (define gxc#make-!mutator
    (lambda _%$args290521%_
      (##apply make-instance gxc#!mutator::t _%$args290521%_)))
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
    (lambda (_%$obj290496%_ _%signature290497%_)
      (let* ((_%$obj290506%_ _%$obj290496%_)
             (_%signature290511%_ _%signature290497%_))
        (##unchecked-structure-set!
         _%$obj290506%_
         _%signature290511%_
         '2
         '#f
         '#f))))
  (define gxc#!mutator-signature-set!
    (lambda (_%$obj290458%_ _%signature290460%_)
      (let* ((_%$obj290473%_
              (let ((_%val290470%_ _%$obj290458%_))
                (if (##structure-instance-of? _%val290470%_ 'gxc#!mutator::t)
                    _%val290470%_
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
                         _%val290470%_))
                      '#!void))))
             (_%signature290486%_
              (let ((_%val290478%_ _%signature290460%_))
                (if (or (not _%val290478%_)
                        (##structure-direct-instance-of?
                         _%val290478%_
                         'gxc#!signature::t))
                    _%val290478%_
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
                         _%val290478%_))
                      '#!void)))))
        (gxc#__!mutator-signature-set! _%$obj290473%_ _%signature290486%_))))
  (define gxc#!fn::t
    (let ((__tmp292959 (list gxc#!procedure::t))
          (__tmp292958 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn::t
       '!fn
       __tmp292959
       '(arms verified?)
       __tmp292958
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
    (lambda (_%id290434%_
             _%signature290435%_
             _%arms290436%_
             _%verified?290437%_)
      (let ((_%signature290446%_ _%signature290435%_))
        (##structure
         gxc#!fn::t
         _%id290434%_
         _%signature290446%_
         _%arms290436%_
         _%verified?290437%_))))
  (define gxc#make-!fn
    (lambda (_%id290399%_
             _%signature290401%_
             _%arms290402%_
             _%verified?290404%_)
      (let ((_%signature290422%_
             (let ((_%val290414%_ _%signature290401%_))
               (if (or (not _%val290414%_)
                       (##structure-direct-instance-of?
                        _%val290414%_
                        'gxc#!signature::t))
                   _%val290414%_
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
                        _%val290414%_))
                     '#!void)))))
        (gxc#__make-!fn
         _%id290399%_
         _%signature290422%_
         _%arms290402%_
         _%verified?290404%_))))
  (define gxc#__!fn-signature-set!
    (lambda (_%$obj290374%_ _%signature290375%_)
      (let* ((_%$obj290384%_ _%$obj290374%_)
             (_%signature290389%_ _%signature290375%_))
        (##unchecked-structure-set!
         _%$obj290384%_
         _%signature290389%_
         '2
         '#f
         '#f))))
  (define gxc#!fn-signature-set!
    (lambda (_%$obj290336%_ _%signature290338%_)
      (let* ((_%$obj290351%_
              (let ((_%val290348%_ _%$obj290336%_))
                (if (##structure-instance-of? _%val290348%_ 'gxc#!fn::t)
                    _%val290348%_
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
                         _%val290348%_))
                      '#!void))))
             (_%signature290364%_
              (let ((_%val290356%_ _%signature290338%_))
                (if (or (not _%val290356%_)
                        (##structure-direct-instance-of?
                         _%val290356%_
                         'gxc#!signature::t))
                    _%val290356%_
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
                         _%val290356%_))
                      '#!void)))))
        (gxc#__!fn-signature-set! _%$obj290351%_ _%signature290364%_))))
  (define gxc#!fn-arm::t
    (let ((__tmp292961 (list))
          (__tmp292960 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn-arm::t
       '!fn-arm
       __tmp292961
       '(minimum positional rest keywords other-keys? result)
       __tmp292960
       '#f)))
  (define gxc#!fn-arm?
    (let () (##fast-call __make-class-predicate gxc#!fn-arm::t)))
  (define gxc#make-!fn-arm
    (lambda _%$args290333%_
      (##apply make-instance gxc#!fn-arm::t _%$args290333%_)))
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
    (let ((__tmp292963 (list gxc#!type::t))
          (__tmp292962 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!parameter::t
       '!parameter
       __tmp292963
       '()
       __tmp292962
       '#f)))
  (define gxc#!parameter?
    (let () (##fast-call __make-class-predicate gxc#!parameter::t)))
  (define gxc#make-!parameter
    (lambda _%$args290330%_
      (##apply make-instance gxc#!parameter::t _%$args290330%_)))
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
    (let ((__tmp292965 (list gxc#!procedure::t))
          (__tmp292964 (cons (cons 'struct: '#t) '((equal: comparison-key)))))
      (##fast-call
       make-class-type
       'gxc#!forall::t
       '!forall
       __tmp292965
       '(parameters body comparison-key)
       __tmp292964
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
    (lambda (_%id290305%_
             _%signature290306%_
             _%parameters290307%_
             _%body290308%_
             _%comparison-key290309%_)
      (let ((_%signature290318%_ _%signature290306%_))
        (##structure
         gxc#!forall::t
         _%id290305%_
         _%signature290318%_
         _%parameters290307%_
         _%body290308%_
         _%comparison-key290309%_))))
  (define gxc#make-!forall
    (lambda (_%id290268%_
             _%signature290270%_
             _%parameters290271%_
             _%body290273%_
             _%comparison-key290275%_)
      (let ((_%signature290293%_
             (let ((_%val290285%_ _%signature290270%_))
               (if (or (not _%val290285%_)
                       (##structure-direct-instance-of?
                        _%val290285%_
                        'gxc#!signature::t))
                   _%val290285%_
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
                        _%val290285%_))
                     '#!void)))))
        (gxc#__make-!forall
         _%id290268%_
         _%signature290293%_
         _%parameters290271%_
         _%body290273%_
         _%comparison-key290275%_))))
  (define gxc#__!forall-signature-set!
    (lambda (_%$obj290243%_ _%signature290244%_)
      (let* ((_%$obj290253%_ _%$obj290243%_)
             (_%signature290258%_ _%signature290244%_))
        (##unchecked-structure-set!
         _%$obj290253%_
         _%signature290258%_
         '2
         '#f
         '#f))))
  (define gxc#!forall-signature-set!
    (lambda (_%$obj290205%_ _%signature290207%_)
      (let* ((_%$obj290220%_
              (let ((_%val290217%_ _%$obj290205%_))
                (if (##structure-instance-of? _%val290217%_ 'gxc#!forall::t)
                    _%val290217%_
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
                         _%val290217%_))
                      '#!void))))
             (_%signature290233%_
              (let ((_%val290225%_ _%signature290207%_))
                (if (or (not _%val290225%_)
                        (##structure-direct-instance-of?
                         _%val290225%_
                         'gxc#!signature::t))
                    _%val290225%_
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
                         _%val290225%_))
                      '#!void)))))
        (gxc#__!forall-signature-set! _%$obj290220%_ _%signature290233%_))))
  (define gxc#map-fn-type-operands__%
    (lambda (_%transform290069%_ _%arm290070%_ _%transform-result290071%_)
      (let* ((_%$%arm290072290089%_ _%arm290070%_)
             (_%$%E290074290092%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%arm290072290089%_
                         '([minimum
                            positional
                            rest
                            keywords
                            other-keys?
                            result])))
                '#!void))
             (_%$%K290075290148%_
              (lambda (_%result290095%_
                       _%other-keys?290096%_
                       _%keywords290097%_
                       _%rest290098%_
                       _%positional290099%_
                       _%minimum290100%_)
                (cons _%minimum290100%_
                      (cons (map _%transform290069%_ _%positional290099%_)
                            (cons (if _%rest290098%_
                                      (_%transform290069%_ _%rest290098%_)
                                      '#f)
                                  (cons (map (lambda (_%entry290102%_)
                                               (let* ((_%$%entry290103290114%_
                                                       _%entry290102%_)
                                                      (_%$%E290105290117%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%entry290103290114%_
                          '([key required? type])))
                 '#!void))
              (_%$%K290106290124%_
               (lambda (_%type290120%_ _%required?290121%_ _%key290122%_)
                 (cons _%key290122%_
                       (cons _%required?290121%_
                             (cons (_%transform290069%_ _%type290120%_)
                                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%entry290103290114%_)
                                                     (let ((_%$%hd290107290127%_
                                                            (##car _%$%entry290103290114%_))
                                                           (_%$%tl290108290129%_
                                                            (##cdr _%$%entry290103290114%_)))
                                                       (let ((_%key290132%_
                                                              _%$%hd290107290127%_))
                                                         (if (pair? _%$%tl290108290129%_)
                                                             (let ((_%$%hd290109290134%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl290108290129%_))
                           (_%$%tl290110290136%_ (##cdr _%$%tl290108290129%_)))
                       (let ((_%required?290139%_ _%$%hd290109290134%_))
                         (if (pair? _%$%tl290110290136%_)
                             (let ((_%$%hd290111290141%_
                                    (##car _%$%tl290110290136%_))
                                   (_%$%tl290112290143%_
                                    (##cdr _%$%tl290110290136%_)))
                               (let ((_%type290146%_ _%$%hd290111290141%_))
                                 (if (null? _%$%tl290112290143%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K290106290124%_
                                        _%type290146%_
                                        _%required?290139%_
                                        _%key290132%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E290105290117%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E290105290117%_)))))
                     (let () (declare (not safe)) (_%$%E290105290117%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E290105290117%_)))))
                                             _%keywords290097%_)
                                        (cons _%other-keys?290096%_
                                              (cons (if _%result290095%_
                                                        (_%transform-result290071%_
                                                         _%result290095%_)
                                                        '#f)
                                                    '())))))))))
        (if (pair? _%$%arm290072290089%_)
            (let ((_%$%hd290076290151%_ (##car _%$%arm290072290089%_))
                  (_%$%tl290077290153%_ (##cdr _%$%arm290072290089%_)))
              (let ((_%minimum290156%_ _%$%hd290076290151%_))
                (if (pair? _%$%tl290077290153%_)
                    (let ((_%$%hd290078290158%_ (##car _%$%tl290077290153%_))
                          (_%$%tl290079290160%_ (##cdr _%$%tl290077290153%_)))
                      (let ((_%positional290163%_ _%$%hd290078290158%_))
                        (if (pair? _%$%tl290079290160%_)
                            (let ((_%$%hd290080290165%_
                                   (##car _%$%tl290079290160%_))
                                  (_%$%tl290081290167%_
                                   (##cdr _%$%tl290079290160%_)))
                              (let ((_%rest290170%_ _%$%hd290080290165%_))
                                (if (pair? _%$%tl290081290167%_)
                                    (let ((_%$%hd290082290172%_
                                           (##car _%$%tl290081290167%_))
                                          (_%$%tl290083290174%_
                                           (##cdr _%$%tl290081290167%_)))
                                      (let ((_%keywords290177%_
                                             _%$%hd290082290172%_))
                                        (if (pair? _%$%tl290083290174%_)
                                            (let ((_%$%hd290084290179%_
                                                   (##car _%$%tl290083290174%_))
                                                  (_%$%tl290085290181%_
                                                   (##cdr _%$%tl290083290174%_)))
                                              (let ((_%other-keys?290184%_
                                                     _%$%hd290084290179%_))
                                                (if (pair? _%$%tl290085290181%_)
                                                    (let ((_%$%hd290086290186%_
                                                           (##car _%$%tl290085290181%_))
                                                          (_%$%tl290087290188%_
                                                           (##cdr _%$%tl290085290181%_)))
                                                      (let ((_%result290191%_
                                                             _%$%hd290086290186%_))
                                                        (if (null? _%$%tl290087290188%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%K290075290148%_
                                                               _%result290191%_
                                                               _%other-keys?290184%_
                                                               _%keywords290177%_
                                                               _%rest290170%_
                                                               _%positional290163%_
                                                               _%minimum290156%_))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%E290074290092%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E290074290092%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E290074290092%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E290074290092%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%E290074290092%_)))))
                    (let () (declare (not safe)) (_%$%E290074290092%_)))))
            (let () (declare (not safe)) (_%$%E290074290092%_))))))
  (define gxc#map-fn-type-operands__0
    (lambda (_%transform290196%_ _%arm290197%_)
      (let ((_%transform-result290199%_ _%transform290196%_))
        (gxc#map-fn-type-operands__%
         _%transform290196%_
         _%arm290197%_
         _%transform-result290199%_))))
  (define gxc#map-fn-type-operands
    (lambda (_g292966_ _g292967_ #!optional (_g292968_ '#!missing-argument))
      (cond ((##eq? _g292968_ '#!missing-argument)
             (gxc#map-fn-type-operands__0 _g292966_ _g292967_))
            (else
             (gxc#map-fn-type-operands__% _g292966_ _g292967_ _g292968_)))))
  (define gxc#map-signature-type
    (lambda (_%transform289959%_ _%expr289960%_)
      (let* ((_%$%expr289961289981%_ _%expr289960%_)
             (_%$%else289965289989%_ (lambda () _%expr289960%_)))
        (let ((_%$%K289973290044%_
               (lambda (_%args290040%_ _%runtime290041%_ _%name290042%_)
                 (cons 'application
                       (cons _%name290042%_
                             (cons (_%transform289959%_ _%runtime290041%_)
                                   (map _%transform289959%_
                                        _%args290040%_))))))
              (_%$%K289970290023%_
               (lambda (_%arms290016%_ _%tag290017%_)
                 (cons _%tag290017%_
                       (map (lambda (_%$%g290018290020%_)
                              (gxc#map-fn-type-operands__0
                               _%transform289959%_
                               _%$%g290018290020%_))
                            _%arms290016%_))))
              (_%$%K289967289996%_
               (lambda (_%types289993%_ _%tag289994%_)
                 (cons _%tag289994%_
                       (map _%transform289959%_ _%types289993%_)))))
          (let ((_%__match292327292328%_
                 (lambda (_%$%hd289971290026%_ _%$%tl289972290028%_)
                   (if (##eq? _%$%hd289971290026%_ 'verified-fn)
                       (let ((_%tag290031%_ _%$%hd289971290026%_)
                             (_%arms290035%_ _%$%tl289972290028%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K289970290023%_ _%arms290035%_ _%tag290031%_)))
                       (if (memq _%$%hd289971290026%_
                                 '(union nullable values refined soft repeat))
                           (let ((_%tag290004%_ _%$%hd289971290026%_)
                                 (_%types290010%_ _%$%tl289972290028%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K289967289996%_
                                _%types290010%_
                                _%tag290004%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else289965289989%_)))))))
            (if (pair? _%$%expr289961289981%_)
                (let ((_%$%tl289975290049%_ (##cdr _%$%expr289961289981%_))
                      (_%$%hd289974290047%_ (##car _%$%expr289961289981%_)))
                  (if (##eq? _%$%hd289974290047%_ 'application)
                      (if (pair? _%$%tl289975290049%_)
                          (let ((_%$%tl289977290054%_
                                 (##cdr _%$%tl289975290049%_))
                                (_%$%hd289976290052%_
                                 (##car _%$%tl289975290049%_)))
                            (if (pair? _%$%tl289977290054%_)
                                (let ((_%$%tl289979290061%_
                                       (##cdr _%$%tl289977290054%_))
                                      (_%$%hd289978290059%_
                                       (##car _%$%tl289977290054%_)))
                                  (let ((_%name290057%_ _%$%hd289976290052%_)
                                        (_%runtime290064%_
                                         _%$%hd289978290059%_)
                                        (_%args290066%_ _%$%tl289979290061%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289973290044%_
                                       _%args290066%_
                                       _%runtime290064%_
                                       _%name290057%_))))
                                (if (memq _%$%hd289974290047%_
                                          '(union nullable
                                                  values
                                                  refined
                                                  soft
                                                  repeat))
                                    (let ((_%tag290004%_ _%$%hd289974290047%_)
                                          (_%types290010%_
                                           _%$%tl289975290049%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K289967289996%_
                                         _%types290010%_
                                         _%tag290004%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else289965289989%_)))))
                          (if (memq _%$%hd289974290047%_
                                    '(union nullable
                                            values
                                            refined
                                            soft
                                            repeat))
                              (let ((_%tag290004%_ _%$%hd289974290047%_)
                                    (_%types290010%_ _%$%tl289975290049%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K289967289996%_
                                   _%types290010%_
                                   _%tag290004%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else289965289989%_))))
                      (if (##eq? _%$%hd289974290047%_ 'fn)
                          (let ((_%tag290031%_ _%$%hd289974290047%_)
                                (_%arms290033%_ _%$%tl289975290049%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K289970290023%_
                               _%arms290033%_
                               _%tag290031%_)))
                          (_%__match292327292328%_
                           _%$%hd289974290047%_
                           _%$%tl289975290049%_))))
                (let () (declare (not safe)) (_%$%else289965289989%_))))))))
  (define gxc#read-quantified-type
    (lambda (_%where289839%_ _%expr289840%_)
      (letrec ((_%read-type289842%_
                (lambda (_%expr289844%_ _%scopes289845%_)
                  (let* ((_%$%expr289846289872%_ _%expr289844%_)
                         (_%$%else289850289884%_
                          (lambda ()
                            (gxc#map-signature-type
                             (lambda (_%$%g289879289881%_)
                               (let ()
                                 (declare (not safe))
                                 (_%read-type289842%_
                                  _%$%g289879289881%_
                                  _%scopes289845%_)))
                             _%expr289844%_))))
                    (let ((_%$%K289862289934%_
                           (lambda (_%body289927%_ _%count289928%_)
                             (if (and (fixnum? _%count289928%_)
                                      (##fxpositive? _%count289928%_))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Expected a positive type parameter count"
                                    _%where289839%_
                                    _%expr289844%_)))
                             (let ((_%parameters289932%_
                                    (map (lambda (_%_289930%_)
                                           (##structure
                                            gxc#!parameter::t
                                            (##gensym 'parameter)))
                                         (##iota _%count289928%_))))
                               (gxc#make-quantified-type
                                _%parameters289932%_
                                (let ((__tmp292969
                                       (cons _%parameters289932%_
                                             _%scopes289845%_)))
                                  (declare (not safe))
                                  (_%read-type289842%_
                                   _%body289927%_
                                   __tmp292969))))))
                          (_%$%K289855289902%_
                           (lambda (_%index289899%_ _%depth289900%_)
                             (if (and (fixnum? _%depth289900%_)
                                      (##fx<= '0 _%depth289900%_)
                                      (##fx< _%depth289900%_
                                             (length _%scopes289845%_))
                                      (fixnum? _%index289899%_)
                                      (##fx<= '0 _%index289899%_)
                                      (##fx< _%index289899%_
                                             (length (list-ref
                                                      _%scopes289845%_
                                                      _%depth289900%_))))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Type parameter is outside its binder"
                                    _%where289839%_
                                    _%expr289844%_)))
                             (list-ref
                              (list-ref _%scopes289845%_ _%depth289900%_)
                              _%index289899%_)))
                          (_%$%K289852289889%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gxc#raise-compile-error
                                '"Malformed quantified type"
                                _%where289839%_
                                _%expr289844%_)))))
                      (if (pair? _%$%expr289846289872%_)
                          (let ((_%$%tl289864289939%_
                                 (##cdr _%$%expr289846289872%_))
                                (_%$%hd289863289937%_
                                 (##car _%$%expr289846289872%_)))
                            (if (##eq? _%$%hd289863289937%_ 'forall)
                                (if (pair? _%$%tl289864289939%_)
                                    (let ((_%$%tl289866289944%_
                                           (##cdr _%$%tl289864289939%_))
                                          (_%$%hd289865289942%_
                                           (##car _%$%tl289864289939%_)))
                                      (if (pair? _%$%tl289866289944%_)
                                          (let ((_%$%tl289868289951%_
                                                 (##cdr _%$%tl289866289944%_))
                                                (_%$%hd289867289949%_
                                                 (##car _%$%tl289866289944%_)))
                                            (if (pair? _%$%hd289867289949%_)
                                                (let ((_%$%hd289869289956%_
                                                       (##car _%$%hd289867289949%_)))
                                                  (if (##eq? _%$%hd289869289956%_
                                                             'fn)
                                                      (if (null? _%$%tl289868289951%_)
                                                          (let ((_%count289947%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd289865289942%_)
                        (_%body289954%_ _%$%hd289867289949%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K289862289934%_ _%body289954%_ _%count289947%_)))
                  (let () (declare (not safe)) (_%$%K289852289889%_)))
              (let () (declare (not safe)) (_%$%K289852289889%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K289852289889%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K289852289889%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K289852289889%_)))
                                (if (##eq? _%$%hd289863289937%_ 'parameter)
                                    (if (pair? _%$%tl289864289939%_)
                                        (let ((_%$%tl289859289912%_
                                               (##cdr _%$%tl289864289939%_))
                                              (_%$%hd289858289910%_
                                               (##car _%$%tl289864289939%_)))
                                          (if (pair? _%$%tl289859289912%_)
                                              (let ((_%$%tl289861289919%_
                                                     (##cdr _%$%tl289859289912%_))
                                                    (_%$%hd289860289917%_
                                                     (##car _%$%tl289859289912%_)))
                                                (if (null? _%$%tl289861289919%_)
                                                    (let ((_%depth289915%_
                                                           _%$%hd289858289910%_)
                                                          (_%index289922%_
                                                           _%$%hd289860289917%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K289855289902%_
                                                         _%index289922%_
                                                         _%depth289915%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K289852289889%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K289852289889%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K289852289889%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else289850289884%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%else289850289884%_))))))))
        (let ()
          (declare (not safe))
          (_%read-type289842%_ _%expr289840%_ '())))))
  (define gxc#parameter-reference
    (lambda (_%parameter289787%_ _%scopes289788%_)
      (let _%loop289790%_ ((_%scopes289792%_ _%scopes289788%_)
                           (_%depth289793%_ '0))
        (let* ((_%$%scopes289794289803%_ _%scopes289792%_)
               (_%$%E289797289807%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%scopes289794289803%_
                           '([parameters . outer])
                           '([])))
                  '#!void)))
          (let ((_%$%K289799289827%_
                 (lambda (_%outer289818%_ _%parameters289819%_)
                   (let ((_%$e289821%_
                          (memq _%parameter289787%_ _%parameters289819%_)))
                     (if _%$e289821%_
                         (let ((_%tail289824%_ _%$e289821%_))
                           (cons 'parameter
                                 (cons _%depth289793%_
                                       (cons (let ((_g292294_
                                                    (length _%parameters289819%_))
                                                   (_g292295_
                                                    (length _%tail289824%_)))
                                               (let ((_g292296_
                                                      (##fx-? _g292294_
                                                              _g292295_)))
                                                 (if _g292296_
                                                     _g292296_
                                                     (- _g292294_ _g292295_))))
                                             '()))))
                         (let ((__tmp292970 (fx+ _%depth289793%_ '1)))
                           (declare (not safe))
                           (_%loop289790%_ _%outer289818%_ __tmp292970))))))
                (_%$%K289798289812%_ (lambda () '#f)))
            (let ((_%$%try-match289796289815%_
                   (lambda ()
                     (if (null? _%$%scopes289794289803%_)
                         (let () (declare (not safe)) (_%$%K289798289812%_))
                         (let ()
                           (declare (not safe))
                           (_%$%E289797289807%_))))))
              (if (pair? _%$%scopes289794289803%_)
                  (let ((_%$%tl289801289832%_ (##cdr _%$%scopes289794289803%_))
                        (_%$%hd289800289830%_
                         (##car _%$%scopes289794289803%_)))
                    (let ((_%parameters289835%_ _%$%hd289800289830%_)
                          (_%outer289837%_ _%$%tl289801289832%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K289799289827%_
                         _%outer289837%_
                         _%parameters289835%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match289796289815%_)))))))))
  (define gxc#write-quantified-type__%
    (lambda (_%type289754%_ _%local?289755%_)
      (letrec ((_%write-type289757%_
                (lambda (_%expr289759%_ _%scopes289760%_)
                  (if (##structure-instance-of? _%expr289759%_ 'gxc#!forall::t)
                      (let ((_%parameters289763%_
                             (##unchecked-structure-ref
                              _%expr289759%_
                              '3
                              '#f
                              '#f)))
                        (cons 'forall
                              (cons (length _%parameters289763%_)
                                    (cons (let ((__tmp292972
                                                 (##unchecked-structure-ref
                                                  _%expr289759%_
                                                  '4
                                                  '#f
                                                  '#f))
                                                (__tmp292971
                                                 (cons _%parameters289763%_
                                                       _%scopes289760%_)))
                                            (declare (not safe))
                                            (_%write-type289757%_
                                             __tmp292972
                                             __tmp292971))
                                          '()))))
                      (if (##structure-instance-of?
                           _%expr289759%_
                           'gxc#!parameter::t)
                          (let ((_%$e289766%_
                                 (gxc#parameter-reference
                                  _%expr289759%_
                                  _%scopes289760%_)))
                            (if _%$e289766%_
                                _%$e289766%_
                                (let ((_%$e289769%_
                                       (if _%local?289755%_
                                           _%expr289759%_
                                           '#f)))
                                  (if _%$e289769%_
                                      _%$e289769%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#raise-compile-error
                                         '"Cannot publish a free type parameter"
                                         _%expr289759%_))))))
                          (gxc#map-signature-type
                           (lambda (_%$%g289772289774%_)
                             (let ()
                               (declare (not safe))
                               (_%write-type289757%_
                                _%$%g289772289774%_
                                _%scopes289760%_)))
                           _%expr289759%_))))))
        (let ()
          (declare (not safe))
          (_%write-type289757%_ _%type289754%_ '())))))
  (define gxc#write-quantified-type__0
    (lambda (_%type289780%_)
      (let ((_%local?289782%_ '#f))
        (gxc#write-quantified-type__% _%type289780%_ _%local?289782%_))))
  (define gxc#write-quantified-type
    (lambda (_g292973_ #!optional (_g292974_ '#!missing-argument))
      (cond ((##eq? _g292974_ '#!missing-argument)
             (gxc#write-quantified-type__0 _g292973_))
            (else (gxc#write-quantified-type__% _g292973_ _g292974_)))))
  (define gxc#make-quantified-type
    (lambda (_%parameters289712%_ _%body289713%_)
      (let ((_%type289750%_
             (let* ((_%id289715%_ 'procedure)
                    (_%signature289718%_ '#f)
                    (_%parameters289721%_ _%parameters289712%_)
                    (_%body289724%_ _%body289713%_)
                    (_%comparison-key289727%_ '#f)
                    (_%signature289739%_ _%signature289718%_))
               (gxc#__make-!forall
                _%id289715%_
                _%signature289739%_
                _%parameters289721%_
                _%body289724%_
                _%comparison-key289727%_))))
        (##unchecked-structure-set!
         _%type289750%_
         (gxc#write-quantified-type__% _%type289750%_ '#t)
         '5
         '#f
         '#f)
        _%type289750%_)))
  (define gxc#repeated-input?
    (lambda (_%term289710%_)
      (if (pair? _%term289710%_) (eq? (##car _%term289710%_) 'repeat) '#f)))
  (define gxc#__variadic-quantified-type?
    (lambda (_%type289687%_)
      (let ((_%type289696%_ _%type289687%_))
        (let ((__tmp292976
               (lambda (_%arm289708%_)
                 (let ((__tmp292977 (cadr _%arm289708%_)))
                   (##fast-call ormap__0 gxc#repeated-input? __tmp292977))))
              (__tmp292975
               (cdr (##unchecked-structure-ref _%type289696%_ '4 '#f '#f))))
          (##fast-call ormap__0 __tmp292976 __tmp292975)))))
  (define gxc#variadic-quantified-type?
    (lambda (_%type289666%_)
      (let ((_%type289675%_ _%type289666%_))
        (gxc#__variadic-quantified-type? _%type289675%_))))
  (define gxc#__expand-variadic-arm
    (lambda (_%arm289516%_ _%parameter289517%_ _%count289518%_)
      (let ((_%arm289527%_ _%arm289516%_))
        (letrec* ((_%positions289539%_
                   (map (lambda (_%_289664%_)
                          (##structure
                           gxc#!parameter::t
                           (##gensym 'parameter)))
                        (iota _%count289518%_)))
                  (_%expand289542%_
                   (lambda (_%type289632%_)
                     (let* ((_%$%type289633289641%_ _%type289632%_)
                            (_%$%else289635289649%_
                             (lambda ()
                               (gxc#map-signature-type
                                _%expand289542%_
                                _%type289632%_)))
                            (_%$%K289637289654%_
                             (lambda (_%arms289652%_)
                               (cons 'fn
                                     (map _%expand-arm289544%_
                                          _%arms289652%_)))))
                       (if (pair? _%$%type289633289641%_)
                           (let ((_%$%hd289638289657%_
                                  (##car _%$%type289633289641%_))
                                 (_%$%tl289639289659%_
                                  (##cdr _%$%type289633289641%_)))
                             (if (##eq? _%$%hd289638289657%_ 'fn)
                                 (let ((_%arms289662%_ _%$%tl289639289659%_))
                                   (declare (not safe))
                                   (_%$%K289637289654%_ _%arms289662%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else289635289649%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%else289635289649%_))))))
                  (_%expand-input289543%_
                   (lambda (_%input289622%_ _%rest289623%_)
                     (if (gxc#repeated-input? _%input289622%_)
                         (let ((__tmp292978
                                (lambda (_%position289625%_ _%tail289626%_)
                                  (letrec ((_%subst289628%_
                                            (lambda (_%type289630%_)
                                              (if (eq? _%type289630%_
                                                       _%parameter289517%_)
                                                  _%position289625%_
                                                  (gxc#map-signature-type
                                                   _%subst289628%_
                                                   _%type289630%_)))))
                                    (cons (let ((__tmp292979
                                                 (cadr _%input289622%_)))
                                            (declare (not safe))
                                            (_%subst289628%_ __tmp292979))
                                          _%tail289626%_)))))
                           (##fast-call
                            foldr__0
                            __tmp292978
                            _%rest289623%_
                            _%positions289539%_))
                         (cons (let ()
                                 (declare (not safe))
                                 (_%expand289542%_ _%input289622%_))
                               _%rest289623%_))))
                  (_%expand-arm289544%_
                   (lambda (_%fields289546%_)
                     (let* ((_%$%fields289547289564%_ _%fields289546%_)
                            (_%$%E289549289567%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%fields289547289564%_
                                        '([minimum
                                           inputs
                                           rest
                                           keys
                                           others?
                                           result])))
                               '#!void))
                            (_%$%K289550289577%_
                             (lambda (_%result289570%_
                                      _%others?289571%_
                                      _%keys289572%_
                                      _%rest289573%_
                                      _%inputs289574%_
                                      _%minimum289575%_)
                               (cons (if (let ()
                                           (##fast-call
                                            ormap__0
                                            gxc#repeated-input?
                                            _%inputs289574%_))
                                         (+ _%minimum289575%_ _%count289518%_)
                                         _%minimum289575%_)
                                     (cons (let ()
                                             (##fast-call
                                              foldr__0
                                              _%expand-input289543%_
                                              '()
                                              _%inputs289574%_))
                                           (cons _%rest289573%_
                                                 (cons _%keys289572%_
                                                       (cons _%others?289571%_
                                                             (cons (if _%result289570%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%expand289542%_ _%result289570%_))
                               '#f)
                           '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%fields289547289564%_)
                           (let ((_%$%hd289551289580%_
                                  (##car _%$%fields289547289564%_))
                                 (_%$%tl289552289582%_
                                  (##cdr _%$%fields289547289564%_)))
                             (let ((_%minimum289585%_ _%$%hd289551289580%_))
                               (if (pair? _%$%tl289552289582%_)
                                   (let ((_%$%hd289553289587%_
                                          (##car _%$%tl289552289582%_))
                                         (_%$%tl289554289589%_
                                          (##cdr _%$%tl289552289582%_)))
                                     (let ((_%inputs289592%_
                                            _%$%hd289553289587%_))
                                       (if (pair? _%$%tl289554289589%_)
                                           (let ((_%$%hd289555289594%_
                                                  (##car _%$%tl289554289589%_))
                                                 (_%$%tl289556289596%_
                                                  (##cdr _%$%tl289554289589%_)))
                                             (let ((_%rest289599%_
                                                    _%$%hd289555289594%_))
                                               (if (pair? _%$%tl289556289596%_)
                                                   (let ((_%$%hd289557289601%_
                                                          (##car _%$%tl289556289596%_))
                                                         (_%$%tl289558289603%_
                                                          (##cdr _%$%tl289556289596%_)))
                                                     (let ((_%keys289606%_
                                                            _%$%hd289557289601%_))
                                                       (if (pair? _%$%tl289558289603%_)
                                                           (let ((_%$%hd289559289608%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl289558289603%_))
                         (_%$%tl289560289610%_ (##cdr _%$%tl289558289603%_)))
                     (let ((_%others?289613%_ _%$%hd289559289608%_))
                       (if (pair? _%$%tl289560289610%_)
                           (let ((_%$%hd289561289615%_
                                  (##car _%$%tl289560289610%_))
                                 (_%$%tl289562289617%_
                                  (##cdr _%$%tl289560289610%_)))
                             (let ((_%result289620%_ _%$%hd289561289615%_))
                               (if (null? _%$%tl289562289617%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K289550289577%_
                                      _%result289620%_
                                      _%others?289613%_
                                      _%keys289606%_
                                      _%rest289599%_
                                      _%inputs289592%_
                                      _%minimum289585%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E289549289567%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E289549289567%_)))))
                   (let () (declare (not safe)) (_%$%E289549289567%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E289549289567%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E289549289567%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E289549289567%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E289549289567%_)))))))
          (let ((_g292879_ gxc#make-!fn-arm)
                (_g292880_
                 (let ((__tmp292980
                        (cdr (let ()
                               (##fast-call __struct->list _%arm289527%_)))))
                   (declare (not safe))
                   (_%expand-arm289544%_ __tmp292980))))
            (if (list? _g292880_)
                (##apply _g292879_ _g292880_)
                (apply _g292879_ _g292880_)))))))
  (define gxc#expand-variadic-arm
    (lambda (_%arm289493%_ _%parameter289494%_ _%count289495%_)
      (let ((_%arm289504%_ _%arm289493%_))
        (gxc#__expand-variadic-arm
         _%arm289504%_
         _%parameter289494%_
         _%count289495%_))))
  (define gxc#__instantiate-quantified-type
    (lambda (_%where289461%_ _%type289462%_ _%actuals289463%_)
      (let ((_%type289472%_ _%type289462%_))
        (if (##fx= (length (##unchecked-structure-ref
                            _%type289472%_
                            '3
                            '#f
                            '#f))
                   (length _%actuals289463%_))
            '#!void
            (let ((__tmp292981
                   (length (##unchecked-structure-ref
                            _%type289472%_
                            '3
                            '#f
                            '#f))))
              (declare (not safe))
              (gxc#raise-compile-error
               '"Wrong number of type arguments"
               _%where289461%_
               __tmp292981
               _%actuals289463%_)))
        (let ((_%bindings289484%_
               (map cons
                    (##unchecked-structure-ref _%type289472%_ '3 '#f '#f)
                    _%actuals289463%_)))
          (letrec ((_%subst289486%_
                    (lambda (_%expr289488%_)
                      (if (##structure-instance-of?
                           _%expr289488%_
                           'gxc#!parameter::t)
                          (let ()
                            (##fast-call
                             agetq__case1
                             _%expr289488%_
                             _%bindings289484%_
                             _%expr289488%_))
                          (if (##structure-instance-of?
                               _%expr289488%_
                               'gxc#!forall::t)
                              (gxc#make-quantified-type
                               (##unchecked-structure-ref
                                _%expr289488%_
                                '3
                                '#f
                                '#f)
                               (let ((__tmp292982
                                      (##unchecked-structure-ref
                                       _%expr289488%_
                                       '4
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%subst289486%_ __tmp292982)))
                              (gxc#map-signature-type
                               _%subst289486%_
                               _%expr289488%_))))))
            (gxc#optimizer-resolve-type-expression
             _%where289461%_
             (let ((__tmp292983
                    (##unchecked-structure-ref _%type289472%_ '4 '#f '#f)))
               (declare (not safe))
               (_%subst289486%_ __tmp292983))))))))
  (define gxc#instantiate-quantified-type
    (lambda (_%where289438%_ _%type289439%_ _%actuals289440%_)
      (let ((_%type289449%_ _%type289439%_))
        (gxc#__instantiate-quantified-type
         _%where289438%_
         _%type289449%_
         _%actuals289440%_))))
  (define gxc#!interface::t
    (let ((__tmp292985 (list gxc#!type::t))
          (__tmp292984 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!interface::t
       '!interface
       __tmp292985
       '(methods)
       __tmp292984
       '#f)))
  (define gxc#!interface?
    (let () (##fast-call __make-class-predicate gxc#!interface::t)))
  (define gxc#make-!interface
    (lambda _%$args289435%_
      (##apply make-instance gxc#!interface::t _%$args289435%_)))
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
    (let ((__tmp292987 (list gxc#!procedure::t))
          (__tmp292986 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!lambda::t
       '!lambda
       __tmp292987
       '(arity dispatch inline inline-typedecl)
       __tmp292986
       ':init!)))
  (define gxc#!lambda?
    (let () (##fast-call __make-class-predicate gxc#!lambda::t)))
  (define gxc#make-!lambda
    (lambda _%$args289432%_
      (##apply make-instance gxc#!lambda::t _%$args289432%_)))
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
    (lambda (_%$obj289407%_ _%signature289408%_)
      (let* ((_%$obj289417%_ _%$obj289407%_)
             (_%signature289422%_ _%signature289408%_))
        (##unchecked-structure-set!
         _%$obj289417%_
         _%signature289422%_
         '2
         '#f
         '#f))))
  (define gxc#!lambda-signature-set!
    (lambda (_%$obj289369%_ _%signature289371%_)
      (let* ((_%$obj289384%_
              (let ((_%val289381%_ _%$obj289369%_))
                (if (##structure-instance-of? _%val289381%_ 'gxc#!lambda::t)
                    _%val289381%_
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
                         _%val289381%_))
                      '#!void))))
             (_%signature289397%_
              (let ((_%val289389%_ _%signature289371%_))
                (if (or (not _%val289389%_)
                        (##structure-direct-instance-of?
                         _%val289389%_
                         'gxc#!signature::t))
                    _%val289389%_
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
                         _%val289389%_))
                      '#!void)))))
        (gxc#__!lambda-signature-set! _%$obj289384%_ _%signature289397%_))))
  (define gxc#!case-lambda::t
    (let ((__tmp292989 (list gxc#!procedure::t))
          (__tmp292988 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!case-lambda::t
       '!case-lambda
       __tmp292989
       '(clauses)
       __tmp292988
       ':init!)))
  (define gxc#!case-lambda?
    (let () (##fast-call __make-class-predicate gxc#!case-lambda::t)))
  (define gxc#make-!case-lambda
    (lambda _%$args289366%_
      (##apply make-instance gxc#!case-lambda::t _%$args289366%_)))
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
    (lambda (_%$obj289341%_ _%signature289342%_)
      (let* ((_%$obj289351%_ _%$obj289341%_)
             (_%signature289356%_ _%signature289342%_))
        (##unchecked-structure-set!
         _%$obj289351%_
         _%signature289356%_
         '2
         '#f
         '#f))))
  (define gxc#!case-lambda-signature-set!
    (lambda (_%$obj289303%_ _%signature289305%_)
      (let* ((_%$obj289318%_
              (let ((_%val289315%_ _%$obj289303%_))
                (if (##structure-instance-of?
                     _%val289315%_
                     'gxc#!case-lambda::t)
                    _%val289315%_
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
                         _%val289315%_))
                      '#!void))))
             (_%signature289331%_
              (let ((_%val289323%_ _%signature289305%_))
                (if (or (not _%val289323%_)
                        (##structure-direct-instance-of?
                         _%val289323%_
                         'gxc#!signature::t))
                    _%val289323%_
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
                         _%val289323%_))
                      '#!void)))))
        (gxc#__!case-lambda-signature-set!
         _%$obj289318%_
         _%signature289331%_))))
  (define gxc#!kw-lambda::t
    (let ((__tmp292991 (list gxc#!procedure::t))
          (__tmp292990 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda::t
       '!kw-lambda
       __tmp292991
       '(table dispatch)
       __tmp292990
       ':init!)))
  (define gxc#!kw-lambda?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda::t)))
  (define gxc#make-!kw-lambda
    (lambda _%$args289300%_
      (##apply make-instance gxc#!kw-lambda::t _%$args289300%_)))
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
    (lambda (_%$obj289275%_ _%signature289276%_)
      (let* ((_%$obj289285%_ _%$obj289275%_)
             (_%signature289290%_ _%signature289276%_))
        (##unchecked-structure-set!
         _%$obj289285%_
         _%signature289290%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-signature-set!
    (lambda (_%$obj289237%_ _%signature289239%_)
      (let* ((_%$obj289252%_
              (let ((_%val289249%_ _%$obj289237%_))
                (if (##structure-instance-of? _%val289249%_ 'gxc#!kw-lambda::t)
                    _%val289249%_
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
                         _%val289249%_))
                      '#!void))))
             (_%signature289265%_
              (let ((_%val289257%_ _%signature289239%_))
                (if (or (not _%val289257%_)
                        (##structure-direct-instance-of?
                         _%val289257%_
                         'gxc#!signature::t))
                    _%val289257%_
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
                         _%val289257%_))
                      '#!void)))))
        (gxc#__!kw-lambda-signature-set! _%$obj289252%_ _%signature289265%_))))
  (define gxc#!kw-lambda-primary::t
    (let ((__tmp292993 (list gxc#!procedure::t))
          (__tmp292992 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda-primary::t
       '!kw-lambda-primary
       __tmp292993
       '(keys main)
       __tmp292992
       ':init!)))
  (define gxc#!kw-lambda-primary?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda-primary::t)))
  (define gxc#make-!kw-lambda-primary
    (lambda _%$args289234%_
      (##apply make-instance gxc#!kw-lambda-primary::t _%$args289234%_)))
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
    (lambda (_%$obj289209%_ _%signature289210%_)
      (let* ((_%$obj289219%_ _%$obj289209%_)
             (_%signature289224%_ _%signature289210%_))
        (##unchecked-structure-set!
         _%$obj289219%_
         _%signature289224%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-primary-signature-set!
    (lambda (_%$obj289171%_ _%signature289173%_)
      (let* ((_%$obj289186%_
              (let ((_%val289183%_ _%$obj289171%_))
                (if (##structure-instance-of?
                     _%val289183%_
                     'gxc#!kw-lambda-primary::t)
                    _%val289183%_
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
                         _%val289183%_))
                      '#!void))))
             (_%signature289199%_
              (let ((_%val289191%_ _%signature289173%_))
                (if (or (not _%val289191%_)
                        (##structure-direct-instance-of?
                         _%val289191%_
                         'gxc#!signature::t))
                    _%val289191%_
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
                         _%val289191%_))
                      '#!void)))))
        (gxc#__!kw-lambda-primary-signature-set!
         _%$obj289186%_
         _%signature289199%_))))
  (define gxc#!primitive::t
    (let ((__tmp292994 (list)))
      (##fast-call
       make-class-type
       'gxc#!primitive::t
       '!primitive
       __tmp292994
       '()
       '((equal: . #t))
       '#f)))
  (define gxc#!primitive?
    (let () (##fast-call __make-class-predicate gxc#!primitive::t)))
  (define gxc#make-!primitive
    (lambda _%$args289168%_
      (##apply make-instance gxc#!primitive::t _%$args289168%_)))
  (define gxc#!primitive-predicate::t
    (let ((__tmp292996 (list gxc#!primitive::t gxc#!procedure::t))
          (__tmp292995 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-predicate::t
       '!primitive-predicate
       __tmp292996
       '()
       __tmp292995
       ':init!)))
  (define gxc#!primitive-predicate?
    (let () (##fast-call __make-class-predicate gxc#!primitive-predicate::t)))
  (define gxc#make-!primitive-predicate
    (lambda _%$args289165%_
      (##apply make-instance gxc#!primitive-predicate::t _%$args289165%_)))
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
    (lambda (_%$obj289140%_ _%signature289141%_)
      (let* ((_%$obj289150%_ _%$obj289140%_)
             (_%signature289155%_ _%signature289141%_))
        (##unchecked-structure-set!
         _%$obj289150%_
         _%signature289155%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-predicate-signature-set!
    (lambda (_%$obj289102%_ _%signature289104%_)
      (let* ((_%$obj289117%_
              (let ((_%val289114%_ _%$obj289102%_))
                (if (##structure-instance-of?
                     _%val289114%_
                     'gxc#!primitive-predicate::t)
                    _%val289114%_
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
                         _%val289114%_))
                      '#!void))))
             (_%signature289130%_
              (let ((_%val289122%_ _%signature289104%_))
                (if (or (not _%val289122%_)
                        (##structure-direct-instance-of?
                         _%val289122%_
                         'gxc#!signature::t))
                    _%val289122%_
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
                         _%val289122%_))
                      '#!void)))))
        (gxc#__!primitive-predicate-signature-set!
         _%$obj289117%_
         _%signature289130%_))))
  (define gxc#!primitive-lambda::t
    (let ((__tmp292998 (list gxc#!primitive::t gxc#!lambda::t))
          (__tmp292997 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-lambda::t
       '!primitive-lambda
       __tmp292998
       '()
       __tmp292997
       ':init!)))
  (define gxc#!primitive-lambda?
    (let () (##fast-call __make-class-predicate gxc#!primitive-lambda::t)))
  (define gxc#make-!primitive-lambda
    (lambda _%$args289099%_
      (##apply make-instance gxc#!primitive-lambda::t _%$args289099%_)))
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
    (lambda (_%$obj289074%_ _%signature289075%_)
      (let* ((_%$obj289084%_ _%$obj289074%_)
             (_%signature289089%_ _%signature289075%_))
        (##unchecked-structure-set!
         _%$obj289084%_
         _%signature289089%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-lambda-signature-set!
    (lambda (_%$obj289036%_ _%signature289038%_)
      (let* ((_%$obj289051%_
              (let ((_%val289048%_ _%$obj289036%_))
                (if (##structure-instance-of?
                     _%val289048%_
                     'gxc#!primitive-lambda::t)
                    _%val289048%_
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
                         _%val289048%_))
                      '#!void))))
             (_%signature289064%_
              (let ((_%val289056%_ _%signature289038%_))
                (if (or (not _%val289056%_)
                        (##structure-direct-instance-of?
                         _%val289056%_
                         'gxc#!signature::t))
                    _%val289056%_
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
                         _%val289056%_))
                      '#!void)))))
        (gxc#__!primitive-lambda-signature-set!
         _%$obj289051%_
         _%signature289064%_))))
  (define gxc#!primitive-case-lambda::t
    (let ((__tmp293000 (list gxc#!primitive::t gxc#!case-lambda::t))
          (__tmp292999 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-case-lambda::t
       '!primitive-case-lambda
       __tmp293000
       '()
       __tmp292999
       ':init!)))
  (define gxc#!primitive-case-lambda?
    (let ()
      (##fast-call __make-class-predicate gxc#!primitive-case-lambda::t)))
  (define gxc#make-!primitive-case-lambda
    (lambda _%$args289033%_
      (##apply make-instance gxc#!primitive-case-lambda::t _%$args289033%_)))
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
    (lambda (_%$obj289008%_ _%signature289009%_)
      (let* ((_%$obj289018%_ _%$obj289008%_)
             (_%signature289023%_ _%signature289009%_))
        (##unchecked-structure-set!
         _%$obj289018%_
         _%signature289023%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-case-lambda-signature-set!
    (lambda (_%$obj288970%_ _%signature288972%_)
      (let* ((_%$obj288985%_
              (let ((_%val288982%_ _%$obj288970%_))
                (if (##structure-instance-of?
                     _%val288982%_
                     'gxc#!primitive-case-lambda::t)
                    _%val288982%_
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
                         _%val288982%_))
                      '#!void))))
             (_%signature288998%_
              (let ((_%val288990%_ _%signature288972%_))
                (if (or (not _%val288990%_)
                        (##structure-direct-instance-of?
                         _%val288990%_
                         'gxc#!signature::t))
                    _%val288990%_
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
                         _%val288990%_))
                      '#!void)))))
        (gxc#__!primitive-case-lambda-signature-set!
         _%$obj288985%_
         _%signature288998%_))))
  (define gxc#!abort:::init!
    (lambda (_%self288948%_)
      (let ((_%self288958%_ _%self288948%_))
        (##unchecked-structure-set! _%self288958%_ 'abort '1 '#f '#f))))
  (let ()
    (##fast-call bind-method!__% gxc#!abort::t ':init! gxc#!abort:::init! '#f))
  (define gxc#!class-meta:::init!
    (lambda (_%self288802%_ _%klass288803%_)
      (let ((_%self288813%_ _%self288802%_))
        (##unchecked-structure-set! _%self288813%_ 'class '1 '#f '#f)
        (##unchecked-structure-set!
         _%self288813%_
         _%klass288803%_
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
    (lambda (_%self288434%_
             _%id288435%_
             _%super288436%_
             _%slots288437%_
             _%ctor-method288438%_
             _%struct?288439%_
             _%final?288440%_
             _%system?288441%_
             _%metaclass288442%_)
      (let ((_%self288452%_ _%self288434%_))
        (let _%lp288465%_ ((_%rest288467%_ _%super288436%_))
          (let* ((_%$%rest288468288476%_ _%rest288467%_)
                 (_%$%else288470288484%_ (lambda () '#!void))
                 (_%$%K288472288490%_
                  (lambda (_%rest288487%_ _%super-id288488%_)
                    (if (##unchecked-structure-ref
                         (gxc#optimizer-resolve-class
                          (list '!class _%id288435%_)
                          _%super-id288488%_)
                         '8
                         '#f
                         '#f)
                        (let ((__tmp293001 (list '!class _%id288435%_)))
                          (declare (not safe))
                          (gxc#raise-compile-error
                           '"cannot extend final class"
                           __tmp293001
                           _%super-id288488%_))
                        '#!void)
                    (let ()
                      (declare (not safe))
                      (_%lp288465%_ _%rest288487%_)))))
            (if (pair? _%$%rest288468288476%_)
                (let ((_%$%hd288473288493%_ (##car _%$%rest288468288476%_))
                      (_%$%tl288474288495%_ (##cdr _%$%rest288468288476%_)))
                  (let* ((_%super-id288498%_ _%$%hd288473288493%_)
                         (_%rest288500%_ _%$%tl288474288495%_))
                    (declare (not safe))
                    (_%$%K288472288490%_ _%rest288500%_ _%super-id288498%_)))
                '#!void)))
        (let* ((_%ctor-method288561%_
                (let ((_%$e288502%_ _%ctor-method288438%_))
                  (if _%$e288502%_
                      _%$e288502%_
                      (let _%lp288505%_ ((_%rest288507%_ _%super288436%_)
                                         (_%method288508%_ '#f))
                        (let* ((_%$%rest288509288517%_ _%rest288507%_)
                               (_%$%else288511288525%_
                                (lambda () _%method288508%_))
                               (_%$%K288513288549%_
                                (lambda (_%rest288528%_ _%super-id288529%_)
                                  (let* ((_%klass288531%_
                                          (gxc#optimizer-resolve-class
                                           (list '!class _%id288435%_)
                                           _%super-id288529%_))
                                         (_%$e288543%_
                                          (##unchecked-structure-ref
                                           _%klass288531%_
                                           '6
                                           '#f
                                           '#f)))
                                    (if _%$e288543%_
                                        (let ((_%ctor-method288546%_
                                               _%$e288543%_))
                                          (if _%method288508%_
                                              (if (eq? _%ctor-method288546%_
                                                       _%method288508%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%lp288505%_
                                                     _%rest288528%_
                                                     _%ctor-method288546%_))
                                                  (let ((__tmp293002
                                                         (list '!class
                                                               _%id288435%_)))
                                                    (declare (not safe))
                                                    (gxc#raise-compile-error
                                                     '"conflicting implicit constructor methods"
                                                     __tmp293002
                                                     _%method288508%_
                                                     _%ctor-method288546%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%lp288505%_
                                                 _%rest288528%_
                                                 _%ctor-method288546%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%lp288505%_
                                           _%rest288528%_
                                           _%method288508%_)))))))
                          (if (pair? _%$%rest288509288517%_)
                              (let ((_%$%hd288514288552%_
                                     (##car _%$%rest288509288517%_))
                                    (_%$%tl288515288554%_
                                     (##cdr _%$%rest288509288517%_)))
                                (let* ((_%super-id288557%_
                                        _%$%hd288514288552%_)
                                       (_%rest288559%_ _%$%tl288515288554%_))
                                  (declare (not safe))
                                  (_%$%K288513288549%_
                                   _%rest288559%_
                                   _%super-id288557%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else288511288525%_))))))))
               (_g293003_
                (let ((__tmp293005
                       (lambda (_%klass-id288563%_)
                         (cons _%klass-id288563%_
                               (##unchecked-structure-ref
                                (gxc#optimizer-resolve-class
                                 (list '!class _%id288435%_)
                                 _%klass-id288563%_)
                                '3
                                '#f
                                '#f))))
                      (__tmp293004
                       (lambda (_%klass-id288565%_)
                         (##unchecked-structure-ref
                          (gxc#optimizer-resolve-class
                           (list '!class _%id288435%_)
                           _%klass-id288565%_)
                          '7
                          '#f
                          '#f))))
                  (##fast-call
                   c4-linearize__%
                   '#f
                   __tmp293005
                   __tmp293004
                   eq?
                   identity
                   '()
                   _%super288436%_))))
          (begin
            #!void
            (let ((_%precedence-list288567%_ (##values-ref _g293003_ 0))
                  (_%base-struct288568%_ (##values-ref _g293003_ 1)))
              (let* ((_%precedence-list288612%_
                      (if (memq _%id288435%_ '(t object class))
                          _%precedence-list288567%_
                          (if (memq 'object::t _%precedence-list288567%_)
                              _%precedence-list288567%_
                              (if _%system?288441%_
                                  (if (memq 't::t _%precedence-list288567%_)
                                      _%precedence-list288567%_
                                      (append _%precedence-list288567%_
                                              '(t::t)))
                                  (let _%loop288574%_ ((_%tail288576%_
                                                        _%precedence-list288567%_)
                                                       (_%head288577%_ '()))
                                    (let* ((_%$%tail288578288586%_
                                            _%tail288576%_)
                                           (_%$%else288580288594%_
                                            (lambda ()
                                              (let ()
                                                (##fast-call
                                                 foldl__0
                                                 cons
                                                 '(object::t t::t)
                                                 _%head288577%_))))
                                           (_%$%K288582288600%_
                                            (lambda (_%rest288597%_
                                                     _%hd288598%_)
                                              (if (eq? _%hd288598%_ 't::t)
                                                  (let ((__tmp293006
                                                         (cons 'object::t
                                                               _%tail288576%_)))
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     __tmp293006
                                                     _%head288577%_))
                                                  (let ((__tmp293007
                                                         (cons _%hd288598%_
                                                               _%head288577%_)))
                                                    (declare (not safe))
                                                    (_%loop288574%_
                                                     _%rest288597%_
                                                     __tmp293007))))))
                                      (if (pair? _%$%tail288578288586%_)
                                          (let ((_%$%hd288583288603%_
                                                 (##car _%$%tail288578288586%_))
                                                (_%$%tl288584288605%_
                                                 (##cdr _%$%tail288578288586%_)))
                                            (let* ((_%hd288608%_
                                                    _%$%hd288583288603%_)
                                                   (_%rest288610%_
                                                    _%$%tl288584288605%_))
                                              (declare (not safe))
                                              (_%$%K288582288600%_
                                               _%rest288610%_
                                               _%hd288608%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else288580288594%_)))))))))
                     (_%fields288614%_
                      (gxc#compute-class-fields
                       (list '!class _%id288435%_)
                       _%precedence-list288612%_
                       _%slots288437%_)))
                (##unchecked-structure-set!
                 _%self288452%_
                 _%id288435%_
                 '1
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%super288436%_
                 '2
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%precedence-list288612%_
                 '3
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%slots288437%_
                 '4
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%fields288614%_
                 '5
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%ctor-method288561%_
                 '6
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%struct?288439%_
                 '7
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%final?288440%_
                 '8
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%system?288441%_
                 '9
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self288452%_
                 _%metaclass288442%_
                 '10
                 '#f
                 '#f))))))))
  (define gxc#!class:::init!__1
    (lambda (_%self288617%_
             _%id288618%_
             _%super288619%_
             _%precedence-list288620%_
             _%slots288621%_
             _%fields288622%_
             _%constructor288623%_
             _%struct?288624%_
             _%final?288625%_
             _%system?288626%_
             _%metaclass288627%_
             _%methods288628%_)
      (let ((_%self288637%_ _%self288617%_))
        (##unchecked-structure-set! _%self288637%_ _%id288618%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self288637%_ _%super288619%_ '2 '#f '#f)
        (##unchecked-structure-set!
         _%self288637%_
         _%precedence-list288620%_
         '3
         '#f
         '#f)
        (##unchecked-structure-set! _%self288637%_ _%slots288621%_ '4 '#f '#f)
        (##unchecked-structure-set! _%self288637%_ _%fields288622%_ '5 '#f '#f)
        (##unchecked-structure-set!
         _%self288637%_
         _%constructor288623%_
         '6
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self288637%_
         _%struct?288624%_
         '7
         '#f
         '#f)
        (##unchecked-structure-set! _%self288637%_ _%final?288625%_ '8 '#f '#f)
        (##unchecked-structure-set!
         _%self288637%_
         _%system?288626%_
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self288637%_
         _%metaclass288627%_
         '10
         '#f
         '#f)
        (if _%methods288628%_
            (let* ((_%$obj288650%_ _%self288637%_)
                   (_%methods288653%_
                    (let ()
                      (declare (not safe))
                      (__list->hash-table-eq _%methods288628%_)))
                   (_%$obj288660%_
                    (let ((_%val288657%_ _%$obj288650%_)) _%val288657%_))
                   (_%methods288676%_ _%methods288653%_))
              (##unchecked-structure-set!
               _%$obj288660%_
               _%methods288676%_
               '11
               '#f
               '#f))
            '#!void))))
  (define gxc#!class:::init!
    (lambda _g293008_
      (let ((_g293009_ (##length _g293008_)))
        (cond ((##fx= _g293009_ 9) (apply gxc#!class:::init!__0 _g293008_))
              ((##fx= _g293009_ 12) (apply gxc#!class:::init!__1 _g293008_))
              (else
               (##raise-wrong-number-of-arguments-exception
                gxc#!class:::init!
                _g293008_))))))
  (let ()
    (##fast-call bind-method!__% gxc#!class::t ':init! gxc#!class:::init! '#f))
  (define gxc#compute-class-fields
    (lambda (_%where288303%_ _%precedence-list288304%_ _%direct-slots288305%_)
      (let ((__tmp293011
             (lambda (_%mixin288307%_)
               (##unchecked-structure-ref
                (gxc#optimizer-resolve-class _%where288303%_ _%mixin288307%_)
                '5
                '#f
                '#f)))
            (__tmp293010
             (lambda (_%slot-list288309%_ _%slot-table288310%_)
               (cdr _%slot-list288309%_))))
        (##fast-call
         c4-compute-class-slots
         _%precedence-list288304%_
         _%direct-slots288305%_
         __tmp293011
         __tmp293010))))
  (define gxc#!class-slot->field-offset
    (lambda (_%klass288262%_ _%slot288263%_)
      (let _%lp288265%_ ((_%rest288267%_
                          (##structure-ref
                           _%klass288262%_
                           '5
                           gxc#!class::t
                           '#f))
                         (_%offset288268%_ '1))
        (let* ((_%$%rest288269288277%_ _%rest288267%_)
               (_%$%else288271288285%_
                (lambda ()
                  (let ((__tmp293013
                         (##structure-ref _%klass288262%_ '1 gxc#!type::t '#f))
                        (__tmp293012
                         (##structure-ref
                          _%klass288262%_
                          '5
                          gxc#!class::t
                          '#f)))
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"unknown class slot"
                     __tmp293013
                     __tmp293012
                     _%slot288263%_))))
               (_%$%K288273288291%_
                (lambda (_%rest288288%_ _%s288289%_)
                  (if (eq? _%s288289%_ _%slot288263%_)
                      _%offset288268%_
                      (let ((__tmp293014 (fx+ _%offset288268%_ '1)))
                        (declare (not safe))
                        (_%lp288265%_ _%rest288288%_ __tmp293014))))))
          (if (pair? _%$%rest288269288277%_)
              (let ((_%$%hd288274288294%_ (##car _%$%rest288269288277%_))
                    (_%$%tl288275288296%_ (##cdr _%$%rest288269288277%_)))
                (let* ((_%s288299%_ _%$%hd288274288294%_)
                       (_%rest288301%_ _%$%tl288275288296%_))
                  (declare (not safe))
                  (_%$%K288273288291%_ _%rest288301%_ _%s288299%_)))
              (let () (declare (not safe)) (_%$%else288271288285%_)))))))
  (define gxc#!class-slot-find-struct
    (lambda (_%klass288212%_ _%slot288213%_)
      (if (gxc#!class-struct-slot? _%klass288212%_ _%slot288213%_)
          _%klass288212%_
          (let _%lp288215%_ ((_%rest288217%_
                              (##structure-ref
                               _%klass288212%_
                               '3
                               gxc#!class::t
                               '#f)))
            (let* ((_%$%rest288218288226%_ _%rest288217%_)
                   (_%$%else288220288234%_ (lambda () '#f))
                   (_%$%K288222288250%_
                    (lambda (_%rest288237%_ _%super288238%_)
                      (let ((_%super-class288240%_
                             (gxc#optimizer-resolve-class
                              (list '!class-slot-find-struct
                                    (##structure-ref
                                     _%klass288212%_
                                     '1
                                     gxc#!type::t
                                     '#f)
                                    _%slot288213%_)
                              _%super288238%_)))
                        (if (gxc#!class-struct-slot?
                             _%super-class288240%_
                             _%slot288213%_)
                            _%super-class288240%_
                            (let ()
                              (declare (not safe))
                              (_%lp288215%_ _%rest288237%_)))))))
              (if (pair? _%$%rest288218288226%_)
                  (let ((_%$%hd288223288253%_ (##car _%$%rest288218288226%_))
                        (_%$%tl288224288255%_ (##cdr _%$%rest288218288226%_)))
                    (let* ((_%super288258%_ _%$%hd288223288253%_)
                           (_%rest288260%_ _%$%tl288224288255%_))
                      (declare (not safe))
                      (_%$%K288222288250%_ _%rest288260%_ _%super288258%_)))
                  (let () (declare (not safe)) (_%$%else288220288234%_))))))))
  (define gxc#!class-struct-slot?
    (lambda (_%klass288209%_ _%slot288210%_)
      (if (##structure-ref _%klass288209%_ '7 gxc#!class::t '#f)
          (memq _%slot288210%_
                (##structure-ref _%klass288209%_ '5 gxc#!class::t '#f))
          '#f)))
  (define gxc#!predicate:::init!
    (lambda (_%self288155%_ _%id288156%_)
      (let ((_%self288166%_ _%self288155%_))
        (##unchecked-structure-set! _%self288166%_ _%id288156%_ '1 '#f '#f)
        (let* ((_%$obj288179%_ _%self288166%_)
               (_%signature288182%_
                (let ((__obj292890
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292890
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj292890
                   '(pure predicate)
                   '2
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292890 '(t::t) '3 '#f '#f)
                  __obj292890))
               (_%$obj288189%_
                (let ((_%val288186%_ _%$obj288179%_)) _%val288186%_))
               (_%signature288205%_ _%signature288182%_))
          (##unchecked-structure-set!
           _%$obj288189%_
           _%signature288205%_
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
    (lambda (_%self287857%_ _%id287858%_)
      (let ((_%self287868%_ _%self287857%_))
        (##unchecked-structure-set! _%self287868%_ _%id287858%_ '1 '#f '#f)
        (let* ((_%$obj287881%_ _%self287868%_)
               (_%signature287884%_
                (let ((__obj292891
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292891
                   _%id287858%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292891 '(alloc) '2 '#f '#f)
                  __obj292891))
               (_%$obj287891%_
                (let ((_%val287888%_ _%$obj287881%_)) _%val287888%_))
               (_%signature287907%_ _%signature287884%_))
          (##unchecked-structure-set!
           _%$obj287891%_
           _%signature287907%_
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
    (lambda (_%self287681%_ _%id287682%_)
      (let ((_%self287692%_ _%self287681%_))
        (##unchecked-structure-set! _%self287692%_ _%id287682%_ '1 '#f '#f)
        (let* ((_%$obj287705%_ _%self287692%_)
               (_%signature287708%_
                (let ((__obj292892
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292892
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292892 '(t::t) '3 '#f '#f)
                  __obj292892))
               (_%$obj287715%_
                (let ((_%val287712%_ _%$obj287705%_)) _%val287712%_))
               (_%signature287731%_ _%signature287708%_))
          (##unchecked-structure-set!
           _%$obj287715%_
           _%signature287731%_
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
    (lambda (_%self287503%_ _%id287504%_ _%slot287505%_ _%checked?287506%_)
      (let ((_%self287516%_ _%self287503%_))
        (##unchecked-structure-set! _%self287516%_ _%id287504%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self287516%_ _%slot287505%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self287516%_
         _%checked?287506%_
         '4
         '#f
         '#f)
        (let* ((_%$obj287529%_ _%self287516%_)
               (_%signature287532%_
                (let ((__obj292893
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj292893 't::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj292893 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj292893
                   (cons _%id287504%_ '())
                   '3
                   '#f
                   '#f)
                  __obj292893))
               (_%$obj287539%_
                (let ((_%val287536%_ _%$obj287529%_)) _%val287536%_))
               (_%signature287555%_ _%signature287532%_))
          (##unchecked-structure-set!
           _%$obj287539%_
           _%signature287555%_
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
    (lambda (_%self287325%_ _%id287326%_ _%slot287327%_ _%checked?287328%_)
      (let ((_%self287338%_ _%self287325%_))
        (##unchecked-structure-set! _%self287338%_ _%id287326%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self287338%_ _%slot287327%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self287338%_
         _%checked?287328%_
         '4
         '#f
         '#f)
        (let* ((_%$obj287351%_ _%self287338%_)
               (_%signature287354%_
                (let ((__obj292894
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj292894 'void::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj292894 '(mut) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj292894
                   (cons _%id287326%_ (cons 't::t '()))
                   '3
                   '#f
                   '#f)
                  __obj292894))
               (_%$obj287361%_
                (let ((_%val287358%_ _%$obj287351%_)) _%val287358%_))
               (_%signature287377%_ _%signature287354%_))
          (##unchecked-structure-set!
           _%$obj287361%_
           _%signature287377%_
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
    (lambda (_%@@keywords287130%_
             _%$%signature287127287131%_
             _%self287132%_
             _%arity287133%_
             _%dispatch287134%_)
      (let* ((_%signature287136%_
              (if (eq? _%$%signature287127287131%_ absent-value)
                  '#f
                  _%$%signature287127287131%_))
             (_%self287147%_ _%self287132%_))
        (##unchecked-structure-set! _%self287147%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self287147%_ _%arity287133%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self287147%_
         _%dispatch287134%_
         '4
         '#f
         '#f)
        (let* ((_%$obj287160%_ _%self287147%_)
               (_%signature287163%_ _%signature287136%_)
               (_%$obj287170%_
                (let ((_%val287167%_ _%$obj287160%_)) _%val287167%_))
               (_%signature287186%_
                (let ((_%val287178%_ _%signature287163%_))
                  (if (or (not _%val287178%_)
                          (##structure-direct-instance-of?
                           _%val287178%_
                           'gxc#!signature::t))
                      _%val287178%_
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
                           _%val287178%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj287170%_
           _%signature287186%_
           '2
           '#f
           '#f)))))
  (define gxc#!lambda:::init!__@
    (letrec ((_g293016_
              (lambda (_g293017_
                       #!optional
                       (_g293019_ '#!missing-argument)
                       #!rest
                       _g293018_)
                (if (##vector? _g293017_)
                    (let _g293020_ ((_g293022_ _g293019_) (_g293023_ #f))
                      (cond ((##not (##pair? _g293022_))
                             (##apply gxc#!lambda:::init!__%
                                      #f
                                      absent-value
                                      _g293019_))
                            ((##keyword? (##car _g293022_))
                             (let _g293021_ ((_g293022_ _g293022_)
                                             (_g293015_ absent-value))
                               (if (##pair? _g293022_)
                                   (let ((_g293024_ (##car _g293022_))
                                         (_g293025_ (##cdr _g293022_)))
                                     (cond ((##not (##pair? _g293025_))
                                            (##apply keyword-dispatch
                                                     _g293017_
                                                     _g293016_
                                                     _g293019_))
                                           ((and (##eq? _g293024_ 'signature:)
                                                 (##eq? _g293015_
                                                        absent-value))
                                            (_g293021_
                                             (##cdr _g293025_)
                                             (##car _g293025_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g293017_
                                                     _g293016_
                                                     _g293019_))))
                                   (if _g293023_
                                       (begin
                                         (##set-cdr! _g293023_ '())
                                         (##apply gxc#!lambda:::init!__%
                                                  #f
                                                  _g293015_
                                                  _g293019_))
                                       (gxc#!lambda:::init!__%
                                        #f
                                        _g293015_)))))
                            ((or (##eq? (##car _g293022_) '#!key)
                                 (##eq? (##car _g293022_) '#!rest))
                             (##apply keyword-dispatch
                                      _g293017_
                                      _g293016_
                                      _g293019_))
                            (else (_g293020_ (##cdr _g293022_) _g293022_))))
                    (##apply gxc#!lambda:::init!__%
                             _g293017_
                             (symbolic-table-ref
                              _g293017_
                              'signature:
                              absent-value)
                             (if (##eq? _g293019_ '#!missing-argument)
                                 _g293018_
                                 (##cons _g293019_ _g293018_)))))))
      _g293016_))
  (define gxc#!lambda:::init!
    (lambda _%$%args287128287200%_
      (gxc#!lambda:::init!__@ '#(signature:) _%$%args287128287200%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     ':init!
     gxc#!lambda:::init!
     '#f))
  (define gxc#!case-lambda:::init!__%
    (lambda (_%@@keywords286932%_
             _%$%signature286929286933%_
             _%self286934%_
             _%clauses286935%_)
      (let* ((_%signature286937%_
              (if (eq? _%$%signature286929286933%_ absent-value)
                  '#f
                  _%$%signature286929286933%_))
             (_%self286948%_ _%self286934%_))
        (##unchecked-structure-set! _%self286948%_ 'procedure '1 '#f '#f)
        (let* ((_%$obj286961%_ _%self286948%_)
               (_%signature286964%_ _%signature286937%_)
               (_%$obj286971%_
                (let ((_%val286968%_ _%$obj286961%_)) _%val286968%_))
               (_%signature286987%_
                (let ((_%val286979%_ _%signature286964%_))
                  (if (or (not _%val286979%_)
                          (##structure-direct-instance-of?
                           _%val286979%_
                           'gxc#!signature::t))
                      _%val286979%_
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
                           _%val286979%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj286971%_
           _%signature286987%_
           '2
           '#f
           '#f))
        (##unchecked-structure-set!
         _%self286948%_
         _%clauses286935%_
         '3
         '#f
         '#f))))
  (define gxc#!case-lambda:::init!__@
    (letrec ((_g293027_
              (lambda (_g293028_
                       #!optional
                       (_g293030_ '#!missing-argument)
                       #!rest
                       _g293029_)
                (if (##vector? _g293028_)
                    (let _g293031_ ((_g293033_ _g293030_) (_g293034_ #f))
                      (cond ((##not (##pair? _g293033_))
                             (##apply gxc#!case-lambda:::init!__%
                                      #f
                                      absent-value
                                      _g293030_))
                            ((##keyword? (##car _g293033_))
                             (let _g293032_ ((_g293033_ _g293033_)
                                             (_g293026_ absent-value))
                               (if (##pair? _g293033_)
                                   (let ((_g293035_ (##car _g293033_))
                                         (_g293036_ (##cdr _g293033_)))
                                     (cond ((##not (##pair? _g293036_))
                                            (##apply keyword-dispatch
                                                     _g293028_
                                                     _g293027_
                                                     _g293030_))
                                           ((and (##eq? _g293035_ 'signature:)
                                                 (##eq? _g293026_
                                                        absent-value))
                                            (_g293032_
                                             (##cdr _g293036_)
                                             (##car _g293036_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g293028_
                                                     _g293027_
                                                     _g293030_))))
                                   (if _g293034_
                                       (begin
                                         (##set-cdr! _g293034_ '())
                                         (##apply gxc#!case-lambda:::init!__%
                                                  #f
                                                  _g293026_
                                                  _g293030_))
                                       (gxc#!case-lambda:::init!__%
                                        #f
                                        _g293026_)))))
                            ((or (##eq? (##car _g293033_) '#!key)
                                 (##eq? (##car _g293033_) '#!rest))
                             (##apply keyword-dispatch
                                      _g293028_
                                      _g293027_
                                      _g293030_))
                            (else (_g293031_ (##cdr _g293033_) _g293033_))))
                    (##apply gxc#!case-lambda:::init!__%
                             _g293028_
                             (symbolic-table-ref
                              _g293028_
                              'signature:
                              absent-value)
                             (if (##eq? _g293030_ '#!missing-argument)
                                 _g293029_
                                 (##cons _g293030_ _g293029_)))))))
      _g293027_))
  (define gxc#!case-lambda:::init!
    (lambda _%$%args286930287001%_
      (gxc#!case-lambda:::init!__@ '#(signature:) _%$%args286930287001%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!case-lambda::t
     ':init!
     gxc#!case-lambda:::init!
     '#f))
  (define gxc#!kw-lambda:::init!
    (lambda (_%self286781%_ _%tab286782%_ _%dispatch286783%_)
      (let ((_%self286793%_ _%self286781%_))
        (##unchecked-structure-set! _%self286793%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self286793%_ _%tab286782%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self286793%_
         _%dispatch286783%_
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
    (lambda (_%self286634%_ _%keys286635%_ _%main286636%_)
      (let ((_%self286646%_ _%self286634%_))
        (##unchecked-structure-set! _%self286646%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self286646%_ _%keys286635%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self286646%_
         _%main286636%_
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
    (lambda (_%self286214%_ _%id286215%_)
      (let ((_%self286225%_ _%self286214%_))
        (##unchecked-structure-set! _%self286225%_ _%id286215%_ '1 '#f '#f)
        (let* ((_%$obj286238%_ _%self286225%_)
               (_%signature286241%_
                (let ((__obj292895
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj292895
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj292895 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set! __obj292895 '(t::t) '3 '#f '#f)
                  __obj292895))
               (_%$obj286248%_
                (let ((_%val286245%_ _%$obj286238%_)) _%val286245%_))
               (_%signature286264%_ _%signature286241%_))
          (##unchecked-structure-set!
           _%$obj286248%_
           _%signature286264%_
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
    (lambda (_%klass286051%_)
      (let ((_%$e286053%_
             (##structure-ref _%klass286051%_ '11 gxc#!class::t '#f)))
        (if _%$e286053%_
            _%$e286053%_
            (let ((_%tab286057%_
                   (let () (declare (not safe)) (make-hash-table-eq))))
              (let* ((_%$obj286059%_ _%klass286051%_)
                     (_%methods286062%_ _%tab286057%_)
                     (_%$obj286069%_
                      (let ((_%val286066%_ _%$obj286059%_))
                        (if (##structure-instance-of?
                             _%val286066%_
                             'gxc#!class::t)
                            _%val286066%_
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
                                 _%val286066%_))
                              '#!void))))
                     (_%methods286087%_ _%methods286062%_))
                (##unchecked-structure-set!
                 _%$obj286069%_
                 _%methods286087%_
                 '11
                 '#f
                 '#f))
              _%tab286057%_)))))
  (define gxc#!class-lookup-method
    (lambda (_%klass286009%_ _%method286010%_)
      (let ((_%$%tab286011286013%_
             (##structure-ref _%klass286009%_ '11 gxc#!class::t '#f)))
        (if _%$%tab286011286013%_
            (let* ((_%tab286017%_ _%$%tab286011286013%_)
                   (_%h286025%_ _%tab286017%_)
                   (_%key286028%_ _%method286010%_)
                   (_%key286049%_
                    (let ((_%owner286041%_ _%h286025%_)
                          (_%candidate286043%_ _%key286028%_))
                      _%candidate286043%_)))
              (##fast-call __hash-get _%h286025%_ _%key286049%_))
            '#f))))
  (define gxc#!application-view
    (lambda (_%type285995%_ _%family285996%_)
      (letrec ((_%view285998%_
                (lambda (_%type286007%_)
                  (if (##structure-instance-of?
                       _%type286007%_
                       'gxc#!application::t)
                      (if (equal? _%family285996%_
                                  (##unchecked-structure-ref
                                   _%type286007%_
                                   '2
                                   '#f
                                   '#f))
                          _%type286007%_
                          (let ((__tmp293037
                                 (##unchecked-structure-ref
                                  _%type286007%_
                                  '3
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%view285998%_ __tmp293037)))
                      '#f))))
        (if (##structure-instance-of? _%type285995%_ 'gxc#!class::t)
            (let ((_%$e286001%_
                   (let ((__tmp293038
                          (##unchecked-structure-ref
                           _%type285995%_
                           '12
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%view285998%_ __tmp293038))))
              (if _%$e286001%_
                  _%$e286001%_
                  (let ((__tmp293040
                         (lambda (_%super286004%_)
                           (let ((__tmp293041
                                  (##unchecked-structure-ref
                                   (gxc#optimizer-resolve-class
                                    'template
                                    _%super286004%_)
                                   '12
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%view285998%_ __tmp293041))))
                        (__tmp293039
                         (##unchecked-structure-ref
                          _%type285995%_
                          '3
                          '#f
                          '#f)))
                    (##fast-call ormap__0 __tmp293040 __tmp293039))))
            (let () (declare (not safe)) (_%view285998%_ _%type285995%_))))))
  (define gxc#!type-subtype?
    (lambda (_%type-a285940%_ _%type-b285941%_)
      (if _%type-a285940%_
          (if _%type-b285941%_
              (let ((_%$e285943%_ (eq? _%type-a285940%_ _%type-b285941%_)))
                (if _%$e285943%_
                    _%$e285943%_
                    (let ((_%$e285946%_
                           (eq? (##structure-ref
                                 _%type-b285941%_
                                 '1
                                 gxc#!type::t
                                 '#f)
                                't)))
                      (if _%$e285946%_
                          _%$e285946%_
                          (let ((_%$e285954%_
                                 (if (##structure-instance-of?
                                      _%type-a285940%_
                                      'gxc#!class::t)
                                     (if (##structure-instance-of?
                                          _%type-b285941%_
                                          'gxc#!application::t)
                                         (let ((_%$%view285948285950%_
                                                (gxc#!application-view
                                                 _%type-a285940%_
                                                 (##unchecked-structure-ref
                                                  _%type-b285941%_
                                                  '2
                                                  '#f
                                                  '#f))))
                                           (if _%$%view285948285950%_
                                               (let ((_%view285952%_
                                                      _%$%view285948285950%_))
                                                 (gxc#!type-subtype?
                                                  _%view285952%_
                                                  _%type-b285941%_))
                                               '#f))
                                         '#f)
                                     '#f)))
                            (if _%$e285954%_
                                _%$e285954%_
                                (let ((_%$e285957%_
                                       (if (##structure-instance-of?
                                            _%type-a285940%_
                                            'gxc#!application::t)
                                           (if (##structure-instance-of?
                                                _%type-b285941%_
                                                'gxc#!application::t)
                                               (if (equal? (##unchecked-structure-ref
                                                            _%type-a285940%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           (##unchecked-structure-ref
                                                            _%type-b285941%_
                                                            '2
                                                            '#f
                                                            '#f))
                                                   (if (##fx= (length (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-a285940%_
                               '4
                               '#f
                               '#f))
                      (length (##unchecked-structure-ref
                               _%type-b285941%_
                               '4
                               '#f
                               '#f)))
               (let ((__tmp293043
                      (##unchecked-structure-ref _%type-a285940%_ '4 '#f '#f))
                     (__tmp293042
                      (##unchecked-structure-ref _%type-b285941%_ '4 '#f '#f)))
                 (##fast-call
                  andmap__1
                  gxc#!invariant-argument=?
                  __tmp293043
                  __tmp293042))
               '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f)
                                               (gxc#!type-subtype?
                                                (##unchecked-structure-ref
                                                 _%type-a285940%_
                                                 '3
                                                 '#f
                                                 '#f)
                                                _%type-b285941%_))
                                           '#f)))
                                  (if _%$e285957%_
                                      _%$e285957%_
                                      (let ((_%$e285963%_
                                             (if (##structure-instance-of?
                                                  _%type-a285940%_
                                                  'gxc#!values::t)
                                                 (if (##structure-instance-of?
                                                      _%type-b285941%_
                                                      'gxc#!values::t)
                                                     (let ((_%a285960%_
                                                            (##unchecked-structure-ref
                                                             _%type-a285940%_
                                                             '2
                                                             '#f
                                                             '#f))
                                                           (_%b285961%_
                                                            (##unchecked-structure-ref
                                                             _%type-b285941%_
                                                             '2
                                                             '#f
                                                             '#f)))
                                                       (if (##fx= (length _%a285960%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (length _%b285961%_))
                   (let ()
                     (##fast-call
                      andmap__1
                      gxc#!type-subtype?
                      _%a285960%_
                      _%b285961%_))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##structure-instance-of?
                                                          _%type-b285941%_
                                                          'gxc#!class::t)
                                                         (gxc#!class-subclass?
                                                          (gxc#optimizer-resolve-class
                                                           'subtype
                                                           'values::t)
                                                          _%type-b285941%_)
                                                         '#f))
                                                 '#f)))
                                        (if _%$e285963%_
                                            _%$e285963%_
                                            (let ((_%$e285970%_
                                                   (if (##structure-instance-of?
                                                        _%type-a285940%_
                                                        'gxc#!union::t)
                                                       (let ((__tmp293045
                                                              (lambda (_%$%g285965285967%_)
                                                                (gxc#!type-subtype?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g285965285967%_
                         _%type-b285941%_)))
                     (__tmp293044
                      (##unchecked-structure-ref _%type-a285940%_ '2 '#f '#f)))
                 (##fast-call andmap__0 __tmp293045 __tmp293044))
               '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$e285970%_
                                                  _%$e285970%_
                                                  (let ((_%$e285977%_
                                                         (if (##structure-instance-of?
                                                              _%type-b285941%_
                                                              'gxc#!union::t)
                                                             (let ((__tmp293047
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g285972285974%_)
                              (gxc#!type-subtype?
                               _%type-a285940%_
                               _%$%g285972285974%_)))
                           (__tmp293046
                            (##unchecked-structure-ref
                             _%type-b285941%_
                             '2
                             '#f
                             '#f)))
                       (##fast-call ormap__0 __tmp293047 __tmp293046))
                     '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e285977%_
                                                        _%$e285977%_
                                                        (let ((_%$e285980%_
                                                               (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%type-a285940%_
                            'gxc#!nullable::t)
                           (if (##structure-instance-of?
                                _%type-b285941%_
                                'gxc#!nullable::t)
                               '#f
                               (if (gxc#!type-subtype?
                                    (##unchecked-structure-ref
                                     _%type-a285940%_
                                     '2
                                     '#f
                                     '#f)
                                    _%type-b285941%_)
                                   (gxc#!type-subtype?
                                    (gxc#optimizer-resolve-class
                                     'subtype
                                     'false::t)
                                    _%type-b285941%_)
                                   '#f))
                           '#f)))
                  (if _%$e285980%_
                      _%$e285980%_
                      (let ((_%$e285986%_
                             (if (##structure-instance-of?
                                  _%type-b285941%_
                                  'gxc#!nullable::t)
                                 (let ((_%$e285983%_
                                        (eq? (##structure-ref
                                              _%type-a285940%_
                                              '1
                                              gxc#!type::t
                                              '#f)
                                             'false)))
                                   (if _%$e285983%_
                                       _%$e285983%_
                                       (gxc#!type-subtype?
                                        (if (##structure-instance-of?
                                             _%type-a285940%_
                                             'gxc#!nullable::t)
                                            (##unchecked-structure-ref
                                             _%type-a285940%_
                                             '2
                                             '#f
                                             '#f)
                                            _%type-a285940%_)
                                        (##unchecked-structure-ref
                                         _%type-b285941%_
                                         '2
                                         '#f
                                         '#f))))
                                 '#f)))
                        (if _%$e285986%_
                            _%$e285986%_
                            (let ((_%$e285989%_
                                   (if (##structure-instance-of?
                                        _%type-a285940%_
                                        'gxc#!procedure::t)
                                       (if (##structure-instance-of?
                                            _%type-b285941%_
                                            'gxc#!class::t)
                                           (eq? (##unchecked-structure-ref
                                                 _%type-b285941%_
                                                 '1
                                                 '#f
                                                 '#f)
                                                'procedure)
                                           '#f)
                                       '#f)))
                              (if _%$e285989%_
                                  _%$e285989%_
                                  (let ((_%$e285992%_
                                         (if (##structure-instance-of?
                                              _%type-a285940%_
                                              'gxc#!class::t)
                                             (if (##structure-instance-of?
                                                  _%type-b285941%_
                                                  'gxc#!class::t)
                                                 (gxc#!class-subclass?
                                                  _%type-a285940%_
                                                  _%type-b285941%_)
                                                 '#f)
                                             '#f)))
                                    (if _%$e285992%_
                                        _%$e285992%_
                                        (if (##structure-instance-of?
                                             _%type-a285940%_
                                             'gxc#!interface::t)
                                            (eq? (##structure-ref
                                                  _%type-b285941%_
                                                  '1
                                                  gxc#!type::t
                                                  '#f)
                                                 'interface-descriptor::t)
                                            '#f)))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              '#f)
          '#f)))
  (define gxc#!invariant-argument=?
    (lambda (_%a285931%_ _%b285932%_)
      (if (gxc#!type-subtype? _%a285931%_ _%b285932%_)
          (let ((_%$e285934%_ (eq? _%a285931%_ _%b285932%_)))
            (if _%$e285934%_
                _%$e285934%_
                (let ((_%$e285937%_
                       (if (##structure-instance-of?
                            _%a285931%_
                            'gxc#!application::t)
                           (##structure-instance-of?
                            _%b285932%_
                            'gxc#!application::t)
                           '#f)))
                  (if _%$e285937%_
                      _%$e285937%_
                      (gxc#!type-subtype? _%b285932%_ _%a285931%_)))))
          '#f)))
  (define gxc#!class-subclass?
    (lambda (_%klass-a285882%_ _%klass-b285883%_)
      (let ((_%$e285885%_
             (eq? (##structure-ref _%klass-a285882%_ '1 gxc#!type::t '#f)
                  (##structure-ref _%klass-b285883%_ '1 gxc#!type::t '#f))))
        (if _%$e285885%_
            _%$e285885%_
            (let ((_%klass-id-b285888%_
                   (##structure-ref _%klass-b285883%_ '1 gxc#!type::t '#f))
                  (_%precedence-list285889%_
                   (##structure-ref _%klass-a285882%_ '3 gxc#!class::t '#f)))
              (let _%loop285891%_ ((_%rest285893%_ _%precedence-list285889%_))
                (let* ((_%$%rest285894285902%_ _%rest285893%_)
                       (_%$%else285896285910%_ (lambda () '#f))
                       (_%$%K285898285919%_
                        (lambda (_%rest285913%_ _%klass-name285914%_)
                          (let ((_%$e285916%_
                                 (eq? (##unchecked-structure-ref
                                       (gxc#optimizer-resolve-class
                                        (list 'subclass?
                                              _%klass-a285882%_
                                              _%klass-b285883%_)
                                        _%klass-name285914%_)
                                       '1
                                       '#f
                                       '#f)
                                      _%klass-id-b285888%_)))
                            (if _%$e285916%_
                                _%$e285916%_
                                (let ()
                                  (declare (not safe))
                                  (_%loop285891%_ _%rest285913%_)))))))
                  (if (pair? _%$%rest285894285902%_)
                      (let ((_%$%hd285899285922%_
                             (##car _%$%rest285894285902%_))
                            (_%$%tl285900285924%_
                             (##cdr _%$%rest285894285902%_)))
                        (let* ((_%klass-name285927%_ _%$%hd285899285922%_)
                               (_%rest285929%_ _%$%tl285900285924%_))
                          (declare (not safe))
                          (_%$%K285898285919%_
                           _%rest285929%_
                           _%klass-name285927%_)))
                      (let ()
                        (declare (not safe))
                        (_%$%else285896285910%_))))))))))
  (define gxc#!class-primitive-leaf?
    (lambda (_%klass285880%_)
      (memq (##structure-ref _%klass285880%_ '1 gxc#!type::t '#f)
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
    (lambda (_%klass285831%_)
      (if (##structure-ref _%klass285831%_ '7 gxc#!class::t '#f)
          _%klass285831%_
          (let _%loop285833%_ ((_%rest285835%_
                                (##structure-ref
                                 _%klass285831%_
                                 '3
                                 gxc#!class::t
                                 '#f)))
            (let* ((_%$%rest285836285844%_ _%rest285835%_)
                   (_%$%else285838285852%_ (lambda () '#f))
                   (_%$%K285840285868%_
                    (lambda (_%rest285855%_ _%name285856%_)
                      (let ((_%super285858%_
                             (gxc#optimizer-resolve-class
                              'struct-base
                              _%name285856%_)))
                        (if (##unchecked-structure-ref
                             _%super285858%_
                             '7
                             '#f
                             '#f)
                            _%super285858%_
                            (let ()
                              (declare (not safe))
                              (_%loop285833%_ _%rest285855%_)))))))
              (if (pair? _%$%rest285836285844%_)
                  (let ((_%$%hd285841285871%_ (##car _%$%rest285836285844%_))
                        (_%$%tl285842285873%_ (##cdr _%$%rest285836285844%_)))
                    (let* ((_%name285876%_ _%$%hd285841285871%_)
                           (_%rest285878%_ _%$%tl285842285873%_))
                      (declare (not safe))
                      (_%$%K285840285868%_ _%rest285878%_ _%name285876%_)))
                  (let () (declare (not safe)) (_%$%else285838285852%_))))))))
  (define gxc#!type-disjoint?
    (lambda (_%type-a285769%_ _%type-b285770%_)
      (if (or (not _%type-a285769%_)
              (not _%type-b285770%_)
              (##structure-instance-of? _%type-a285769%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-b285770%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-a285769%_ 'gxc#!nullable::t)
              (##structure-instance-of? _%type-b285770%_ 'gxc#!nullable::t))
          '#f
          (if (##structure-instance-of? _%type-a285769%_ 'gxc#!union::t)
              (let ((__tmp293049
                     (lambda (_%$%g285788285790%_)
                       (gxc#!type-disjoint?
                        _%$%g285788285790%_
                        _%type-b285770%_)))
                    (__tmp293048
                     (##unchecked-structure-ref _%type-a285769%_ '2 '#f '#f)))
                (##fast-call andmap__0 __tmp293049 __tmp293048))
              (if (##structure-instance-of? _%type-b285770%_ 'gxc#!union::t)
                  (let ((__tmp293051
                         (lambda (_%$%g285793285795%_)
                           (gxc#!type-disjoint?
                            _%type-a285769%_
                            _%$%g285793285795%_)))
                        (__tmp293050
                         (##unchecked-structure-ref
                          _%type-b285770%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp293051 __tmp293050))
                  (if (or (gxc#!type-subtype?
                           _%type-a285769%_
                           _%type-b285770%_)
                          (gxc#!type-subtype?
                           _%type-b285770%_
                           _%type-a285769%_))
                      '#f
                      (if (##structure-instance-of?
                           _%type-a285769%_
                           'gxc#!application::t)
                          (gxc#!type-disjoint?
                           (##unchecked-structure-ref
                            _%type-a285769%_
                            '3
                            '#f
                            '#f)
                           _%type-b285770%_)
                          (if (##structure-instance-of?
                               _%type-b285770%_
                               'gxc#!application::t)
                              (gxc#!type-disjoint?
                               _%type-a285769%_
                               (##unchecked-structure-ref
                                _%type-b285770%_
                                '3
                                '#f
                                '#f))
                              (if (and (##structure-instance-of?
                                        _%type-a285769%_
                                        'gxc#!values::t)
                                       (##structure-instance-of?
                                        _%type-b285770%_
                                        'gxc#!values::t))
                                  (let ((_%a285805%_
                                         (##unchecked-structure-ref
                                          _%type-a285769%_
                                          '2
                                          '#f
                                          '#f))
                                        (_%b285806%_
                                         (##unchecked-structure-ref
                                          _%type-b285770%_
                                          '2
                                          '#f
                                          '#f)))
                                    (let ((_%$e285808%_
                                           (not (##fx= (length _%a285805%_)
                                                       (length _%b285806%_)))))
                                      (if _%$e285808%_
                                          _%$e285808%_
                                          (let ()
                                            (##fast-call
                                             ormap__1
                                             gxc#!type-disjoint?
                                             _%a285805%_
                                             _%b285806%_)))))
                                  (if (##structure-instance-of?
                                       _%type-a285769%_
                                       'gxc#!values::t)
                                      (gxc#!type-disjoint?
                                       (gxc#optimizer-resolve-class
                                        'disjoint
                                        'values::t)
                                       _%type-b285770%_)
                                      (if (##structure-instance-of?
                                           _%type-b285770%_
                                           'gxc#!values::t)
                                          (gxc#!type-disjoint?
                                           _%type-b285770%_
                                           _%type-a285769%_)
                                          (if (##structure-instance-of?
                                               _%type-a285769%_
                                               'gxc#!procedure::t)
                                              (gxc#!type-disjoint?
                                               (gxc#optimizer-resolve-class
                                                'disjoint
                                                'procedure::t)
                                               _%type-b285770%_)
                                              (if (##structure-instance-of?
                                                   _%type-b285770%_
                                                   'gxc#!procedure::t)
                                                  (gxc#!type-disjoint?
                                                   _%type-a285769%_
                                                   (gxc#optimizer-resolve-class
                                                    'disjoint
                                                    'procedure::t))
                                                  (if (and (##structure-instance-of?
                                                            _%type-a285769%_
                                                            'gxc#!class::t)
                                                           (##structure-instance-of?
                                                            _%type-b285770%_
                                                            'gxc#!class::t))
                                                      (if (or (##unchecked-structure-ref
                                                               _%type-a285769%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (##unchecked-structure-ref
                                                               _%type-b285770%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-a285769%_)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-b285770%_))
                                                          '#t
                                                          (let ((_%base-a285827%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#!class-struct-base _%type-a285769%_))
                        (_%base-b285828%_
                         (gxc#!class-struct-base _%type-b285770%_)))
                    (if _%base-a285827%_
                        (if _%base-b285828%_
                            (if (gxc#!class-subclass?
                                 _%base-a285827%_
                                 _%base-b285828%_)
                                '#f
                                (not (gxc#!class-subclass?
                                      _%base-b285828%_
                                      _%base-a285827%_)))
                            '#f)
                        '#f)))
              '#f))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#!interface-instance?
    (lambda (_%type285767%_)
      (if (##structure-instance-of? _%type285767%_ 'gxc#!class::t)
          (memq 'interface-instance::t
                (##unchecked-structure-ref _%type285767%_ '3 '#f '#f))
          '#f)))
  (define gxc#!procedure-origin
    (lambda (_%proc285758%_)
      (let ((_%proc285763%_
             (let ((_%val285760%_ _%proc285758%_))
               (if (##structure-instance-of? _%val285760%_ 'gxc#!procedure::t)
                   _%val285760%_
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
                        _%val285760%_))
                     '#!void)))))
        (if (##unchecked-structure-ref _%proc285763%_ '2 '#f '#f)
            (##direct-structure-ref
             (##unchecked-structure-ref _%proc285763%_ '2 '#f '#f)
             '5
             gxc#!signature::t
             '#f)
            '#f))))
  (define gxc#optimizer-type-table
    (lambda (_%local?285756%_)
      (if _%local?285756%_
          (let () (declare (not safe)) (gxc#current-compile-local-type))
          (##structure-ref
           (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
           '1
           gxc#optimizer-info::t
           '#f))))
  (define gxc#optimizer-declare-type!__%
    (lambda (_%sym285694%_ _%type285695%_ _%local?285696%_)
      (if (##structure-instance-of? _%type285695%_ 'gxc#!type::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !type"
                   _%sym285694%_
                   _%type285695%_)))
      (let ()
        (declare (not safe))
        (gxc#verbose '"declare-type " _%sym285694%_ '" " _%type285695%_))
      (let* ((_%h285704%_ (gxc#optimizer-type-table _%local?285696%_))
             (_%key285707%_ _%sym285694%_)
             (_%value285710%_ _%type285695%_))
        (if (##structure-instance-of? _%h285704%_ 'Table::template::t)
            (let* ((_%key285732%_
                    (let ((_%owner285724%_ _%h285704%_)
                          (_%candidate285726%_ _%key285707%_))
                      ((let* ((_%obj285729%_ _%owner285724%_)
                              (__method292896
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj285729%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method292896
                             (let ()
                               (declare (not safe))
                               (__method292896 _%obj285729%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj285729%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate285726%_)))
                   (_%value285742%_
                    (let ((_%owner285734%_ _%h285704%_)
                          (_%candidate285736%_ _%value285710%_))
                      ((let* ((_%obj285739%_ _%owner285734%_)
                              (__method292897
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj285739%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method292897
                             (let ()
                               (declare (not safe))
                               (__method292897 _%obj285739%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj285739%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate285736%_))))
              (##fast-call
               __hash-put!
               _%h285704%_
               _%key285732%_
               _%value285742%_))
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
                 _%h285704%_))
              '#!void)))))
  (define gxc#optimizer-declare-type!__0
    (lambda (_%sym285747%_ _%type285748%_)
      (let ((_%local?285750%_ '#f))
        (gxc#optimizer-declare-type!__%
         _%sym285747%_
         _%type285748%_
         _%local?285750%_))))
  (define gxc#optimizer-declare-type!
    (lambda (_g293052_ _g293053_ #!optional (_g293054_ '#!missing-argument))
      (cond ((##eq? _g293054_ '#!missing-argument)
             (gxc#optimizer-declare-type!__0 _g293052_ _g293053_))
            (else
             (gxc#optimizer-declare-type!__% _g293052_ _g293053_ _g293054_)))))
  (define gxc#optimizer-declare-class!
    (lambda (_%sym285551%_ _%type285552%_)
      (if (##structure-instance-of? _%type285552%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym285551%_
                   _%type285552%_)))
      (let ((_%table285554%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp293055
               (let () (##fast-call __struct->list _%type285552%_))))
          (declare (not safe))
          (gxc#verbose '"declare-class " _%sym285551%_ '" " __tmp293055))
        (let* ((_%h285563%_
                (##structure-ref
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))
                 '5
                 gxc#optimizer-info::t
                 '#f))
               (_%key285566%_
                (##unchecked-structure-ref _%type285552%_ '1 '#f '#f))
               (_%value285569%_ _%type285552%_)
               (_%key285591%_
                (let ((_%owner285583%_ _%h285563%_)
                      (_%candidate285585%_ _%key285566%_))
                  _%candidate285585%_))
               (_%value285601%_
                (let ((_%owner285593%_ _%h285563%_)
                      (_%candidate285595%_ _%value285569%_))
                  _%candidate285595%_)))
          (##fast-call __hash-put! _%h285563%_ _%key285591%_ _%value285601%_))
        (let* ((_%h285608%_ _%table285554%_)
               (_%key285611%_ _%sym285551%_)
               (_%value285614%_ _%type285552%_)
               (_%key285636%_
                (let ((_%owner285628%_ _%h285608%_)
                      (_%candidate285630%_ _%key285611%_))
                  _%candidate285630%_))
               (_%value285646%_
                (let ((_%owner285638%_ _%h285608%_)
                      (_%candidate285640%_ _%value285614%_))
                  _%candidate285640%_)))
          (##fast-call __hash-put! _%h285608%_ _%key285636%_ _%value285646%_))
        (let* ((_%h285653%_ _%table285554%_)
               (_%key285656%_ _%type285552%_)
               (_%value285659%_ _%sym285551%_)
               (_%key285681%_
                (let ((_%owner285673%_ _%h285653%_)
                      (_%candidate285675%_ _%key285656%_))
                  _%candidate285675%_))
               (_%value285691%_
                (let ((_%owner285683%_ _%h285653%_)
                      (_%candidate285685%_ _%value285659%_))
                  _%candidate285685%_)))
          (##fast-call
           __hash-put!
           _%h285653%_
           _%key285681%_
           _%value285691%_)))))
  (define gxc#optimizer-declare-builtin-class!
    (lambda (_%sym285513%_ _%type285514%_)
      (if (##structure-instance-of? _%type285514%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym285513%_
                   _%type285514%_)))
      (let ((_%table285516%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (if (let* ((_%h285525%_ _%table285516%_)
                   (_%key285528%_ _%sym285513%_)
                   (_%key285549%_
                    (let ((_%owner285541%_ _%h285525%_)
                          (_%candidate285543%_ _%key285528%_))
                      _%candidate285543%_)))
              (##fast-call __hash-get _%h285525%_ _%key285549%_))
            '#!void
            (gxc#optimizer-declare-class! _%sym285513%_ _%type285514%_)))))
  (define gxc#optimizer-clear-type!
    (lambda (_%sym285448%_)
      (let () (declare (not safe)) (gxc#verbose '"clear-type " _%sym285448%_))
      (let* ((_%h285456%_
              (let () (declare (not safe)) (gxc#current-compile-local-type)))
             (_%key285459%_ _%sym285448%_))
        (if (##structure-instance-of? _%h285456%_ 'Table::template::t)
            (let ((_%key285480%_
                   (let ((_%owner285472%_ _%h285456%_)
                         (_%candidate285474%_ _%key285459%_))
                     ((let* ((_%obj285477%_ _%owner285472%_)
                             (__method292898
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj285477%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method292898
                            (let ()
                              (declare (not safe))
                              (__method292898 _%obj285477%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj285477%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate285474%_))))
              (##fast-call __hash-remove! _%h285456%_ _%key285480%_))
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
                 _%h285456%_))
              '#!void)))
      (let* ((_%h285487%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '1
               gxc#optimizer-info::t
               '#f))
             (_%key285490%_ _%sym285448%_)
             (_%key285511%_
              (let ((_%owner285503%_ _%h285487%_)
                    (_%candidate285505%_ _%key285490%_))
                _%candidate285505%_)))
        (##fast-call __hash-remove! _%h285487%_ _%key285511%_))))
  (define gxc#optimizer-declare-method!__%
    (lambda (_%type-t285243%_ _%method285244%_ _%sym285245%_ _%rebind?285246%_)
      (let* ((_%h285254%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key285257%_ _%sym285245%_)
             (_%value285260%_ '#t)
             (_%key285282%_
              (let ((_%owner285274%_ _%h285254%_)
                    (_%candidate285276%_ _%key285257%_))
                _%candidate285276%_))
             (_%value285292%_
              (let ((_%owner285284%_ _%h285254%_)
                    (_%candidate285286%_ _%value285260%_))
                _%candidate285286%_)))
        (##fast-call __hash-put! _%h285254%_ _%key285282%_ _%value285292%_))
      (let ((_%klass285294%_ (gxc#optimizer-lookup-class _%type-t285243%_)))
        (if _%klass285294%_
            (let* ((_%vtab285296%_ (gxc#!class-method-table _%klass285294%_))
                   (_%$e285331%_
                    (let* ((_%h285305%_ _%vtab285296%_)
                           (_%key285308%_ _%method285244%_)
                           (_%key285329%_
                            (let ((_%owner285321%_ _%h285305%_)
                                  (_%candidate285323%_ _%key285308%_))
                              _%candidate285323%_)))
                      (##fast-call __hash-get _%h285305%_ _%key285329%_))))
              (if _%$e285331%_
                  (let ((_%existing285334%_ _%$e285331%_))
                    (if _%rebind?285246%_
                        (let ()
                          (let ()
                            (declare (not safe))
                            (gxc#verbose
                             '"declare-method: rebind existing method"
                             _%type-t285243%_
                             '" "
                             _%method285244%_))
                          (let* ((_%h285345%_ _%vtab285296%_)
                                 (_%key285348%_ _%method285244%_)
                                 (_%value285351%_ _%sym285245%_)
                                 (_%key285373%_
                                  (let ((_%owner285365%_ _%h285345%_)
                                        (_%candidate285367%_ _%key285348%_))
                                    _%candidate285367%_))
                                 (_%value285383%_
                                  (let ((_%owner285375%_ _%h285345%_)
                                        (_%candidate285377%_ _%value285351%_))
                                    _%candidate285377%_)))
                            (##fast-call
                             __hash-put!
                             _%h285345%_
                             _%key285373%_
                             _%value285383%_)))
                        (if (eq? _%existing285334%_ _%sym285245%_)
                            '#!void
                            (let ((__tmp293056
                                   (list 'bind-method!
                                         _%type-t285243%_
                                         _%method285244%_
                                         _%sym285245%_)))
                              (declare (not safe))
                              (gxc#raise-compile-error
                               '"declare-method: duplicate method declaration"
                               __tmp293056
                               _%method285244%_)))))
                  (let ()
                    (let ()
                      (declare (not safe))
                      (gxc#verbose
                       '"declare-method "
                       _%type-t285243%_
                       '" "
                       _%method285244%_
                       '" => "
                       _%sym285245%_))
                    (let* ((_%h285394%_ _%vtab285296%_)
                           (_%key285397%_ _%method285244%_)
                           (_%value285400%_ _%sym285245%_)
                           (_%key285422%_
                            (let ((_%owner285414%_ _%h285394%_)
                                  (_%candidate285416%_ _%key285397%_))
                              _%candidate285416%_))
                           (_%value285432%_
                            (let ((_%owner285424%_ _%h285394%_)
                                  (_%candidate285426%_ _%value285400%_))
                              _%candidate285426%_)))
                      (##fast-call
                       __hash-put!
                       _%h285394%_
                       _%key285422%_
                       _%value285432%_)))))
            (let ()
              (declare (not safe))
              (gxc#verbose
               '"declare-method: unknown class"
               _%type-t285243%_))))))
  (define gxc#optimizer-declare-method!__0
    (lambda (_%type-t285437%_ _%method285438%_ _%sym285439%_)
      (let ((_%rebind?285441%_ '#f))
        (gxc#optimizer-declare-method!__%
         _%type-t285437%_
         _%method285438%_
         _%sym285439%_
         _%rebind?285441%_))))
  (define gxc#optimizer-declare-method!
    (lambda (_g293057_
             _g293058_
             _g293059_
             #!optional
             (_g293060_ '#!missing-argument))
      (cond ((##eq? _g293060_ '#!missing-argument)
             (gxc#optimizer-declare-method!__0 _g293057_ _g293058_ _g293059_))
            (else
             (gxc#optimizer-declare-method!__%
              _g293057_
              _g293058_
              _g293059_
              _g293060_)))))
  (define gxc#optimizer-lookup-type
    (lambda (_%sym285162%_)
      (let ((_%$e285164%_
             (let ((__tmp293061
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-path-type))))
               (##fast-call agetq__0 _%sym285162%_ __tmp293061))))
        (if _%$e285164%_
            _%$e285164%_
            (let ((_%$e285207%_
                   (let ((_%$%ht285166285168%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-local-type))))
                     (if _%$%ht285166285168%_
                         (let* ((_%ht285170%_ _%$%ht285166285168%_)
                                (_%h285181%_ _%ht285170%_)
                                (_%key285184%_ _%sym285162%_))
                           (if (##structure-instance-of?
                                _%h285181%_
                                'Table::template::t)
                               (let ((_%key285205%_
                                      (let ((_%owner285197%_ _%h285181%_)
                                            (_%candidate285199%_
                                             _%key285184%_))
                                        ((let* ((_%obj285202%_ _%owner285197%_)
                                                (__method292899
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj285202%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method292899
                                               (let ()
                                                 (declare (not safe))
                                                 (__method292899
                                                  _%obj285202%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj285202%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate285199%_))))
                                 (##fast-call
                                  __hash-get
                                  _%h285181%_
                                  _%key285205%_))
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
                                    _%h285181%_))
                                 '#!void)))
                         '#f))))
              (if _%$e285207%_
                  _%$e285207%_
                  (let* ((_%h285216%_
                          (##structure-ref
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimizer-info))
                           '1
                           gxc#optimizer-info::t
                           '#f))
                         (_%key285219%_ _%sym285162%_)
                         (_%key285240%_
                          (let ((_%owner285232%_ _%h285216%_)
                                (_%candidate285234%_ _%key285219%_))
                            _%candidate285234%_)))
                    (##fast-call __hash-get _%h285216%_ _%key285240%_))))))))
  (define gxc#optimizer-resolve-type
    (lambda (_%sym285155%_)
      (let ((_%$%type285156285158%_ (gxc#optimizer-lookup-type _%sym285155%_)))
        (if _%$%type285156285158%_
            (let ((_%type285160%_ _%$%type285156285158%_))
              (if (##structure-instance-of? _%type285160%_ 'gxc#!alias::t)
                  (gxc#optimizer-resolve-type
                   (##unchecked-structure-ref _%type285160%_ '1 '#f '#f))
                  _%type285160%_))
            '#f))))
  (define gxc#optimizer-lookup-class
    (lambda (_%sym285118%_)
      (let* ((_%table285120%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%h285129%_ _%table285120%_)
             (_%key285132%_ _%sym285118%_)
             (_%key285153%_
              (let ((_%owner285145%_ _%h285129%_)
                    (_%candidate285147%_ _%key285132%_))
                _%candidate285147%_)))
        (##fast-call __hash-get _%h285129%_ _%key285153%_))))
  (define gxc#optimizer-resolve-class
    (lambda (_%where285103%_ _%sym285104%_)
      (let ((_%$e285107%_ (gxc#optimizer-lookup-class _%sym285104%_)))
        (if _%$e285107%_
            (let ((_%val285114%_ _%$e285107%_))
              (if (##structure-instance-of? _%val285114%_ 'gxc#!class::t)
                  _%val285114%_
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
                       _%val285114%_))
                    '#!void)))
            (let ()
              (let ()
                (declare (not safe))
                (gxc#raise-compile-error
                 '"unknown class"
                 _%where285103%_
                 _%sym285104%_))
              '#!void)))))
  (define gxc#proof-arm::t
    (let ((__tmp293063 (list))
          (__tmp293062
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#proof-arm::t
       'proof-arm
       __tmp293063
       '(arity atoms)
       __tmp293062
       '#f)))
  (define gxc#proof-arm?
    (let () (##fast-call __make-class-predicate gxc#proof-arm::t)))
  (define gxc#make-proof-arm
    (lambda _%$args285100%_
      (##apply make-instance gxc#proof-arm::t _%$args285100%_)))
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
    (lambda (_%arm285095%_ _%n285096%_)
      (let ((_%arity285098%_
             (##direct-structure-ref _%arm285095%_ '1 gxc#proof-arm::t '#f)))
        (if (fixnum? _%arity285098%_)
            (fx= _%n285096%_ _%arity285098%_)
            (fx>= _%n285096%_ (car _%arity285098%_))))))
  (define gxc#nominal-predicate-class
    (lambda (_%name285085%_)
      (let ((_%$%type285086285088%_
             (gxc#optimizer-resolve-type _%name285085%_)))
        (if _%$%type285086285088%_
            (let ((_%type285090%_ _%$%type285086285088%_))
              (if (or (##structure-instance-of?
                       _%type285090%_
                       'gxc#!predicate::t)
                      (##structure-instance-of?
                       _%type285090%_
                       'gxc#!primitive-predicate::t))
                  (gxc#optimizer-lookup-class
                   (##structure-ref _%type285090%_ '1 gxc#!type::t '#f))
                  '#f))
            '#f))))
  (define gxc#narrower-known-type
    (lambda (_%known285076%_ _%learned285077%_)
      (if (or (not _%learned285077%_)
              (##structure-instance-of? _%known285076%_ 'gxc#!parameter::t)
              (and _%known285076%_
                   (gxc#!type-subtype? _%known285076%_ _%learned285077%_)))
          _%known285076%_
          _%learned285077%_)))
  (define gxc#predicate-domain-types
    (lambda (_%name284791%_ _%arity284792%_)
      (letrec* ((_%info284794%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))))
        (let ((_%$e284798%_
               (if (= _%arity284792%_ '1)
                   (gxc#nominal-predicate-class _%name284791%_)
                   '#f)))
          (if _%$e284798%_
              (let ((_%klass284801%_ _%$e284798%_))
                (cons (cons '0 _%klass284801%_) '()))
              (let ((_%$e284846%_
                     (let ((_%$%arms284802284836%_
                            (let* ((_%h284810%_
                                    (##structure-ref
                                     _%info284794%_
                                     '10
                                     gxc#optimizer-info::t
                                     '#f))
                                   (_%key284813%_ _%name284791%_)
                                   (_%key284834%_
                                    (let ((_%owner284826%_ _%h284810%_)
                                          (_%candidate284828%_ _%key284813%_))
                                      _%candidate284828%_)))
                              (##fast-call
                               __hash-get
                               _%h284810%_
                               _%key284834%_))))
                       (if _%$%arms284802284836%_
                           (let* ((_%arms284839%_ _%$%arms284802284836%_)
                                  (__tmp293064
                                   (lambda (_%$%g284841284843%_)
                                     (gxc#proof-arm-accepts?
                                      _%$%g284841284843%_
                                      _%arity284792%_))))
                             (##fast-call find __tmp293064 _%arms284839%_))
                           '#f))))
                (if _%$e284846%_
                    (let ((_%arm284849%_ _%$e284846%_))
                      (let ((__tmp293066
                             (lambda (_%atom284851%_)
                               (let* ((_%$%atom284852284866%_ _%atom284851%_)
                                      (_%$%else284854284874%_ (lambda () '#f))
                                      (_%$%K284856284885%_
                                       (lambda (_%index284877%_ _%pred284878%_)
                                         (let ((_%$%klass284879284881%_
                                                (gxc#nominal-predicate-class
                                                 _%pred284878%_)))
                                           (if _%$%klass284879284881%_
                                               (let ((_%klass284883%_
                                                      _%$%klass284879284881%_))
                                                 (cons _%index284877%_
                                                       _%klass284883%_))
                                               '#f)))))
                                 (if (pair? _%$%atom284852284866%_)
                                     (let ((_%$%hd284857284888%_
                                            (##car _%$%atom284852284866%_))
                                           (_%$%tl284858284890%_
                                            (##cdr _%$%atom284852284866%_)))
                                       (let ((_%pred284893%_
                                              _%$%hd284857284888%_))
                                         (if (pair? _%$%tl284858284890%_)
                                             (let ((_%$%hd284859284895%_
                                                    (##car _%$%tl284858284890%_))
                                                   (_%$%tl284860284897%_
                                                    (##cdr _%$%tl284858284890%_)))
                                               (if (pair? _%$%hd284859284895%_)
                                                   (let ((_%$%hd284861284900%_
                                                          (##car _%$%hd284859284895%_))
                                                         (_%$%tl284862284902%_
                                                          (##cdr _%$%hd284859284895%_)))
                                                     (if (##eq? _%$%hd284861284900%_
                                                                'arg)
                                                         (if (pair? _%$%tl284862284902%_)
                                                             (let ((_%$%hd284863284905%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl284862284902%_))
                           (_%$%tl284864284907%_ (##cdr _%$%tl284862284902%_)))
                       (let ((_%index284910%_ _%$%hd284863284905%_))
                         (if (null? _%$%tl284864284907%_)
                             (if (null? _%$%tl284860284897%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K284856284885%_
                                    _%index284910%_
                                    _%pred284893%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else284854284874%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else284854284874%_)))))
                     (let () (declare (not safe)) (_%$%else284854284874%_)))
                 (let () (declare (not safe)) (_%$%else284854284874%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else284854284874%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else284854284874%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else284854284874%_))))))
                            (__tmp293065
                             (let ((_%$e284912%_
                                    (##direct-structure-ref
                                     _%arm284849%_
                                     '2
                                     gxc#proof-arm::t
                                     '#f)))
                               (if _%$e284912%_ _%$e284912%_ '()))))
                        (##fast-call filter-map__0 __tmp293066 __tmp293065)))
                    (let ((_%$e285070%_
                           (if (= _%arity284792%_ '1)
                               (let ((__tmp293068
                                      (lambda (_%rule284915%_)
                                        (let* ((_%$%rule284916284946%_
                                                _%rule284915%_)
                                               (_%$%else284919284954%_
                                                (lambda () '#f)))
                                          (let ((_%$%K284932284997%_
                                                 (lambda (_%klass284994%_
                                                          _%p284995%_)
                                                   (if (eq? _%p284995%_
                                                            _%name284791%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name284791%_
                                                        _%klass284994%_)
                                                       '#f)))
                                                (_%$%K284921284961%_
                                                 (lambda (_%term284958%_
                                                          _%p284959%_)
                                                   (if (eq? _%p284959%_
                                                            _%name284791%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name284791%_
                                                        _%term284958%_)
                                                       '#f))))
                                            (if (pair? _%$%rule284916284946%_)
                                                (let ((_%$%tl284934285000%_
                                                       (##cdr _%$%rule284916284946%_)))
                                                  (if (pair? _%$%tl284934285000%_)
                                                      (let ((_%$%tl284936285005%_
                                                             (##cdr _%$%tl284934285000%_))
                                                            (_%$%hd284935285003%_
                                                             (##car _%$%tl284934285000%_)))
                                                        (if (pair? _%$%hd284935285003%_)
                                                            (let ((_%$%tl284940285010%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%hd284935285003%_))
                          (_%$%hd284939285008%_ (##car _%$%hd284935285003%_)))
                      (if (##eq? _%$%hd284939285008%_ 'predicate-domain)
                          (if (pair? _%$%tl284940285010%_)
                              (let ((_%$%tl284942285015%_
                                     (##cdr _%$%tl284940285010%_))
                                    (_%$%hd284941285013%_
                                     (##car _%$%tl284940285010%_)))
                                (if (pair? _%$%tl284942285015%_)
                                    (let ((_%$%tl284944285022%_
                                           (##cdr _%$%tl284942285015%_))
                                          (_%$%hd284943285020%_
                                           (##car _%$%tl284942285015%_)))
                                      (if (null? _%$%tl284944285022%_)
                                          (if (pair? _%$%tl284936285005%_)
                                              (let ((_%$%tl284938285029%_
                                                     (##cdr _%$%tl284936285005%_))
                                                    (_%$%hd284937285027%_
                                                     (##car _%$%tl284936285005%_)))
                                                (if (null? _%$%hd284937285027%_)
                                                    (if (null? _%$%tl284938285029%_)
                                                        (let ((_%p285018%_
                                                               _%$%hd284941285013%_)
                                                              (_%klass285025%_
                                                               _%$%hd284943285020%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K284932284997%_
                                                             _%klass285025%_
                                                             _%p285018%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else284919284954%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else284919284954%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else284919284954%_)))
                                          (if (pair? _%$%tl284936285005%_)
                                              (let ((_%$%tl284927284988%_
                                                     (##cdr _%$%tl284936285005%_))
                                                    (_%$%hd284926284986%_
                                                     (##car _%$%tl284936285005%_)))
                                                (if (null? _%$%hd284926284986%_)
                                                    (if (null? _%$%tl284927284988%_)
                                                        (let ((_%p284982%_
                                                               _%$%hd284941285013%_)
                                                              (_%term284984%_
                                                               _%$%tl284942285015%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K284921284961%_
                                                             _%term284984%_
                                                             _%p284982%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else284919284954%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else284919284954%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else284919284954%_)))))
                                    (if (pair? _%$%tl284936285005%_)
                                        (let ((_%$%tl284927284988%_
                                               (##cdr _%$%tl284936285005%_))
                                              (_%$%hd284926284986%_
                                               (##car _%$%tl284936285005%_)))
                                          (if (null? _%$%hd284926284986%_)
                                              (if (null? _%$%tl284927284988%_)
                                                  (let ((_%p284982%_
                                                         _%$%hd284941285013%_)
                                                        (_%term284984%_
                                                         _%$%tl284942285015%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K284921284961%_
                                                       _%term284984%_
                                                       _%p284982%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else284919284954%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else284919284954%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else284919284954%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else284919284954%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else284919284954%_))))
                    (let () (declare (not safe)) (_%$%else284919284954%_))))
              (let () (declare (not safe)) (_%$%else284919284954%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else284919284954%_)))))))
                                     (__tmp293067
                                      (let* ((_%h285040%_
                                              (##structure-ref
                                               _%info284794%_
                                               '9
                                               gxc#optimizer-info::t
                                               '#f))
                                             (_%key285043%_ 'predicate-domain)
                                             (_%default285046%_ '())
                                             (_%key285068%_
                                              (let ((_%owner285060%_
                                                     _%h285040%_)
                                                    (_%candidate285062%_
                                                     _%key285043%_))
                                                _%candidate285062%_)))
                                        (##fast-call
                                         __hash-ref__case1
                                         _%h285040%_
                                         _%key285068%_
                                         _%default285046%_))))
                                 (##fast-call
                                  ormap__0
                                  __tmp293068
                                  __tmp293067))
                               '#f)))
                      (if _%$e285070%_
                          (let ((_%klass285073%_ _%$e285070%_))
                            (cons (cons '0 _%klass285073%_) '()))
                          '())))))))))
  (define gxc#unary-predicate-domain
    (lambda (_%name284786%_)
      (let ((__tmp293070
             (lambda (_%entry284788%_ _%type284789%_)
               (gxc#narrower-known-type _%type284789%_ (cdr _%entry284788%_))))
            (__tmp293069 (gxc#predicate-domain-types _%name284786%_ '1)))
        (##fast-call foldl__0 __tmp293070 '#f __tmp293069))))
  (define gxc#optimizer-lookup-class-name
    (lambda (_%klass284752%_)
      (let* ((_%h284760%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%key284763%_ _%klass284752%_)
             (_%key284784%_
              (let ((_%owner284776%_ _%h284760%_)
                    (_%candidate284778%_ _%key284763%_))
                _%candidate284778%_)))
        (##fast-call __hash-get _%h284760%_ _%key284784%_))))
  (define gxc#admit-type-operation-rules!
    (lambda (_%name284468%_ _%meta284469%_)
      (letrec* ((_%info284471%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info)))
                (_%family284474%_
                 (if (pair? _%name284468%_)
                     (##last _%name284468%_)
                     _%name284468%_)))
        (if (let* ((_%h284481%_
                    (##structure-ref
                     _%info284471%_
                     '12
                     gxc#optimizer-info::t
                     '#f))
                   (_%key284484%_ _%family284474%_)
                   (_%key284505%_
                    (let ((_%owner284497%_ _%h284481%_)
                          (_%candidate284499%_ _%key284484%_))
                      _%candidate284499%_)))
              (##fast-call __hash-get _%h284481%_ _%key284505%_))
            '#!void
            (let ((_%$%project284506284508%_
                   (let ()
                     (##fast-call
                      method-ref
                      _%meta284469%_
                      ':type-operation-rules))))
              (if _%$%project284506284508%_
                  (let ((_%project284510%_ _%$%project284506284508%_))
                    (for-each
                     (lambda (_%rule284512%_)
                       (let* ((_%$%rule284513284532%_ _%rule284512%_)
                              (_%$%E284515284535%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%rule284513284532%_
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
                              (_%$%K284516284659%_
                               (lambda (_%value284538%_
                                        _%field284539%_
                                        _%receiver284540%_
                                        _%family284541%_
                                        _%arity284542%_
                                        _%relation284543%_)
                                 (let ((_%op284545%_
                                        (let ((__tmp293071
                                               (car _%rule284512%_)))
                                          (##fast-call
                                           gxc#identifier-symbol
                                           __tmp293071)))
                                       (_%table284546%_
                                        (##structure-ref
                                         _%info284471%_
                                         '13
                                         gxc#optimizer-info::t
                                         '#f)))
                                   (let* ((_%h284560%_ _%table284546%_)
                                          (_%key284563%_ _%op284545%_)
                                          (_%value284606%_
                                           (cons (cons _%arity284542%_
                                                       (cons _%family284541%_
                                                             (cons _%receiver284540%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%field284539%_ _%value284538%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%h284576%_
                                                         _%table284546%_)
                                                        (_%key284579%_
                                                         _%op284545%_)
                                                        (_%default284582%_ '())
                                                        (_%key284604%_
                                                         (let ((_%owner284596%_
                                                                _%h284576%_)
                                                               (_%candidate284598%_
                                                                _%key284579%_))
                                                           _%candidate284598%_)))
                                                   (##fast-call
                                                    __hash-ref__case1
                                                    _%h284576%_
                                                    _%key284604%_
                                                    _%default284582%_))))
                                          (_%key284625%_
                                           (let ((_%owner284617%_ _%h284560%_)
                                                 (_%candidate284619%_
                                                  _%key284563%_))
                                             _%candidate284619%_))
                                          (_%value284635%_
                                           (let ((_%owner284627%_ _%h284560%_)
                                                 (_%candidate284629%_
                                                  _%value284606%_))
                                             _%candidate284629%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h284560%_
                                      _%key284625%_
                                      _%value284635%_))
                                   (let* ((_%rules284637%_
                                           (##structure-ref
                                            _%info284471%_
                                            '9
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%name284640%_ _%op284545%_)
                                          (_%head284643%_
                                           (cons _%op284545%_
                                                 (cdr _%rule284512%_)))
                                          (_%premises284646%_ '())
                                          (_%rules284650%_ _%rules284637%_))
                                     (##fast-call
                                      gxc#__inference-add-rule!
                                      _%rules284650%_
                                      _%name284640%_
                                      _%head284643%_
                                      _%premises284646%_))))))
                         (if (pair? _%$%rule284513284532%_)
                             (let ((_%$%tl284518284662%_
                                    (##cdr _%$%rule284513284532%_)))
                               (if (pair? _%$%tl284518284662%_)
                                   (let ((_%$%hd284519284665%_
                                          (##car _%$%tl284518284662%_))
                                         (_%$%tl284520284667%_
                                          (##cdr _%$%tl284518284662%_)))
                                     (let ((_%relation284670%_
                                            _%$%hd284519284665%_))
                                       (if (pair? _%$%tl284520284667%_)
                                           (let ((_%$%hd284521284672%_
                                                  (##car _%$%tl284520284667%_))
                                                 (_%$%tl284522284674%_
                                                  (##cdr _%$%tl284520284667%_)))
                                             (let ((_%arity284677%_
                                                    _%$%hd284521284672%_))
                                               (if (pair? _%$%tl284522284674%_)
                                                   (let ((_%$%hd284523284679%_
                                                          (##car _%$%tl284522284674%_))
                                                         (_%$%tl284524284681%_
                                                          (##cdr _%$%tl284522284674%_)))
                                                     (if (##eq? _%$%hd284523284679%_
                                                                'component)
                                                         (if (pair? _%$%tl284524284681%_)
                                                             (let ((_%$%hd284525284684%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl284524284681%_))
                           (_%$%tl284526284686%_ (##cdr _%$%tl284524284681%_)))
                       (let ((_%family284689%_ _%$%hd284525284684%_))
                         (if (pair? _%$%tl284526284686%_)
                             (let ((_%$%hd284527284691%_
                                    (##car _%$%tl284526284686%_))
                                   (_%$%tl284528284693%_
                                    (##cdr _%$%tl284526284686%_)))
                               (let ((_%receiver284696%_ _%$%hd284527284691%_))
                                 (if (pair? _%$%tl284528284693%_)
                                     (let ((_%$%hd284529284698%_
                                            (##car _%$%tl284528284693%_))
                                           (_%$%tl284530284700%_
                                            (##cdr _%$%tl284528284693%_)))
                                       (let* ((_%field284703%_
                                               _%$%hd284529284698%_)
                                              (_%value284705%_
                                               _%$%tl284530284700%_))
                                         (declare (not safe))
                                         (_%$%K284516284659%_
                                          _%value284705%_
                                          _%field284703%_
                                          _%receiver284696%_
                                          _%family284689%_
                                          _%arity284677%_
                                          _%relation284670%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E284515284535%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E284515284535%_)))))
                     (let () (declare (not safe)) (_%$%E284515284535%_)))
                 (let () (declare (not safe)) (_%$%E284515284535%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E284515284535%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E284515284535%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E284515284535%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%E284515284535%_)))))
                     (let ()
                       (declare (not safe))
                       (_%project284510%_ _%meta284469%_)))
                    (let* ((_%h284712%_
                            (##structure-ref
                             _%info284471%_
                             '12
                             gxc#optimizer-info::t
                             '#f))
                           (_%key284715%_ _%family284474%_)
                           (_%value284718%_ '#t)
                           (_%key284740%_
                            (let ((_%owner284732%_ _%h284712%_)
                                  (_%candidate284734%_ _%key284715%_))
                              _%candidate284734%_))
                           (_%value284750%_
                            (let ((_%owner284742%_ _%h284712%_)
                                  (_%candidate284744%_ _%value284718%_))
                              _%candidate284744%_)))
                      (##fast-call
                       __hash-put!
                       _%h284712%_
                       _%key284740%_
                       _%value284750%_)))
                  '#f))))))
  (define gxc#optimizer-admit-type
    (lambda (_%where283742%_ _%meta283743%_)
      (letrec ((_%super-descriptor283745%_
                (lambda (_%id284464%_)
                  (let ((_%super284466%_
                         (let ()
                           (##fast-call
                            gxc#compile-syntax-local-value
                            _%id284464%_
                            false))))
                    (if _%super284466%_
                        (gxc#optimizer-lookup-class-name
                         (gxc#optimizer-admit-type
                          _%where283742%_
                          _%super284466%_))
                        (let ()
                          (##fast-call gxc#identifier-symbol _%id284464%_))))))
               (_%intern-class283746%_
                (lambda (_%id284387%_ _%descriptor284388%_ _%make284389%_)
                  (let ((_%name284391%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%descriptor284388%_)))
                        (_%info284392%_
                         (let ()
                           (declare (not safe))
                           (gxc#current-compile-optimizer-info))))
                    (let ((_%klass284436%_
                           (let ((_%$e284394%_
                                  (gxc#optimizer-lookup-class _%name284391%_)))
                             (if _%$e284394%_
                                 _%$e284394%_
                                 (let ((_%klass284434%_
                                        (let ((_%$e284431%_
                                               (let* ((_%h284405%_
                                                       (##structure-ref
                                                        _%info284392%_
                                                        '5
                                                        gxc#optimizer-info::t
                                                        '#f))
                                                      (_%key284408%_
                                                       _%id284387%_)
                                                      (_%key284429%_
                                                       (let ((_%owner284421%_
                                                              _%h284405%_)
                                                             (_%candidate284423%_
                                                              _%key284408%_))
                                                         _%candidate284423%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h284405%_
                                                  _%key284429%_))))
                                          (if _%$e284431%_
                                              _%$e284431%_
                                              (_%make284389%_)))))
                                   (gxc#optimizer-declare-class!
                                    _%name284391%_
                                    _%klass284434%_)
                                   _%klass284434%_)))))
                      (let ((_%$%_284437284439%_
                             (not (##structure-ref
                                   _%klass284436%_
                                   '12
                                   gxc#!class::t
                                   '#f))))
                        (if _%$%_284437284439%_
                            (let* ((_%_284441%_ _%$%_284437284439%_)
                                   (_%$%binding284442284444%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%descriptor284388%_))))
                              (if _%$%binding284442284444%_
                                  (let* ((_%binding284450%_
                                          _%$%binding284442284444%_)
                                         (_%$%properties284452284454%_
                                          (##unchecked-structure-ref
                                           _%binding284450%_
                                           '4
                                           '#f
                                           '#f)))
                                    (if _%$%properties284452284454%_
                                        (let* ((_%properties284456%_
                                                _%$%properties284452284454%_)
                                               (_%$%application284457284459%_
                                                (let ()
                                                  (##fast-call
                                                   pgetq__0
                                                   'template-type:
                                                   _%properties284456%_))))
                                          (if _%$%application284457284459%_
                                              (let ((_%application284461%_
                                                     _%$%application284457284459%_))
                                                (##structure-set!
                                                 _%klass284436%_
                                                 (gxc#optimizer-admit-type
                                                  _%where283742%_
                                                  _%application284461%_)
                                                 '12
                                                 gxc#!class::t
                                                 '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      _%klass284436%_)))))
        (let* ((_%$%g283747283852%_
                (let ((__method292901
                       (let ()
                         (##fast-call method-ref _%meta283743%_ ':type))))
                  (if __method292901
                      (let ()
                        (declare (not safe))
                        (__method292901 _%meta283743%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method" _%meta283743%_ ':type))
                        '#!void))))
               (_%$%E283760283856%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%g283747283852%_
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
          (let ((_%$%K283844284363%_
                 (lambda (_%args284355%_ _%runtime284356%_ _%name284357%_)
                   (gxc#admit-type-operation-rules!
                    _%name284357%_
                    _%meta283743%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where283742%_
                    (cons 'application
                          (cons _%name284357%_
                                (cons (gxc#optimizer-meta-type-expression
                                       _%where283742%_
                                       _%runtime284356%_)
                                      (map (lambda (_%$%g284358284360%_)
                                             (gxc#optimizer-meta-type-expression
                                              _%where283742%_
                                              _%$%g284358284360%_))
                                           _%args284355%_)))))))
                (_%$%K283841284344%_
                 (lambda ()
                   (let* ((_%parameters284253%_
                           (##structure-ref
                            (let ()
                              (declare (not safe))
                              (gxc#current-compile-optimizer-info))
                            '6
                            gxc#optimizer-info::t
                            '#f))
                          (_%$e284292%_
                           (let* ((_%h284266%_ _%parameters284253%_)
                                  (_%key284269%_ _%meta283743%_)
                                  (_%key284290%_
                                   (let ((_%owner284282%_ _%h284266%_)
                                         (_%candidate284284%_ _%key284269%_))
                                     _%candidate284284%_)))
                             (##fast-call
                              __hash-get
                              _%h284266%_
                              _%key284290%_))))
                     (if _%$e284292%_
                         _%$e284292%_
                         (let ((_%type284295%_
                                (##structure
                                 gxc#!parameter::t
                                 (##gensym 'parameter))))
                           (let* ((_%h284304%_ _%parameters284253%_)
                                  (_%key284307%_ _%meta283743%_)
                                  (_%value284310%_ _%type284295%_)
                                  (_%key284332%_
                                   (let ((_%owner284324%_ _%h284304%_)
                                         (_%candidate284326%_ _%key284307%_))
                                     _%candidate284326%_))
                                  (_%value284342%_
                                   (let ((_%owner284334%_ _%h284304%_)
                                         (_%candidate284336%_ _%value284310%_))
                                     _%candidate284336%_)))
                             (##fast-call
                              __hash-put!
                              _%h284304%_
                              _%key284332%_
                              _%value284342%_))
                           _%type284295%_)))))
                (_%$%K283834284226%_
                 (lambda (_%signature284223%_ _%parameters284224%_)
                   (gxc#read-quantified-type
                    _%where283742%_
                    (gxc#quantified-signature-expression
                     _%where283742%_
                     _%parameters284224%_
                     _%signature284223%_
                     '()))))
                (_%$%K283813284148%_
                 (lambda (_%metaclass284137%_
                          _%system?284138%_
                          _%final?284139%_
                          _%struct?284140%_
                          _%constructor284141%_
                          _%slots284142%_
                          _%supers284143%_
                          _%descriptor284144%_
                          _%id284145%_)
                   (let ((__tmp293072
                          (lambda ()
                            (let ((__obj292902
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
                               __obj292902
                               _%id284145%_
                               (map _%super-descriptor283745%_
                                    _%supers284143%_)
                               _%slots284142%_
                               _%constructor284141%_
                               _%struct?284140%_
                               _%final?284139%_
                               _%system?284138%_
                               (if _%metaclass284137%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%metaclass284137%_))
                                   '#f))
                              __obj292902))))
                     (declare (not safe))
                     (_%intern-class283746%_
                      _%id284145%_
                      _%descriptor284144%_
                      __tmp293072))))
                (_%$%K283800284090%_
                 (lambda (_%methods284067%_
                          _%base284068%_
                          _%descriptor284069%_
                          _%wrapper284070%_
                          _%id284071%_)
                   (let ((_%name284073%_
                          (let ()
                            (##fast-call
                             gxc#identifier-symbol
                             _%descriptor284069%_))))
                     (if (##structure-instance-of?
                          (gxc#optimizer-lookup-type _%name284073%_)
                          'gxc#!interface::t)
                         '#!void
                         (gxc#optimizer-declare-type!__0
                          _%name284073%_
                          (##structure
                           gxc#!interface::t
                           (let ()
                             (##fast-call
                              gxc#identifier-symbol
                              _%wrapper284070%_))
                           _%methods284067%_)))
                     (let ((_%klass284076%_
                            (let ((__tmp293073
                                   (lambda ()
                                     (let ((__obj292903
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
                                        __obj292903
                                        _%id284071%_
                                        (cons (let ()
                                                (##fast-call
                                                 gxc#identifier-symbol
                                                 _%base284068%_))
                                              '())
                                        _%methods284067%_
                                        '#f
                                        '#t
                                        '#t
                                        '#f
                                        '#f)
                                       __obj292903))))
                              (declare (not safe))
                              (_%intern-class283746%_
                               _%id284071%_
                               _%wrapper284070%_
                               __tmp293073))))
                       (let ((_%binding284078%_
                              (let ()
                                (##fast-call
                                 gxc#compile-resolve-identifier
                                 _%descriptor284069%_))))
                         (if (and (##structure-instance-of?
                                   _%binding284078%_
                                   'gx#module-binding::t)
                                  (not (##unchecked-structure-ref
                                        _%binding284078%_
                                        '7
                                        '#f
                                        '#f)))
                             (##structure-set!
                              _%klass284076%_
                              _%name284073%_
                              '13
                              gxc#!class::t
                              '#f)
                             '#!void))
                       _%klass284076%_))))
                (_%$%K283797284047%_
                 (lambda (_%members284040%_ _%kind284041%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where283742%_
                    (cons _%kind284041%_
                          (map (lambda (_%$%g284042284044%_)
                                 (gxc#optimizer-meta-type-expression
                                  _%where283742%_
                                  _%$%g284042284044%_))
                               _%members284040%_)))))
                (_%$%K283792284021%_
                 (lambda (_%klass284019%_)
                   (let ((__obj292904 (##structure gxc#!predicate::t '#f '#f)))
                     (gxc#!predicate:::init!
                      __obj292904
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where283742%_
                        _%klass284019%_)))
                     __obj292904)))
                (_%$%K283787284000%_
                 (lambda (_%klass283998%_)
                   (let ((__obj292905
                          (##structure gxc#!instance-predicate::t '#f '#f)))
                     (gxc#!instance-predicate:::init!
                      __obj292905
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where283742%_
                        _%klass283998%_)))
                     __obj292905)))
                (_%$%K283782283979%_
                 (lambda (_%klass283977%_)
                   (let ((__obj292906
                          (##structure
                           gxc#!interface-satisfiability-predicate::t
                           '#f
                           '#f)))
                     (gxc#!interface-satisfiability-predicate:::init!
                      __obj292906
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where283742%_
                        _%klass283977%_)))
                     __obj292906)))
                (_%$%K283773283944%_
                 (lambda (_%checked?283918%_ _%slot283919%_ _%klass283920%_)
                   (let ((_%accessor283922%_
                          (let ((__obj292907
                                 (##structure
                                  gxc#!accessor::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gxc#!accessor:::init!
                             __obj292907
                             (gxc#optimizer-lookup-class-name
                              (gxc#optimizer-admit-type
                               _%where283742%_
                               _%klass283920%_))
                             _%slot283919%_
                             _%checked?283918%_)
                            __obj292907)))
                     (let ((_%$%results283932283934%_
                            (let ()
                              (##fast-call
                               method-ref
                               _%meta283743%_
                               ':declared-results))))
                       (if _%$%results283932283934%_
                           (let* ((_%results283936%_ _%$%results283932283934%_)
                                  (_%$%types283937283939%_
                                   (let ()
                                     (declare (not safe))
                                     (_%results283936%_ _%meta283743%_))))
                             (if _%$%types283937283939%_
                                 (let ((_%types283941%_
                                        _%$%types283937283939%_))
                                   (##direct-structure-set!
                                    (##unchecked-structure-ref
                                     _%accessor283922%_
                                     '2
                                     '#f
                                     '#f)
                                    (gxc#optimizer-meta-type-expression
                                     _%where283742%_
                                     (car _%types283941%_))
                                    '1
                                    gxc#!signature::t
                                    '#f))
                                 '#f))
                           '#f))
                     _%accessor283922%_)))
                (_%$%K283762283878%_
                 (lambda (_%contract?283871%_
                          _%checked?283872%_
                          _%slot283873%_
                          _%klass283874%_)
                   (let ((_%name283876%_
                          (gxc#optimizer-lookup-class-name
                           (gxc#optimizer-admit-type
                            _%where283742%_
                            _%klass283874%_))))
                     (if _%contract?283871%_
                         (let ((__obj292910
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
                            (let ((__obj292909
                                   (##structure
                                    gxc#!signature::t
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f)))
                              (##unchecked-structure-set!
                               __obj292909
                               'void::t
                               '1
                               '#f
                               '#f)
                              (##unchecked-structure-set!
                               __obj292909
                               (cons _%name283876%_ (cons 't::t '()))
                               '3
                               '#f
                               '#f)
                              __obj292909)
                            __obj292910
                            '2
                            '#f)
                           __obj292910)
                         (let ((__obj292908
                                (##structure gxc#!mutator::t '#f '#f '#f '#f)))
                           (gxc#!mutator:::init!
                            __obj292908
                            _%name283876%_
                            _%slot283873%_
                            _%checked?283872%_)
                           __obj292908)))))
                (_%$%K283761283862%_
                 (lambda (_%decl283860%_)
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Unsupported type declaration"
                      _%where283742%_
                      _%decl283860%_)))))
            (if (pair? _%$%g283747283852%_)
                (let ((_%$%tl283846284368%_ (##cdr _%$%g283747283852%_))
                      (_%$%hd283845284366%_ (##car _%$%g283747283852%_)))
                  (if (##eq? _%$%hd283845284366%_ 'application)
                      (if (pair? _%$%tl283846284368%_)
                          (let ((_%$%tl283848284373%_
                                 (##cdr _%$%tl283846284368%_))
                                (_%$%hd283847284371%_
                                 (##car _%$%tl283846284368%_)))
                            (if (pair? _%$%tl283848284373%_)
                                (let ((_%$%tl283850284380%_
                                       (##cdr _%$%tl283848284373%_))
                                      (_%$%hd283849284378%_
                                       (##car _%$%tl283848284373%_)))
                                  (let ((_%name284376%_ _%$%hd283847284371%_)
                                        (_%runtime284383%_
                                         _%$%hd283849284378%_)
                                        (_%args284385%_ _%$%tl283850284380%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K283844284363%_
                                       _%args284385%_
                                       _%runtime284383%_
                                       _%name284376%_))))
                                (if (memq _%$%hd283845284366%_
                                          '(union nullable values))
                                    (let ((_%kind284055%_ _%$%hd283845284366%_)
                                          (_%members284061%_
                                           _%$%tl283846284368%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K283797284047%_
                                         _%members284061%_
                                         _%kind284055%_)))
                                    (let ((_%decl283865%_ _%$%g283747283852%_))
                                      (declare (not safe))
                                      (_%$%K283761283862%_ _%decl283865%_)))))
                          (if (memq _%$%hd283845284366%_
                                    '(union nullable values))
                              (let ((_%kind284055%_ _%$%hd283845284366%_)
                                    (_%members284061%_ _%$%tl283846284368%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K283797284047%_
                                   _%members284061%_
                                   _%kind284055%_)))
                              (let ((_%decl283865%_ _%$%g283747283852%_))
                                (declare (not safe))
                                (_%$%K283761283862%_ _%decl283865%_))))
                      (if (##eq? _%$%hd283845284366%_ 'rigid)
                          (if (null? _%$%tl283846284368%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K283841284344%_))
                              (if (memq _%$%hd283845284366%_
                                        '(union nullable values))
                                  (let ((_%kind284055%_ _%$%hd283845284366%_)
                                        (_%members284061%_
                                         _%$%tl283846284368%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K283797284047%_
                                       _%members284061%_
                                       _%kind284055%_)))
                                  (let ((_%decl283865%_ _%$%g283747283852%_))
                                    (declare (not safe))
                                    (_%$%K283761283862%_ _%decl283865%_))))
                          (if (##eq? _%$%hd283845284366%_ 'forall)
                              (if (pair? _%$%tl283846284368%_)
                                  (let ((_%$%tl283838284236%_
                                         (##cdr _%$%tl283846284368%_))
                                        (_%$%hd283837284234%_
                                         (##car _%$%tl283846284368%_)))
                                    (if (pair? _%$%tl283838284236%_)
                                        (let ((_%$%tl283840284243%_
                                               (##cdr _%$%tl283838284236%_))
                                              (_%$%hd283839284241%_
                                               (##car _%$%tl283838284236%_)))
                                          (if (null? _%$%tl283840284243%_)
                                              (let ((_%parameters284239%_
                                                     _%$%hd283837284234%_)
                                                    (_%signature284246%_
                                                     _%$%hd283839284241%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K283834284226%_
                                                   _%signature284246%_
                                                   _%parameters284239%_)))
                                              (if (memq _%$%hd283845284366%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind284055%_
                                                         _%$%hd283845284366%_)
                                                        (_%members284061%_
                                                         _%$%tl283846284368%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K283797284047%_
                                                       _%members284061%_
                                                       _%kind284055%_)))
                                                  (let ((_%decl283865%_
                                                         _%$%g283747283852%_))
                                                    (declare (not safe))
                                                    (_%$%K283761283862%_
                                                     _%decl283865%_)))))
                                        (if (memq _%$%hd283845284366%_
                                                  '(union nullable values))
                                            (let ((_%kind284055%_
                                                   _%$%hd283845284366%_)
                                                  (_%members284061%_
                                                   _%$%tl283846284368%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K283797284047%_
                                                 _%members284061%_
                                                 _%kind284055%_)))
                                            (let ((_%decl283865%_
                                                   _%$%g283747283852%_))
                                              (declare (not safe))
                                              (_%$%K283761283862%_
                                               _%decl283865%_)))))
                                  (if (memq _%$%hd283845284366%_
                                            '(union nullable values))
                                      (let ((_%kind284055%_
                                             _%$%hd283845284366%_)
                                            (_%members284061%_
                                             _%$%tl283846284368%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K283797284047%_
                                           _%members284061%_
                                           _%kind284055%_)))
                                      (let ((_%decl283865%_
                                             _%$%g283747283852%_))
                                        (declare (not safe))
                                        (_%$%K283761283862%_ _%decl283865%_))))
                              (if (##eq? _%$%hd283845284366%_ 'class)
                                  (if (pair? _%$%tl283846284368%_)
                                      (let ((_%$%tl283817284158%_
                                             (##cdr _%$%tl283846284368%_))
                                            (_%$%hd283816284156%_
                                             (##car _%$%tl283846284368%_)))
                                        (if (pair? _%$%tl283817284158%_)
                                            (let ((_%$%tl283819284165%_
                                                   (##cdr _%$%tl283817284158%_))
                                                  (_%$%hd283818284163%_
                                                   (##car _%$%tl283817284158%_)))
                                              (if (pair? _%$%tl283819284165%_)
                                                  (let ((_%$%tl283821284172%_
                                                         (##cdr _%$%tl283819284165%_))
                                                        (_%$%hd283820284170%_
                                                         (##car _%$%tl283819284165%_)))
                                                    (if (pair? _%$%tl283821284172%_)
                                                        (let ((_%$%tl283823284179%_
                                                               (##cdr _%$%tl283821284172%_))
                                                              (_%$%hd283822284177%_
                                                               (##car _%$%tl283821284172%_)))
                                                          (if (pair? _%$%tl283823284179%_)
                                                              (let ((_%$%tl283825284186%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl283823284179%_))
                            (_%$%hd283824284184%_
                             (##car _%$%tl283823284179%_)))
                        (if (pair? _%$%tl283825284186%_)
                            (let ((_%$%tl283827284193%_
                                   (##cdr _%$%tl283825284186%_))
                                  (_%$%hd283826284191%_
                                   (##car _%$%tl283825284186%_)))
                              (if (pair? _%$%tl283827284193%_)
                                  (let ((_%$%tl283829284200%_
                                         (##cdr _%$%tl283827284193%_))
                                        (_%$%hd283828284198%_
                                         (##car _%$%tl283827284193%_)))
                                    (if (pair? _%$%tl283829284200%_)
                                        (let ((_%$%tl283831284207%_
                                               (##cdr _%$%tl283829284200%_))
                                              (_%$%hd283830284205%_
                                               (##car _%$%tl283829284200%_)))
                                          (if (pair? _%$%tl283831284207%_)
                                              (let ((_%$%tl283833284214%_
                                                     (##cdr _%$%tl283831284207%_))
                                                    (_%$%hd283832284212%_
                                                     (##car _%$%tl283831284207%_)))
                                                (if (null? _%$%tl283833284214%_)
                                                    (let ((_%id284161%_
                                                           _%$%hd283816284156%_)
                                                          (_%descriptor284168%_
                                                           _%$%hd283818284163%_)
                                                          (_%supers284175%_
                                                           _%$%hd283820284170%_)
                                                          (_%slots284182%_
                                                           _%$%hd283822284177%_)
                                                          (_%constructor284189%_
                                                           _%$%hd283824284184%_)
                                                          (_%struct?284196%_
                                                           _%$%hd283826284191%_)
                                                          (_%final?284203%_
                                                           _%$%hd283828284198%_)
                                                          (_%system?284210%_
                                                           _%$%hd283830284205%_)
                                                          (_%metaclass284217%_
                                                           _%$%hd283832284212%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K283813284148%_
                                                         _%metaclass284217%_
                                                         _%system?284210%_
                                                         _%final?284203%_
                                                         _%struct?284196%_
                                                         _%constructor284189%_
                                                         _%slots284182%_
                                                         _%supers284175%_
                                                         _%descriptor284168%_
                                                         _%id284161%_)))
                                                    (if (memq _%$%hd283845284366%_
                                                              '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              values))
                (let ((_%kind284055%_ _%$%hd283845284366%_)
                      (_%members284061%_ _%$%tl283846284368%_))
                  (let ()
                    (declare (not safe))
                    (_%$%K283797284047%_ _%members284061%_ _%kind284055%_)))
                (let ((_%decl283865%_ _%$%g283747283852%_))
                  (declare (not safe))
                  (_%$%K283761283862%_ _%decl283865%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (memq _%$%hd283845284366%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind284055%_
                                                         _%$%hd283845284366%_)
                                                        (_%members284061%_
                                                         _%$%tl283846284368%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K283797284047%_
                                                       _%members284061%_
                                                       _%kind284055%_)))
                                                  (let ((_%decl283865%_
                                                         _%$%g283747283852%_))
                                                    (declare (not safe))
                                                    (_%$%K283761283862%_
                                                     _%decl283865%_)))))
                                        (if (memq _%$%hd283845284366%_
                                                  '(union nullable values))
                                            (let ((_%kind284055%_
                                                   _%$%hd283845284366%_)
                                                  (_%members284061%_
                                                   _%$%tl283846284368%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K283797284047%_
                                                 _%members284061%_
                                                 _%kind284055%_)))
                                            (let ((_%decl283865%_
                                                   _%$%g283747283852%_))
                                              (declare (not safe))
                                              (_%$%K283761283862%_
                                               _%decl283865%_)))))
                                  (if (memq _%$%hd283845284366%_
                                            '(union nullable values))
                                      (let ((_%kind284055%_
                                             _%$%hd283845284366%_)
                                            (_%members284061%_
                                             _%$%tl283846284368%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K283797284047%_
                                           _%members284061%_
                                           _%kind284055%_)))
                                      (let ((_%decl283865%_
                                             _%$%g283747283852%_))
                                        (declare (not safe))
                                        (_%$%K283761283862%_
                                         _%decl283865%_)))))
                            (if (memq _%$%hd283845284366%_
                                      '(union nullable values))
                                (let ((_%kind284055%_ _%$%hd283845284366%_)
                                      (_%members284061%_ _%$%tl283846284368%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K283797284047%_
                                     _%members284061%_
                                     _%kind284055%_)))
                                (let ((_%decl283865%_ _%$%g283747283852%_))
                                  (declare (not safe))
                                  (_%$%K283761283862%_ _%decl283865%_)))))
                      (if (memq _%$%hd283845284366%_ '(union nullable values))
                          (let ((_%kind284055%_ _%$%hd283845284366%_)
                                (_%members284061%_ _%$%tl283846284368%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K283797284047%_
                               _%members284061%_
                               _%kind284055%_)))
                          (let ((_%decl283865%_ _%$%g283747283852%_))
                            (declare (not safe))
                            (_%$%K283761283862%_ _%decl283865%_)))))
                (if (memq _%$%hd283845284366%_ '(union nullable values))
                    (let ((_%kind284055%_ _%$%hd283845284366%_)
                          (_%members284061%_ _%$%tl283846284368%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K283797284047%_
                         _%members284061%_
                         _%kind284055%_)))
                    (let ((_%decl283865%_ _%$%g283747283852%_))
                      (declare (not safe))
                      (_%$%K283761283862%_ _%decl283865%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd283845284366%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%kind284055%_ _%$%hd283845284366%_)
                    (_%members284061%_ _%$%tl283846284368%_))
                (let ()
                  (declare (not safe))
                  (_%$%K283797284047%_ _%members284061%_ _%kind284055%_)))
              (let ((_%decl283865%_ _%$%g283747283852%_))
                (declare (not safe))
                (_%$%K283761283862%_ _%decl283865%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (memq _%$%hd283845284366%_
                                                      '(union nullable values))
                                                (let ((_%kind284055%_
                                                       _%$%hd283845284366%_)
                                                      (_%members284061%_
                                                       _%$%tl283846284368%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K283797284047%_
                                                     _%members284061%_
                                                     _%kind284055%_)))
                                                (let ((_%decl283865%_
                                                       _%$%g283747283852%_))
                                                  (declare (not safe))
                                                  (_%$%K283761283862%_
                                                   _%decl283865%_)))))
                                      (if (memq _%$%hd283845284366%_
                                                '(union nullable values))
                                          (let ((_%kind284055%_
                                                 _%$%hd283845284366%_)
                                                (_%members284061%_
                                                 _%$%tl283846284368%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K283797284047%_
                                               _%members284061%_
                                               _%kind284055%_)))
                                          (let ((_%decl283865%_
                                                 _%$%g283747283852%_))
                                            (declare (not safe))
                                            (_%$%K283761283862%_
                                             _%decl283865%_))))
                                  (if (##eq? _%$%hd283845284366%_ 'interface)
                                      (if (pair? _%$%tl283846284368%_)
                                          (let ((_%$%tl283804284100%_
                                                 (##cdr _%$%tl283846284368%_))
                                                (_%$%hd283803284098%_
                                                 (##car _%$%tl283846284368%_)))
                                            (if (pair? _%$%tl283804284100%_)
                                                (let ((_%$%tl283806284107%_
                                                       (##cdr _%$%tl283804284100%_))
                                                      (_%$%hd283805284105%_
                                                       (##car _%$%tl283804284100%_)))
                                                  (if (pair? _%$%tl283806284107%_)
                                                      (let ((_%$%tl283808284114%_
                                                             (##cdr _%$%tl283806284107%_))
                                                            (_%$%hd283807284112%_
                                                             (##car _%$%tl283806284107%_)))
                                                        (if (pair? _%$%tl283808284114%_)
                                                            (let ((_%$%tl283810284121%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl283808284114%_))
                          (_%$%hd283809284119%_ (##car _%$%tl283808284114%_)))
                      (if (pair? _%$%tl283810284121%_)
                          (let ((_%$%tl283812284128%_
                                 (##cdr _%$%tl283810284121%_))
                                (_%$%hd283811284126%_
                                 (##car _%$%tl283810284121%_)))
                            (if (null? _%$%tl283812284128%_)
                                (let ((_%id284103%_ _%$%hd283803284098%_)
                                      (_%wrapper284110%_ _%$%hd283805284105%_)
                                      (_%descriptor284117%_
                                       _%$%hd283807284112%_)
                                      (_%base284124%_ _%$%hd283809284119%_)
                                      (_%methods284131%_ _%$%hd283811284126%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K283800284090%_
                                     _%methods284131%_
                                     _%base284124%_
                                     _%descriptor284117%_
                                     _%wrapper284110%_
                                     _%id284103%_)))
                                (if (memq _%$%hd283845284366%_
                                          '(union nullable values))
                                    (let ((_%kind284055%_ _%$%hd283845284366%_)
                                          (_%members284061%_
                                           _%$%tl283846284368%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K283797284047%_
                                         _%members284061%_
                                         _%kind284055%_)))
                                    (let ((_%decl283865%_ _%$%g283747283852%_))
                                      (declare (not safe))
                                      (_%$%K283761283862%_ _%decl283865%_)))))
                          (if (memq _%$%hd283845284366%_
                                    '(union nullable values))
                              (let ((_%kind284055%_ _%$%hd283845284366%_)
                                    (_%members284061%_ _%$%tl283846284368%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K283797284047%_
                                   _%members284061%_
                                   _%kind284055%_)))
                              (let ((_%decl283865%_ _%$%g283747283852%_))
                                (declare (not safe))
                                (_%$%K283761283862%_ _%decl283865%_)))))
                    (if (memq _%$%hd283845284366%_ '(union nullable values))
                        (let ((_%kind284055%_ _%$%hd283845284366%_)
                              (_%members284061%_ _%$%tl283846284368%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K283797284047%_
                             _%members284061%_
                             _%kind284055%_)))
                        (let ((_%decl283865%_ _%$%g283747283852%_))
                          (declare (not safe))
                          (_%$%K283761283862%_ _%decl283865%_)))))
              (if (memq _%$%hd283845284366%_ '(union nullable values))
                  (let ((_%kind284055%_ _%$%hd283845284366%_)
                        (_%members284061%_ _%$%tl283846284368%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K283797284047%_ _%members284061%_ _%kind284055%_)))
                  (let ((_%decl283865%_ _%$%g283747283852%_))
                    (declare (not safe))
                    (_%$%K283761283862%_ _%decl283865%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (memq _%$%hd283845284366%_
                                                          '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          values))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%kind284055%_
                                                           _%$%hd283845284366%_)
                                                          (_%members284061%_
                                                           _%$%tl283846284368%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K283797284047%_
                                                         _%members284061%_
                                                         _%kind284055%_)))
                                                    (let ((_%decl283865%_
                                                           _%$%g283747283852%_))
                                                      (declare (not safe))
                                                      (_%$%K283761283862%_
                                                       _%decl283865%_)))))
                                          (if (memq _%$%hd283845284366%_
                                                    '(union nullable values))
                                              (let ((_%kind284055%_
                                                     _%$%hd283845284366%_)
                                                    (_%members284061%_
                                                     _%$%tl283846284368%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K283797284047%_
                                                   _%members284061%_
                                                   _%kind284055%_)))
                                              (let ((_%decl283865%_
                                                     _%$%g283747283852%_))
                                                (declare (not safe))
                                                (_%$%K283761283862%_
                                                 _%decl283865%_))))
                                      (if (memq _%$%hd283845284366%_
                                                '(union nullable values))
                                          (let ((_%kind284055%_
                                                 _%$%hd283845284366%_)
                                                (_%members284061%_
                                                 _%$%tl283846284368%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K283797284047%_
                                               _%members284061%_
                                               _%kind284055%_)))
                                          (if (##eq? _%$%hd283845284366%_
                                                     'predicate)
                                              (if (pair? _%$%tl283846284368%_)
                                                  (let ((_%$%tl283796284031%_
                                                         (##cdr _%$%tl283846284368%_))
                                                        (_%$%hd283795284029%_
                                                         (##car _%$%tl283846284368%_)))
                                                    (if (null? _%$%tl283796284031%_)
                                                        (let ((_%klass284034%_
                                                               _%$%hd283795284029%_))
                                                          (declare (not safe))
                                                          (_%$%K283792284021%_
                                                           _%klass284034%_))
                                                        (let ((_%decl283865%_
                                                               _%$%g283747283852%_))
                                                          (declare (not safe))
                                                          (_%$%K283761283862%_
                                                           _%decl283865%_))))
                                                  (let ((_%decl283865%_
                                                         _%$%g283747283852%_))
                                                    (declare (not safe))
                                                    (_%$%K283761283862%_
                                                     _%decl283865%_)))
                                              (if (##eq? _%$%hd283845284366%_
                                                         'instance-predicate)
                                                  (if (pair? _%$%tl283846284368%_)
                                                      (let ((_%$%tl283791284010%_
                                                             (##cdr _%$%tl283846284368%_))
                                                            (_%$%hd283790284008%_
                                                             (##car _%$%tl283846284368%_)))
                                                        (if (null? _%$%tl283791284010%_)
                                                            (let ((_%klass284013%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd283790284008%_))
                      (declare (not safe))
                      (_%$%K283787284000%_ _%klass284013%_))
                    (let ((_%decl283865%_ _%$%g283747283852%_))
                      (declare (not safe))
                      (_%$%K283761283862%_ _%decl283865%_))))
              (let ((_%decl283865%_ _%$%g283747283852%_))
                (declare (not safe))
                (_%$%K283761283862%_ _%decl283865%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##eq? _%$%hd283845284366%_
                                                             'interface-satisfiability-predicate)
                                                      (if (pair? _%$%tl283846284368%_)
                                                          (let ((_%$%tl283786283989%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl283846284368%_))
                        (_%$%hd283785283987%_ (##car _%$%tl283846284368%_)))
                    (if (null? _%$%tl283786283989%_)
                        (let ((_%klass283992%_ _%$%hd283785283987%_))
                          (declare (not safe))
                          (_%$%K283782283979%_ _%klass283992%_))
                        (let ((_%decl283865%_ _%$%g283747283852%_))
                          (declare (not safe))
                          (_%$%K283761283862%_ _%decl283865%_))))
                  (let ((_%decl283865%_ _%$%g283747283852%_))
                    (declare (not safe))
                    (_%$%K283761283862%_ _%decl283865%_)))
              (if (##eq? _%$%hd283845284366%_ 'accessor)
                  (if (pair? _%$%tl283846284368%_)
                      (let ((_%$%tl283777283954%_ (##cdr _%$%tl283846284368%_))
                            (_%$%hd283776283952%_
                             (##car _%$%tl283846284368%_)))
                        (if (pair? _%$%tl283777283954%_)
                            (let ((_%$%tl283779283961%_
                                   (##cdr _%$%tl283777283954%_))
                                  (_%$%hd283778283959%_
                                   (##car _%$%tl283777283954%_)))
                              (if (pair? _%$%tl283779283961%_)
                                  (let ((_%$%tl283781283968%_
                                         (##cdr _%$%tl283779283961%_))
                                        (_%$%hd283780283966%_
                                         (##car _%$%tl283779283961%_)))
                                    (if (null? _%$%tl283781283968%_)
                                        (let ((_%klass283957%_
                                               _%$%hd283776283952%_)
                                              (_%slot283964%_
                                               _%$%hd283778283959%_)
                                              (_%checked?283971%_
                                               _%$%hd283780283966%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K283773283944%_
                                             _%checked?283971%_
                                             _%slot283964%_
                                             _%klass283957%_)))
                                        (let ((_%decl283865%_
                                               _%$%g283747283852%_))
                                          (declare (not safe))
                                          (_%$%K283761283862%_
                                           _%decl283865%_))))
                                  (let ((_%decl283865%_ _%$%g283747283852%_))
                                    (declare (not safe))
                                    (_%$%K283761283862%_ _%decl283865%_))))
                            (let ((_%decl283865%_ _%$%g283747283852%_))
                              (declare (not safe))
                              (_%$%K283761283862%_ _%decl283865%_))))
                      (let ((_%decl283865%_ _%$%g283747283852%_))
                        (declare (not safe))
                        (_%$%K283761283862%_ _%decl283865%_)))
                  (if (##eq? _%$%hd283845284366%_ 'mutator)
                      (if (pair? _%$%tl283846284368%_)
                          (let ((_%$%tl283766283888%_
                                 (##cdr _%$%tl283846284368%_))
                                (_%$%hd283765283886%_
                                 (##car _%$%tl283846284368%_)))
                            (if (pair? _%$%tl283766283888%_)
                                (let ((_%$%tl283768283895%_
                                       (##cdr _%$%tl283766283888%_))
                                      (_%$%hd283767283893%_
                                       (##car _%$%tl283766283888%_)))
                                  (if (pair? _%$%tl283768283895%_)
                                      (let ((_%$%tl283770283902%_
                                             (##cdr _%$%tl283768283895%_))
                                            (_%$%hd283769283900%_
                                             (##car _%$%tl283768283895%_)))
                                        (if (pair? _%$%tl283770283902%_)
                                            (let ((_%$%tl283772283909%_
                                                   (##cdr _%$%tl283770283902%_))
                                                  (_%$%hd283771283907%_
                                                   (##car _%$%tl283770283902%_)))
                                              (if (null? _%$%tl283772283909%_)
                                                  (let ((_%klass283891%_
                                                         _%$%hd283765283886%_)
                                                        (_%slot283898%_
                                                         _%$%hd283767283893%_)
                                                        (_%checked?283905%_
                                                         _%$%hd283769283900%_)
                                                        (_%contract?283912%_
                                                         _%$%hd283771283907%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K283762283878%_
                                                       _%contract?283912%_
                                                       _%checked?283905%_
                                                       _%slot283898%_
                                                       _%klass283891%_)))
                                                  (let ((_%decl283865%_
                                                         _%$%g283747283852%_))
                                                    (declare (not safe))
                                                    (_%$%K283761283862%_
                                                     _%decl283865%_))))
                                            (let ((_%decl283865%_
                                                   _%$%g283747283852%_))
                                              (declare (not safe))
                                              (_%$%K283761283862%_
                                               _%decl283865%_))))
                                      (let ((_%decl283865%_
                                             _%$%g283747283852%_))
                                        (declare (not safe))
                                        (_%$%K283761283862%_ _%decl283865%_))))
                                (let ((_%decl283865%_ _%$%g283747283852%_))
                                  (declare (not safe))
                                  (_%$%K283761283862%_ _%decl283865%_))))
                          (let ((_%decl283865%_ _%$%g283747283852%_))
                            (declare (not safe))
                            (_%$%K283761283862%_ _%decl283865%_)))
                      (let ((_%decl283865%_ _%$%g283747283852%_))
                        (declare (not safe))
                        (_%$%K283761283862%_ _%decl283865%_))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (let ((_%decl283865%_ _%$%g283747283852%_))
                  (declare (not safe))
                  (_%$%K283761283862%_ _%decl283865%_))))))))
  (define gxc#application-type
    (lambda (_%name283738%_ _%runtime283739%_ _%args283740%_)
      (if (and (pair? _%name283738%_)
               (eq? (##car _%name283738%_) 'flatten)
               (##structure-instance-of?
                (car _%args283740%_)
                'gxc#!application::t)
               (equal? _%name283738%_
                       (##structure-ref
                        (car _%args283740%_)
                        '2
                        gxc#!application::t
                        '#f)))
          (car _%args283740%_)
          (##structure
           gxc#!application::t
           'application
           _%name283738%_
           _%runtime283739%_
           _%args283740%_))))
  (define gxc#optimizer-resolve-type-expression
    (lambda (_%where283433%_ _%expr283434%_)
      (let* ((_%$%expr283435283489%_ _%expr283434%_)
             (_%$%else283448283497%_
              (lambda ()
                (gxc#optimizer-resolve-class _%where283433%_ _%expr283434%_))))
        (let ((_%$%K283481283714%_
               (lambda (_%args283706%_ _%runtime283707%_ _%name283708%_)
                 (gxc#application-type
                  _%name283708%_
                  (gxc#optimizer-resolve-type-expression
                   _%where283433%_
                   _%runtime283707%_)
                  (map (lambda (_%$%g283709283711%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where283433%_
                          _%$%g283709283711%_))
                       _%args283706%_))))
              (_%$%K283478283697%_
               (lambda ()
                 (gxc#read-quantified-type _%where283433%_ _%expr283434%_)))
              (_%$%K283477283689%_ (lambda () _%expr283434%_))
              (_%$%K283476283681%_ (lambda () _%expr283434%_))
              (_%$%K283473283662%_
               (lambda (_%arms283612%_ _%tag283613%_)
                 (let* ((_%id283615%_ 'procedure)
                        (_%signature283618%_ '#f)
                        (_%arms283625%_
                         (map (lambda (_%$%g283620283622%_)
                                (let ((_g292911_ gxc#make-!fn-arm)
                                      (_g292912_ _%$%g283620283622%_))
                                  (if (list? _g292912_)
                                      (##apply _g292911_ _g292912_)
                                      (apply _g292911_ _g292912_))))
                              _%arms283612%_))
                        (_%verified?283628%_ (eq? _%tag283613%_ 'verified-fn))
                        (_%signature283640%_ _%signature283618%_))
                   (gxc#__make-!fn
                    _%id283615%_
                    _%signature283640%_
                    _%arms283625%_
                    _%verified?283628%_))))
              (_%$%K283470283600%_
               (lambda ()
                 (let ((__obj292913 (##structure gxc#!abort::t '#f)))
                   (gxc#!abort:::init! __obj292913)
                   __obj292913)))
              (_%$%K283467283587%_ (lambda () gxc#unspecified-result))
              (_%$%K283462283571%_ (lambda () '#f))
              (_%$%K283459283556%_
               (lambda (_%components283550%_)
                 (gxc#values-type
                  (map (lambda (_%$%g283551283553%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where283433%_
                          _%$%g283551283553%_))
                       _%components283550%_))))
              (_%$%K283456283536%_
               (lambda (_%members283530%_)
                 (gxc#union-type
                  (map (lambda (_%$%g283531283533%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where283433%_
                          _%$%g283531283533%_))
                       _%members283530%_))))
              (_%$%K283451283511%_
               (lambda (_%base283509%_)
                 (gxc#nullable-type
                  (gxc#optimizer-resolve-type-expression
                   _%where283433%_
                   _%base283509%_))))
              (_%$%K283450283502%_ (lambda () '#f)))
          (let* ((_%$%try-match283447283505%_
                  (lambda ()
                    (if (##eq? _%$%expr283435283489%_ '#f)
                        (let () (declare (not safe)) (_%$%K283450283502%_))
                        (let ()
                          (declare (not safe))
                          (_%$%else283448283497%_)))))
                 (_%__match292686292687%_
                  (lambda (_%$%hd283474283665%_ _%$%tl283475283667%_)
                    (if (##eq? _%$%hd283474283665%_ 'verified-fn)
                        (let ((_%tag283670%_ _%$%hd283474283665%_)
                              (_%arms283674%_ _%$%tl283475283667%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K283473283662%_
                             _%arms283674%_
                             _%tag283670%_)))
                        (if (##eq? _%$%hd283474283665%_ 'abort)
                            (if (null? _%$%tl283475283667%_)
                                (let ((__obj292914
                                       (##structure gxc#!abort::t '#f)))
                                  (gxc#!abort:::init! __obj292914)
                                  __obj292914)
                                (if (##eq? _%$%expr283435283489%_ '#f)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K283450283502%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else283448283497%_))))
                            (if (##eq? _%$%hd283474283665%_ 'unspecified)
                                (if (null? _%$%tl283475283667%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K283467283587%_))
                                    (if (##eq? _%$%expr283435283489%_ '#f)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K283450283502%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else283448283497%_))))
                                (if (##eq? _%$%hd283474283665%_ 'soft)
                                    (if (pair? _%$%tl283475283667%_)
                                        (let ((_%$%tl283466283579%_
                                               (##cdr _%$%tl283475283667%_)))
                                          (if (null? _%$%tl283466283579%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K283462283571%_))
                                              (if (##eq? _%$%expr283435283489%_
                                                         '#f)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K283450283502%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else283448283497%_)))))
                                        (if (##eq? _%$%expr283435283489%_ '#f)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K283450283502%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else283448283497%_))))
                                    (if (##eq? _%$%hd283474283665%_ 'values)
                                        (let ((_%components283564%_
                                               _%$%tl283475283667%_))
                                          (declare (not safe))
                                          (_%$%K283459283556%_
                                           _%components283564%_))
                                        (if (##eq? _%$%hd283474283665%_ 'union)
                                            (let ((_%members283544%_
                                                   _%$%tl283475283667%_))
                                              (declare (not safe))
                                              (_%$%K283456283536%_
                                               _%members283544%_))
                                            (if (##eq? _%$%hd283474283665%_
                                                       'nullable)
                                                (if (pair? _%$%tl283475283667%_)
                                                    (let ((_%$%tl283455283521%_
                                                           (##cdr _%$%tl283475283667%_))
                                                          (_%$%hd283454283519%_
                                                           (##car _%$%tl283475283667%_)))
                                                      (if (null? _%$%tl283455283521%_)
                                                          (let ((_%base283524%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd283454283519%_))
                    (declare (not safe))
                    (_%$%K283451283511%_ _%base283524%_))
                  (let () (declare (not safe)) (_%$%try-match283447283505%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%try-match283447283505%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match283447283505%_)))))))))))
                 (_%$%try-match283440283676%_
                  (lambda ()
                    (if (pair? _%$%expr283435283489%_)
                        (let ((_%$%tl283475283667%_
                               (##cdr _%$%expr283435283489%_))
                              (_%$%hd283474283665%_
                               (##car _%$%expr283435283489%_)))
                          (if (##eq? _%$%hd283474283665%_ 'fn)
                              (let ((_%tag283670%_ _%$%hd283474283665%_)
                                    (_%arms283672%_ _%$%tl283475283667%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K283473283662%_
                                   _%arms283672%_
                                   _%tag283670%_)))
                              (_%__match292686292687%_
                               _%$%hd283474283665%_
                               _%$%tl283475283667%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match283447283505%_)))))
                 (_%$%try-match283439283684%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr283435283489%_
                         'gxc#!forall::t)
                        (let () (declare (not safe)) (_%$%K283476283681%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match283440283676%_)))))
                 (_%$%try-match283438283692%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr283435283489%_
                         'gxc#!parameter::t)
                        (let () (declare (not safe)) (_%$%K283477283689%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match283439283684%_)))))
                 (_%__match292672292673%_
                  (lambda (_%$%hd283479283700%_)
                    (if (##eq? _%$%hd283479283700%_ 'parameter)
                        (let () (declare (not safe)) (_%$%K283478283697%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match283438283692%_))))))
            (if (pair? _%$%expr283435283489%_)
                (let ((_%$%tl283483283719%_ (##cdr _%$%expr283435283489%_))
                      (_%$%hd283482283717%_ (##car _%$%expr283435283489%_)))
                  (if (##eq? _%$%hd283482283717%_ 'application)
                      (if (pair? _%$%tl283483283719%_)
                          (let ((_%$%tl283485283724%_
                                 (##cdr _%$%tl283483283719%_))
                                (_%$%hd283484283722%_
                                 (##car _%$%tl283483283719%_)))
                            (if (pair? _%$%tl283485283724%_)
                                (let ((_%$%tl283487283731%_
                                       (##cdr _%$%tl283485283724%_))
                                      (_%$%hd283486283729%_
                                       (##car _%$%tl283485283724%_)))
                                  (let ((_%name283727%_ _%$%hd283484283722%_)
                                        (_%runtime283734%_
                                         _%$%hd283486283729%_)
                                        (_%args283736%_ _%$%tl283487283731%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K283481283714%_
                                       _%args283736%_
                                       _%runtime283734%_
                                       _%name283727%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match283439283684%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match283439283684%_)))
                      (if (##eq? _%$%hd283482283717%_ 'forall)
                          (let () (declare (not safe)) (_%$%K283478283697%_))
                          (_%__match292672292673%_ _%$%hd283482283717%_))))
                (let ()
                  (declare (not safe))
                  (_%$%try-match283438283692%_))))))))
  (define gxc#optimizer-type-expression__%
    (lambda (_%type283384%_ _%local?283385%_)
      (if (or (##structure-instance-of? _%type283384%_ 'gxc#!parameter::t)
              (##structure-instance-of? _%type283384%_ 'gxc#!forall::t))
          (gxc#write-quantified-type__% _%type283384%_ _%local?283385%_)
          (if (##structure-instance-of? _%type283384%_ 'gxc#!abort::t)
              '(abort)
              (if (##structure-direct-instance-of?
                   _%type283384%_
                   'gxc#!unspecified::t)
                  '(unspecified)
                  (if (##structure-instance-of?
                       _%type283384%_
                       'gxc#!application::t)
                      (cons 'application
                            (cons (##unchecked-structure-ref
                                   _%type283384%_
                                   '2
                                   '#f
                                   '#f)
                                  (cons (gxc#optimizer-type-expression__%
                                         (##unchecked-structure-ref
                                          _%type283384%_
                                          '3
                                          '#f
                                          '#f)
                                         _%local?283385%_)
                                        (map (lambda (_%$%g283393283395%_)
                                               (gxc#optimizer-type-expression__%
                                                _%$%g283393283395%_
                                                _%local?283385%_))
                                             (##unchecked-structure-ref
                                              _%type283384%_
                                              '4
                                              '#f
                                              '#f)))))
                      (if (##structure-instance-of?
                           _%type283384%_
                           'gxc#!values::t)
                          (cons 'values
                                (map (lambda (_%$%g283398283400%_)
                                       (gxc#optimizer-type-expression__%
                                        _%$%g283398283400%_
                                        _%local?283385%_))
                                     (##unchecked-structure-ref
                                      _%type283384%_
                                      '2
                                      '#f
                                      '#f)))
                          (if (##structure-instance-of?
                               _%type283384%_
                               'gxc#!union::t)
                              (cons 'union
                                    (map (lambda (_%$%g283403283405%_)
                                           (gxc#optimizer-type-expression__%
                                            _%$%g283403283405%_
                                            _%local?283385%_))
                                         (##unchecked-structure-ref
                                          _%type283384%_
                                          '2
                                          '#f
                                          '#f)))
                              (if (##structure-instance-of?
                                   _%type283384%_
                                   'gxc#!nullable::t)
                                  (let ((_%$%base283408283410%_
                                         (gxc#optimizer-type-expression__%
                                          (##unchecked-structure-ref
                                           _%type283384%_
                                           '2
                                           '#f
                                           '#f)
                                          _%local?283385%_)))
                                    (if _%$%base283408283410%_
                                        (let ((_%base283412%_
                                               _%$%base283408283410%_))
                                          (cons 'nullable
                                                (cons _%base283412%_ '())))
                                        '#f))
                                  (if (##structure-instance-of?
                                       _%type283384%_
                                       'gxc#!fn::t)
                                      (cons (if (##unchecked-structure-ref
                                                 _%type283384%_
                                                 '4
                                                 '#f
                                                 '#f)
                                                'verified-fn
                                                'fn)
                                            (map (lambda (_%arm283415%_)
                                                   (gxc#map-fn-type-operands__0
                                                    (lambda (_%$%g283416283418%_)
                                                      (gxc#write-quantified-type__%
                                                       _%$%g283416283418%_
                                                       _%local?283385%_))
                                                    (cdr (let ()
                                                           (##fast-call
                                                            struct->list
                                                            _%arm283415%_)))))
                                                 (##unchecked-structure-ref
                                                  _%type283384%_
                                                  '3
                                                  '#f
                                                  '#f)))
                                      (if (##structure-instance-of?
                                           _%type283384%_
                                           'gxc#!procedure::t)
                                          'procedure::t
                                          (gxc#optimizer-lookup-class-name
                                           _%type283384%_))))))))))))
  (define gxc#optimizer-type-expression__0
    (lambda (_%type283426%_)
      (let ((_%local?283428%_ '#f))
        (gxc#optimizer-type-expression__% _%type283426%_ _%local?283428%_))))
  (define gxc#optimizer-type-expression
    (lambda (_g293074_ #!optional (_g293075_ '#!missing-argument))
      (cond ((##eq? _g293075_ '#!missing-argument)
             (gxc#optimizer-type-expression__0 _g293074_))
            (else (gxc#optimizer-type-expression__% _g293074_ _g293075_)))))
  (define gxc#quantified-signature-expression
    (lambda (_%where283249%_
             _%parameters283250%_
             _%signature283251%_
             _%outer283252%_)
      (let ((_%scopes283254%_ (cons _%parameters283250%_ _%outer283252%_)))
        (letrec ((_%project283256%_
                  (lambda (_%meta283258%_)
                    (let ((_%$e283260%_
                           (gxc#parameter-reference
                            _%meta283258%_
                            _%scopes283254%_)))
                      (if _%$e283260%_
                          _%$e283260%_
                          (let ((_%$e283263%_
                                 (let ()
                                   (##fast-call
                                    method-ref
                                    _%meta283258%_
                                    ':cast-signature))))
                            (if _%$e283263%_
                                (let ((_%arms283266%_ _%$e283263%_))
                                  (cons 'fn
                                        (let ()
                                          (declare (not safe))
                                          (_%arms283266%_
                                           _%meta283258%_
                                           _%project283256%_))))
                                (let* ((_%$%g283268283292%_
                                        (let ((__method292915
                                               (let ()
                                                 (##fast-call
                                                  method-ref
                                                  _%meta283258%_
                                                  ':type))))
                                          (if __method292915
                                              (let ()
                                                (declare (not safe))
                                                (__method292915
                                                 _%meta283258%_))
                                              (begin
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"Missing method"
                                                         _%meta283258%_
                                                         ':type))
                                                '#!void))))
                                       (_%$%else283272283300%_
                                        (lambda ()
                                          (gxc#optimizer-meta-type-expression
                                           _%where283249%_
                                           _%meta283258%_))))
                                  (let ((_%$%K283284283359%_
                                         (lambda (_%args283355%_
                                                  _%runtime283356%_
                                                  _%name283357%_)
                                           (gxc#admit-type-operation-rules!
                                            _%name283357%_
                                            _%meta283258%_)
                                           (cons 'application
                                                 (cons _%name283357%_
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%project283256%_ _%runtime283356%_))
                     (map _%project283256%_ _%args283355%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (_%$%K283277283330%_
                                         (lambda (_%body283327%_
                                                  _%params283328%_)
                                           (gxc#quantified-signature-expression
                                            _%where283249%_
                                            _%params283328%_
                                            _%body283327%_
                                            _%scopes283254%_)))
                                        (_%$%K283274283307%_
                                         (lambda (_%members283304%_
                                                  _%tag283305%_)
                                           (cons _%tag283305%_
                                                 (map _%project283256%_
                                                      _%members283304%_)))))
                                    (if (pair? _%$%g283268283292%_)
                                        (let ((_%$%tl283286283364%_
                                               (##cdr _%$%g283268283292%_))
                                              (_%$%hd283285283362%_
                                               (##car _%$%g283268283292%_)))
                                          (if (##eq? _%$%hd283285283362%_
                                                     'application)
                                              (if (pair? _%$%tl283286283364%_)
                                                  (let ((_%$%tl283288283369%_
                                                         (##cdr _%$%tl283286283364%_))
                                                        (_%$%hd283287283367%_
                                                         (##car _%$%tl283286283364%_)))
                                                    (if (pair? _%$%tl283288283369%_)
                                                        (let ((_%$%tl283290283376%_
                                                               (##cdr _%$%tl283288283369%_))
                                                              (_%$%hd283289283374%_
                                                               (##car _%$%tl283288283369%_)))
                                                          (let ((_%name283372%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd283287283367%_)
                        (_%runtime283379%_ _%$%hd283289283374%_)
                        (_%args283381%_ _%$%tl283290283376%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K283284283359%_
                       _%args283381%_
                       _%runtime283379%_
                       _%name283372%_))))
                (if (memq _%$%hd283285283362%_ '(union nullable values))
                    (let ((_%tag283315%_ _%$%hd283285283362%_)
                          (_%members283321%_ _%$%tl283286283364%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K283274283307%_ _%members283321%_ _%tag283315%_)))
                    (let () (declare (not safe)) (_%$%else283272283300%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd283285283362%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag283315%_ _%$%hd283285283362%_)
                    (_%members283321%_ _%$%tl283286283364%_))
                (let ()
                  (declare (not safe))
                  (_%$%K283274283307%_ _%members283321%_ _%tag283315%_)))
              (let () (declare (not safe)) (_%$%else283272283300%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (##eq? _%$%hd283285283362%_
                                                         'forall)
                                                  (if (pair? _%$%tl283286283364%_)
                                                      (let ((_%$%tl283281283340%_
                                                             (##cdr _%$%tl283286283364%_))
                                                            (_%$%hd283280283338%_
                                                             (##car _%$%tl283286283364%_)))
                                                        (if (pair? _%$%tl283281283340%_)
                                                            (let ((_%$%tl283283283347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl283281283340%_))
                          (_%$%hd283282283345%_ (##car _%$%tl283281283340%_)))
                      (if (null? _%$%tl283283283347%_)
                          (let ((_%params283343%_ _%$%hd283280283338%_)
                                (_%body283350%_ _%$%hd283282283345%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K283277283330%_
                               _%body283350%_
                               _%params283343%_)))
                          (if (memq _%$%hd283285283362%_
                                    '(union nullable values))
                              (let ((_%tag283315%_ _%$%hd283285283362%_)
                                    (_%members283321%_ _%$%tl283286283364%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K283274283307%_
                                   _%members283321%_
                                   _%tag283315%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else283272283300%_)))))
                    (if (memq _%$%hd283285283362%_ '(union nullable values))
                        (let ((_%tag283315%_ _%$%hd283285283362%_)
                              (_%members283321%_ _%$%tl283286283364%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K283274283307%_
                             _%members283321%_
                             _%tag283315%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else283272283300%_)))))
              (if (memq _%$%hd283285283362%_ '(union nullable values))
                  (let ((_%tag283315%_ _%$%hd283285283362%_)
                        (_%members283321%_ _%$%tl283286283364%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K283274283307%_ _%members283321%_ _%tag283315%_)))
                  (let () (declare (not safe)) (_%$%else283272283300%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd283285283362%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag283315%_ _%$%hd283285283362%_)
                    (_%members283321%_ _%$%tl283286283364%_))
                (let ()
                  (declare (not safe))
                  (_%$%K283274283307%_ _%members283321%_ _%tag283315%_)))
              (let () (declare (not safe)) (_%$%else283272283300%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else283272283300%_))))))))))))
          (cons 'forall
                (cons (length _%parameters283250%_)
                      (cons (let ()
                              (declare (not safe))
                              (_%project283256%_ _%signature283251%_))
                            '())))))))
  (define gxc#optimizer-meta-type-expression
    (lambda (_%where283234%_ _%meta283235%_)
      (let ((_%$e283237%_
             (let ()
               (##fast-call method-ref _%meta283235%_ ':cast-signature))))
        (if _%$e283237%_
            (let ((_%project283240%_ _%$e283237%_))
              (cons 'fn
                    (let ((__tmp293076
                           (lambda (_%$%g283241283243%_)
                             (gxc#optimizer-meta-type-expression
                              _%where283234%_
                              _%$%g283241283243%_))))
                      (declare (not safe))
                      (_%project283240%_ _%meta283235%_ __tmp293076))))
            (let ((_%type283247%_
                   (gxc#optimizer-admit-type _%where283234%_ _%meta283235%_)))
              (gxc#optimizer-type-expression__% _%type283247%_ '#t))))))
  (define gxc#type-expression->datum
    (lambda (_%stx283047%_)
      (let* ((_%__stx292782292783%_ _%stx283047%_)
             (_%$%g283053283089%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx292782292783%_)))))
        (let ((_%__kont292784292785%_
               (lambda (_%$%g283055283212%_
                        _%$%g283056283213%_
                        _%$%g283057283214%_
                        _%$%g283058283215%_)
                 (cons 'application
                       (cons (let ()
                               (##fast-call
                                gx#syntax->datum
                                _%$%g283057283214%_))
                             (cons (gxc#type-expression->datum
                                    _%$%g283056283213%_)
                                   (let ()
                                     (##fast-call
                                      gx#stx-map1
                                      gxc#type-expression->datum
                                      _%$%g283055283212%_)))))))
              (_%__kont292786292787%_ (lambda (_%$%g283068283174%_) '(abort)))
              (_%__kont292788292789%_
               (lambda (_%$%g283072283150%_ _%$%g283073283151%_)
                 (cons (let () (##fast-call gx#stx-e _%$%g283073283151%_))
                       (let ()
                         (##fast-call
                          gx#stx-map1
                          gxc#type-expression->datum
                          _%$%g283072283150%_)))))
              (_%__kont292790292791%_
               (lambda (_%$%g283077283122%_ _%$%g283078283123%_)
                 (cons 'nullable
                       (cons (gxc#type-expression->datum _%$%g283077283122%_)
                             '()))))
              (_%__kont292792292793%_
               (lambda ()
                 (let ((_%value283096%_
                        (let ()
                          (##fast-call gxc#identifier-symbol _%stx283047%_))))
                   (if (and (let () (##fast-call object? _%value283096%_))
                            (or (let ()
                                  (##fast-call
                                   method-ref
                                   _%value283096%_
                                   ':type))
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%value283096%_
                                   ':cast-signature))))
                       (gxc#optimizer-meta-type-expression
                        _%stx283047%_
                        _%value283096%_)
                       _%value283096%_)))))
          (let* ((_%__match292839292840%_
                  (lambda (_%$%e283079283106%_
                           _%$%hd283080283109%_
                           _%$%tl283081283111%_
                           _%$%e283082283114%_
                           _%$%hd283083283117%_
                           _%$%tl283084283119%_)
                    (let ((_%$%g283077283122%_ _%$%hd283083283117%_)
                          (_%$%g283078283123%_ _%$%hd283080283109%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g283078283123%_))
                               'nullable)
                          (_%__kont292790292791%_
                           _%$%g283077283122%_
                           _%$%g283078283123%_)
                          (_%__kont292792292793%_)))))
                 (_%__match292831292832%_
                  (lambda (_%$%e283079283106%_
                           _%$%hd283080283109%_
                           _%$%tl283081283111%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl283081283111%_))
                        (let ((_%$%e283082283114%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl283081283111%_))))
                          (let ((_%$%tl283084283119%_
                                 (##cdr _%$%e283082283114%_))
                                (_%$%hd283083283117%_
                                 (##car _%$%e283082283114%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl283084283119%_))
                                (_%__match292839292840%_
                                 _%$%e283079283106%_
                                 _%$%hd283080283109%_
                                 _%$%tl283081283111%_
                                 _%$%e283082283114%_
                                 _%$%hd283083283117%_
                                 _%$%tl283084283119%_)
                                (_%__kont292792292793%_))))
                        (_%__kont292792292793%_))))
                 (_%__match292825292826%_
                  (lambda (_%$%e283074283142%_
                           _%$%hd283075283145%_
                           _%$%tl283076283147%_)
                    (let ((_%$%g283072283150%_ _%$%tl283076283147%_)
                          (_%$%g283073283151%_ _%$%hd283075283145%_))
                      (if (memq (let ()
                                  (##fast-call gx#stx-e _%$%g283073283151%_))
                                '(union values))
                          (_%__kont292788292789%_
                           _%$%g283072283150%_
                           _%$%g283073283151%_)
                          (_%__match292831292832%_
                           _%$%e283074283142%_
                           _%$%hd283075283145%_
                           _%$%tl283076283147%_)))))
                 (_%__match292819292820%_
                  (lambda (_%$%e283069283166%_
                           _%$%hd283070283169%_
                           _%$%tl283071283171%_)
                    (let ((_%$%g283068283174%_ _%$%hd283070283169%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g283068283174%_))
                               'abort)
                          (_%__kont292786292787%_ _%$%g283068283174%_)
                          (_%__match292825292826%_
                           _%$%e283069283166%_
                           _%$%hd283070283169%_
                           _%$%tl283071283171%_)))))
                 (_%__match292817292818%_
                  (lambda (_%$%e283069283166%_
                           _%$%hd283070283169%_
                           _%$%tl283071283171%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl283071283171%_))
                        (_%__match292819292820%_
                         _%$%e283069283166%_
                         _%$%hd283070283169%_
                         _%$%tl283071283171%_)
                        (_%__match292825292826%_
                         _%$%e283069283166%_
                         _%$%hd283070283169%_
                         _%$%tl283071283171%_))))
                 (_%__match292811292812%_
                  (lambda (_%$%e283059283188%_
                           _%$%hd283060283191%_
                           _%$%tl283061283193%_
                           _%$%e283062283196%_
                           _%$%hd283063283199%_
                           _%$%tl283064283201%_
                           _%$%e283065283204%_
                           _%$%hd283066283207%_
                           _%$%tl283067283209%_)
                    (let ((_%$%g283055283212%_ _%$%tl283067283209%_)
                          (_%$%g283056283213%_ _%$%hd283066283207%_)
                          (_%$%g283057283214%_ _%$%hd283063283199%_)
                          (_%$%g283058283215%_ _%$%hd283060283191%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g283058283215%_))
                               'application)
                          (_%__kont292784292785%_
                           _%$%g283055283212%_
                           _%$%g283056283213%_
                           _%$%g283057283214%_
                           _%$%g283058283215%_)
                          (_%__match292825292826%_
                           _%$%e283059283188%_
                           _%$%hd283060283191%_
                           _%$%tl283061283193%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx292782292783%_))
                (let ((_%$%e283059283188%_
                       (let () (##fast-call gx#stx-e _%__stx292782292783%_))))
                  (let ((_%$%tl283061283193%_ (##cdr _%$%e283059283188%_))
                        (_%$%hd283060283191%_ (##car _%$%e283059283188%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl283061283193%_))
                        (let ((_%$%e283062283196%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl283061283193%_))))
                          (let ((_%$%tl283064283201%_
                                 (##cdr _%$%e283062283196%_))
                                (_%$%hd283063283199%_
                                 (##car _%$%e283062283196%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl283064283201%_))
                                (let ((_%$%e283065283204%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl283064283201%_))))
                                  (let ((_%$%tl283067283209%_
                                         (##cdr _%$%e283065283204%_))
                                        (_%$%hd283066283207%_
                                         (##car _%$%e283065283204%_)))
                                    (_%__match292811292812%_
                                     _%$%e283059283188%_
                                     _%$%hd283060283191%_
                                     _%$%tl283061283193%_
                                     _%$%e283062283196%_
                                     _%$%hd283063283199%_
                                     _%$%tl283064283201%_
                                     _%$%e283065283204%_
                                     _%$%hd283066283207%_
                                     _%$%tl283067283209%_)))
                                (_%__match292825292826%_
                                 _%$%e283059283188%_
                                 _%$%hd283060283191%_
                                 _%$%tl283061283193%_))))
                        (_%__match292817292818%_
                         _%$%e283059283188%_
                         _%$%hd283060283191%_
                         _%$%tl283061283193%_))))
                (_%__kont292792292793%_)))))))
  (define gxc#optimizer-result-type
    (lambda (_%where283044%_ _%declared283045%_)
      (if (eq? _%declared283045%_ 'void::t)
          gxc#unspecified-result
          (gxc#optimizer-resolve-type-expression
           _%where283044%_
           _%declared283045%_))))
  (define gxc#optimizer-result-type-expression
    (lambda (_%type283042%_)
      (if (##structure-direct-instance-of? _%type283042%_ 'gxc#!unspecified::t)
          'void::t
          (gxc#optimizer-type-expression__% _%type283042%_ '#t))))
  (define gxc#__optimizer-signature-return-type
    (lambda (_%where283013%_ _%signature283014%_)
      (let ((_%signature283023%_ _%signature283014%_))
        (if _%signature283023%_
            (if (memq 'abort
                      (or (##unchecked-structure-ref
                           _%signature283023%_
                           '2
                           '#f
                           '#f)
                          '()))
                (let ((__obj292916 (##structure gxc#!abort::t '#f)))
                  (gxc#!abort:::init! __obj292916)
                  __obj292916)
                (if (eq? (##unchecked-structure-ref
                          _%signature283023%_
                          '5
                          '#f
                          '#f)
                         'builtin)
                    (gxc#optimizer-resolve-type-expression
                     _%where283013%_
                     (##unchecked-structure-ref
                      _%signature283023%_
                      '1
                      '#f
                      '#f))
                    (if (and (##unchecked-structure-ref
                              _%signature283023%_
                              '6
                              '#f
                              '#f)
                             (pair? (##unchecked-structure-ref
                                     _%signature283023%_
                                     '1
                                     '#f
                                     '#f))
                             (eq? (car (##unchecked-structure-ref
                                        _%signature283023%_
                                        '1
                                        '#f
                                        '#f))
                                  'fn))
                        (gxc#optimizer-resolve-type-expression
                         _%where283013%_
                         (cons 'verified-fn
                               (cdr (##unchecked-structure-ref
                                     _%signature283023%_
                                     '1
                                     '#f
                                     '#f))))
                        (gxc#optimizer-result-type
                         _%where283013%_
                         (##unchecked-structure-ref
                          _%signature283023%_
                          '1
                          '#f
                          '#f)))))
            '#f))))
  (define gxc#optimizer-signature-return-type
    (lambda (_%where282983%_ _%signature282984%_)
      (let ((_%signature283001%_
             (let ((_%val282993%_ _%signature282984%_))
               (if (or (not _%val282993%_)
                       (##structure-direct-instance-of?
                        _%val282993%_
                        'gxc#!signature::t))
                   _%val282993%_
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
                        _%val282993%_))
                     '#!void)))))
        (gxc#__optimizer-signature-return-type
         _%where282983%_
         _%signature283001%_))))
  (define gxc#optimizer-lookup-method
    (lambda (_%type-t282980%_ _%method282981%_)
      (gxc#!class-lookup-method
       (gxc#optimizer-resolve-class 'lookup-method _%type-t282980%_)
       _%method282981%_)))
  (define gxc#optimizer-top-level-method?
    (lambda (_%sym282946%_)
      (let* ((_%h282954%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key282957%_ _%sym282946%_)
             (_%key282978%_
              (let ((_%owner282970%_ _%h282954%_)
                    (_%candidate282972%_ _%key282957%_))
                _%candidate282972%_)))
        (##fast-call __hash-get _%h282954%_ _%key282978%_)))))
